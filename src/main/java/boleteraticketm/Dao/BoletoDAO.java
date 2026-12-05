package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import boleteraticketm.model.CodigoBarras;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.UUID;

public class BoletoDAO {
    public static class NoDisponible extends SQLException {
        public NoDisponible(String mensaje) {
            super(mensaje);
        }
    }

    public record Boleto(String tipo, String zona, String fila, Integer asiento, String codigo, String categoria,
            String horaInicio) {}

    record Seleccion(int funcion, int zona, int cantidad, List<Integer> asientos) {
        static Seleccion leer(String valor) throws NoDisponible {
            if (valor == null || !valor.matches("\\?funcion=[1-9][0-9]*&zona=[1-9][0-9]*"
                    + "(&cantidad=[1-9][0-9]*|(&asiento=[1-9][0-9]*)+)")) {
                throw new NoDisponible("El pedido no contiene una selección de boletos válida.");
            }
            String[] partes = valor.split("&");
            try {
                int funcion = numero(partes[0]);
                int zona = numero(partes[1]);
                if (partes[2].startsWith("cantidad=")) {
                    return new Seleccion(funcion, zona, numero(partes[2]), List.of());
                }
                var asientos = new ArrayList<Integer>();
                for (int i = 2; i < partes.length; i++) {
                    asientos.add(numero(partes[i]));
                }
                if (new HashSet<>(asientos).size() != asientos.size()) {
                    throw new NoDisponible("El pedido contiene asientos repetidos.");
                }
                return new Seleccion(funcion, zona, asientos.size(), asientos);
            } catch (NumberFormatException ex) {
                throw new NoDisponible("El pedido no contiene una selección de boletos válida.");
            }
        }

        private static int numero(String parte) {
            return Integer.parseInt(parte.substring(parte.indexOf('=') + 1));
        }
    }

    public List<Boleto> listar(int usuario, UUID orden) throws SQLException {
        String sql = """
            SELECT t.nombre AS tipo, z.nombre AS zona, a.fila, a.numero, b.codigo, cat.nombre AS categoria,
                   TIME_FORMAT(f.hora_inicio, '%H:%i') AS hora_inicio
            FROM compra c JOIN detalle_compra d ON d.id_compra = c.id_compra
            JOIN boleto b ON b.id_boleto = d.id_boleto
            JOIN zona z ON z.id_zona = b.id_zona
            JOIN tipo_boleto t ON t.id_tipo_boleto = b.id_tipo_boleto
            JOIN fecha_evento f ON f.id_fecha = b.id_fecha
            JOIN evento e ON e.id_evento = f.id_evento
            JOIN categoria cat ON cat.id_categoria = e.id_categoria
            LEFT JOIN asiento a ON a.id_asiento = b.id_asiento
            WHERE c.id_usuario = ? AND c.referencia_simulada = ? AND c.estado = 'pagada'
              AND b.titular_id = c.id_usuario AND b.estado IN ('emitido', 'utilizado')
            ORDER BY d.id_detalle
            """;
        var boletos = new ArrayList<Boleto>();
        try (var conexion = abrir(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, usuario);
            consulta.setString(2, orden.toString());
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    boletos.add(new Boleto(filas.getString("tipo"), filas.getString("zona"), filas.getString("fila"),
                            filas.getObject("numero", Integer.class), filas.getString("codigo"), filas.getString("categoria"),
                            filas.getString("hora_inicio")));
                }
            }
        }
        return boletos;
    }

    public void recuperar(int usuario, UUID orden) throws SQLException {
        String sql = """
            SELECT c.id_compra, c.seleccion_simulada, c.subtotal FROM compra c
            WHERE c.id_usuario = ? AND c.referencia_simulada = ? AND c.estado = 'pagada'
              AND EXISTS (SELECT 1 FROM pago p WHERE p.id_compra = c.id_compra AND p.proveedor = 'simulador'
                          AND p.referencia_externa = BINARY c.referencia_simulada AND p.estado = 'aprobado')
            FOR UPDATE
            """;
        try (var conexion = abrir()) {
            conexion.setAutoCommit(false);
            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setInt(1, usuario);
                consulta.setString(2, orden.toString());
                try (var fila = consulta.executeQuery()) {
                    if (fila.next()) {
                        int compra = fila.getInt("id_compra");
                        if (!tieneBoletos(conexion, compra)) {
                            emitir(conexion, compra, usuario, fila.getString("seleccion_simulada"),
                                    fila.getBigDecimal("subtotal"), true);
                        }
                    }
                }
                conexion.commit();
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    private boolean tieneBoletos(Connection conexion, int compra) throws SQLException {
        try (var consulta = conexion.prepareStatement("SELECT 1 FROM detalle_compra WHERE id_compra = ? LIMIT 1")) {
            consulta.setInt(1, compra);
            try (var filas = consulta.executeQuery()) {
                return filas.next();
            }
        }
    }

    void emitir(Connection conexion, int compra, int usuario, String valorSeleccion, BigDecimal subtotal,
            boolean recuperarCompraPagada)
            throws SQLException {
        Seleccion seleccion = Seleccion.leer(valorSeleccion);
        int tipo = buscarTipo(conexion, seleccion, recuperarCompraPagada);
        BigDecimal precio = subtotal.divide(BigDecimal.valueOf(seleccion.cantidad()));
        descontarCupo(conexion, seleccion);
        for (int i = 0; i < seleccion.cantidad(); i++) {
            Integer asiento = seleccion.asientos().isEmpty() ? null : seleccion.asientos().get(i);
            int boleto = guardarBoleto(conexion, seleccion, asiento, tipo, usuario, precio);
            if (asiento != null) {
                registrarAsiento(conexion, seleccion.funcion(), asiento, boleto);
            }
            try (var consulta = conexion.prepareStatement(
                    "INSERT INTO detalle_compra (id_compra, id_boleto, precio_unitario) VALUES (?, ?, ?)")) {
                consulta.setInt(1, compra);
                consulta.setInt(2, boleto);
                consulta.setBigDecimal(3, precio);
                consulta.executeUpdate();
            }
        }
    }

    private int buscarTipo(Connection conexion, Seleccion seleccion, boolean recuperarCompraPagada) throws SQLException {
        String sql = """
            SELECT t.id_tipo_boleto FROM fecha_evento f
            JOIN evento e ON e.id_evento = f.id_evento
                AND (e.estado = 'activo' OR (? AND e.estado = 'inactivo'))
            JOIN zona z ON z.id_sede = f.id_sede AND z.id_zona = ?
            JOIN tipo_boleto t ON BINARY LOWER(t.nombre) = BINARY LOWER(z.nombre) OR LOWER(t.nombre) = 'general'
            WHERE f.id_fecha = ?
            ORDER BY (BINARY LOWER(t.nombre) = BINARY LOWER(z.nombre)) DESC, t.id_tipo_boleto LIMIT 1
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setBoolean(1, recuperarCompraPagada);
            consulta.setInt(2, seleccion.zona());
            consulta.setInt(3, seleccion.funcion());
            try (var filas = consulta.executeQuery()) {
                if (filas.next()) {
                    return filas.getInt(1);
                }
            }
        }
        throw new NoDisponible("La función o el tipo de boleto ya no está disponible.");
    }

    private void descontarCupo(Connection conexion, Seleccion seleccion) throws SQLException {
        String sql = """
            UPDATE inventario_zona_fecha
            SET cantidad_vendida = cantidad_vendida + ?
            WHERE id_fecha = ? AND id_zona = ?
              AND capacidad_venta - cantidad_reservada - cantidad_vendida >= ?
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, seleccion.cantidad());
            consulta.setInt(2, seleccion.funcion());
            consulta.setInt(3, seleccion.zona());
            consulta.setInt(4, seleccion.cantidad());
            if (consulta.executeUpdate() != 1) {
                throw new NoDisponible("Ya no hay cupo suficiente para emitir los boletos de esta selección.");
            }
        }
    }

    private int guardarBoleto(Connection conexion, Seleccion seleccion, Integer asiento, int tipo,
            int usuario, BigDecimal precio) throws SQLException {
        String sql = """
            INSERT INTO boleto (id_fecha, id_zona, id_asiento, id_tipo_boleto, titular_id, codigo, precio)
            SELECT ?, ?, ?, ?, ?, ?, ?
            WHERE ? IS NULL OR EXISTS (
                SELECT 1 FROM asiento a WHERE a.id_asiento = ? AND a.id_zona = ? AND a.estado = 'activo'
            )
            """;
        try (var consulta = conexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            consulta.setInt(1, seleccion.funcion());
            consulta.setInt(2, seleccion.zona());
            consulta.setObject(3, asiento, Types.INTEGER);
            consulta.setInt(4, tipo);
            consulta.setInt(5, usuario);
            consulta.setString(6, CodigoBarras.referencia(UUID.randomUUID()));
            consulta.setBigDecimal(7, precio);
            consulta.setObject(8, asiento, Types.INTEGER);
            consulta.setObject(9, asiento, Types.INTEGER);
            consulta.setInt(10, seleccion.zona());
            if (consulta.executeUpdate() != 1) {
                throw new NoDisponible("Uno de los asientos seleccionados ya no está disponible.");
            }
            try (var claves = consulta.getGeneratedKeys()) {
                if (claves.next()) {
                    return claves.getInt(1);
                }
            }
            throw new SQLException("No se recibió la clave del boleto.");
        } catch (SQLIntegrityConstraintViolationException ex) {
            if (asiento != null && ex.getErrorCode() == 1062) {
                throw new NoDisponible("Uno de los asientos seleccionados ya no está disponible.");
            }
            throw ex;
        }
    }

    private void registrarAsiento(Connection conexion, int funcion, int asiento, int boleto) throws SQLException {
        String actualizar = """
            UPDATE ocupacion_asiento SET estado = 'vendido', id_boleto = ?, id_reserva = NULL, fecha_expiracion = NULL
            WHERE id_fecha = ? AND id_asiento = ? AND estado = 'disponible'
            """;
        try (var consulta = conexion.prepareStatement(actualizar)) {
            consulta.setInt(1, boleto);
            consulta.setInt(2, funcion);
            consulta.setInt(3, asiento);
            if (consulta.executeUpdate() == 1) {
                return;
            }
        }
        try (var consulta = conexion.prepareStatement("""
                INSERT INTO ocupacion_asiento (id_fecha, id_asiento, estado, id_boleto) VALUES (?, ?, 'vendido', ?)
                """)) {
            consulta.setInt(1, funcion);
            consulta.setInt(2, asiento);
            consulta.setInt(3, boleto);
            consulta.executeUpdate();
        } catch (SQLIntegrityConstraintViolationException ex) {
            if (ex.getErrorCode() == 1062) {
                throw new NoDisponible("Uno de los asientos seleccionados ya no está disponible.");
            }
            throw ex;
        }
    }

    private Connection abrir() throws SQLException {
        Connection conexion = new Conexion().getConexion();
        if (conexion == null) {
            throw new SQLException("Base de datos no disponible");
        }
        return conexion;
    }
}
