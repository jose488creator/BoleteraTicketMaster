package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import boleteraticketm.model.PagoSimulado;
import java.sql.*;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;

public class PedidoDAO {
    private static final ZoneId ZONA_HORARIA = ZoneId.of("America/Mexico_City");
    private static final String FUNCION_PEDIDO = """
            JOIN fecha_evento f ON c.seleccion_simulada REGEXP '^[?]funcion=[1-9][0-9]{0,9}&zona='
                AND f.id_fecha = CAST(SUBSTRING_INDEX(SUBSTRING(c.seleccion_simulada, 10), '&', 1) AS UNSIGNED)
            """;
    private static final String FIN_FUNCION = """
            TIMESTAMP(f.fecha + INTERVAL (CASE WHEN f.hora_fin < f.hora_inicio THEN 1 ELSE 0 END) DAY,
                COALESCE(f.hora_fin, f.hora_inicio))
            """.strip();

    public record Pedido(PagoSimulado pago, String evento, Instant creado, boolean cancelacionSolicitada,
            boolean pagada, Instant finFuncion, Map<String, Object> detalle) {
        public boolean accionesDisponibles(Instant ahora) {
            return finFuncion != null && ahora.isBefore(finFuncion);
        }
    }

    private final BoletoDAO boletos = new BoletoDAO();

    public void guardar(int usuario, String evento, PagoSimulado pago, Instant ahora) throws SQLException {
        String sql = """
            INSERT INTO compra (id_usuario, subtotal, total, estado, fecha_confirmacion,
                referencia_simulada, evento_simulado, seleccion_simulada, vence_simulado_ms)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            """;
        boolean aprobado = "tarjeta".equals(pago.metodo());
        try (var conexion = abrir()) {
            conexion.setAutoCommit(false);
            try (var consulta = conexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                consulta.setInt(1, usuario);
                consulta.setBigDecimal(2, pago.total());
                consulta.setBigDecimal(3, pago.total());
                consulta.setString(4, aprobado ? "pagada" : "pendiente");
                consulta.setTimestamp(5, aprobado ? Timestamp.from(ahora) : null);
                consulta.setString(6, pago.id().toString());
                consulta.setString(7, evento);
                consulta.setString(8, pago.seleccion());
                consulta.setLong(9, pago.vence().toEpochMilli());
                consulta.executeUpdate();
                try (var claves = consulta.getGeneratedKeys()) {
                    if (!claves.next()) {
                        throw new SQLException("No se recibió la clave de la compra.");
                    }
                    int compra = claves.getInt(1);
                    guardarPago(conexion, compra, pago, aprobado);
                    if (aprobado) {
                        boletos.emitir(conexion, compra, usuario, pago.seleccion(), pago.total(), false);
                    }
                }
                conexion.commit();
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    private void guardarPago(Connection conexion, int compra, PagoSimulado pago, boolean aprobado) throws SQLException {
        String sql = """
            INSERT INTO pago (id_compra, monto, metodo_pago, proveedor, referencia_externa, estado)
            VALUES (?, ?, ?, 'simulador', ?, ?)
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, compra);
            consulta.setBigDecimal(2, pago.total());
            consulta.setString(3, pago.metodo());
            consulta.setString(4, pago.id().toString());
            consulta.setString(5, aprobado ? "aprobado" : "pendiente");
            consulta.executeUpdate();
        }
    }

    public List<Pedido> listar(int usuario) throws SQLException {
        return consultar(usuario, null);
    }

    public Pedido buscar(int usuario, UUID id) throws SQLException {
        return consultar(usuario, id).stream().findFirst().orElse(null);
    }

    private List<Pedido> consultar(int usuario, UUID id) throws SQLException {
        String sql = """
            SELECT c.referencia_simulada, c.evento_simulado, c.seleccion_simulada, p.metodo_pago,
                   c.total, c.fecha_compra, c.vence_simulado_ms, c.cancelacion_solicitada_ms,
                   (c.estado = 'pagada' AND p.estado = 'aprobado') AS pagada, %s AS fin_funcion
            FROM compra c
            JOIN pago p ON p.id_compra = c.id_compra AND p.proveedor = 'simulador'
                AND p.referencia_externa = BINARY c.referencia_simulada
            LEFT %s
            WHERE c.id_usuario = ?
            """.formatted(FIN_FUNCION, FUNCION_PEDIDO) + (id == null ? " ORDER BY c.fecha_compra DESC, c.id_compra DESC" : " AND c.referencia_simulada = ?");
        var pedidos = new ArrayList<Pedido>();
        try (var conexion = abrir(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, usuario);
            if (id != null) {
                consulta.setString(2, id.toString());
            }
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    var pago = new PagoSimulado(filas.getString("seleccion_simulada"), filas.getString("metodo_pago"),
                            filas.getBigDecimal("total"), UUID.fromString(filas.getString("referencia_simulada")),
                            Instant.ofEpochMilli(filas.getLong("vence_simulado_ms")));
                    var fin = filas.getObject("fin_funcion", LocalDateTime.class);
                    pedidos.add(new Pedido(pago, filas.getString("evento_simulado"),
                            filas.getTimestamp("fecha_compra").toInstant(),
                            filas.getObject("cancelacion_solicitada_ms") != null, filas.getBoolean("pagada"),
                            fin == null ? null : fin.atZone(ZONA_HORARIA).toInstant(),
                            id == null ? detalle(conexion, pago.seleccion()) : Map.of()));
                }
            }
        }
        return pedidos;
    }

    private Map<String, Object> detalle(Connection conexion, String valorSeleccion) throws SQLException {
        BoletoDAO.Seleccion seleccion;
        try {
            seleccion = BoletoDAO.Seleccion.leer(valorSeleccion);
        } catch (BoletoDAO.NoDisponible ex) {
            return Map.of();
        }
        var asientos = seleccion.asientos();
        String filtroAsientos = asientos.isEmpty() ? "1 = 0"
                : "a.id_asiento IN (" + String.join(", ", Collections.nCopies(asientos.size(), "?")) + ")";
        String sql = """
            SELECT c.nombre AS categoria, s.nombre AS sede, s.ciudad, s.direccion, z.nombre AS zona,
                   z.numero_sala, DATE_FORMAT(f.fecha, '%d/%m/%Y') AS fecha,
                   TIME_FORMAT(f.hora_inicio, '%H:%i') AS inicio, TIME_FORMAT(f.hora_fin, '%H:%i') AS fin,
                   a.id_asiento, a.fila, a.numero
            FROM fecha_evento f
            JOIN evento e ON e.id_evento = f.id_evento
            JOIN categoria c ON c.id_categoria = e.id_categoria
            JOIN sede s ON s.id_sede = f.id_sede
            JOIN zona z ON z.id_sede = s.id_sede AND z.id_zona = ?
            LEFT JOIN asiento a ON a.id_zona = z.id_zona AND %s
            WHERE f.id_fecha = ?
            ORDER BY a.fila, a.numero, a.id_asiento
            """.replace("%s", filtroAsientos);
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, seleccion.zona());
            int parametro = 2;
            for (int asiento : asientos) {
                consulta.setInt(parametro++, asiento);
            }
            consulta.setInt(parametro, seleccion.funcion());
            try (var filas = consulta.executeQuery()) {
                if (!filas.next()) {
                    return Map.of();
                }
                var detalle = new LinkedHashMap<String, Object>();
                for (String campo : List.of("categoria", "sede", "ciudad", "direccion", "zona", "fecha", "inicio", "fin")) {
                    detalle.put(campo, filas.getString(campo));
                }
                detalle.put("numeroSala", filas.getObject("numero_sala", Integer.class));
                detalle.put("festival", "Festivales".equalsIgnoreCase(filas.getString("categoria")));
                detalle.put("cine", "Cine".equalsIgnoreCase(filas.getString("categoria")));
                detalle.put("cantidad", seleccion.cantidad());
                var etiquetas = new ArrayList<String>();
                do {
                    if (filas.getObject("id_asiento") != null) {
                        etiquetas.add(filas.getString("fila") + "-" + filas.getInt("numero"));
                    }
                } while (filas.next());
                detalle.put("asientos", String.join(", ", etiquetas));
                detalle.put("faltanAsientos", etiquetas.size() < asientos.size());
                return detalle;
            }
        }
    }

    public boolean solicitarCancelacion(int usuario, UUID id, Instant ahora) throws SQLException {
        String sql = """
            UPDATE compra c
            JOIN pago p ON p.id_compra = c.id_compra AND p.proveedor = 'simulador'
                AND p.referencia_externa = BINARY c.referencia_simulada
            %s
            SET c.cancelacion_solicitada_ms = ?
            WHERE c.id_usuario = ? AND c.referencia_simulada = ? AND c.cancelacion_solicitada_ms IS NULL
              AND (p.metodo_pago = 'tarjeta' OR c.vence_simulado_ms > ?)
              AND %s > ?
            """.formatted(FUNCION_PEDIDO, FIN_FUNCION);
        try (var conexion = abrir(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setLong(1, ahora.toEpochMilli());
            consulta.setInt(2, usuario);
            consulta.setString(3, id.toString());
            consulta.setLong(4, ahora.toEpochMilli());
            consulta.setObject(5, LocalDateTime.ofInstant(ahora, ZONA_HORARIA));
            return consulta.executeUpdate() == 1;
        }
    }

    private Connection abrir() throws SQLException {
        var conexion = new Conexion().getConexion();
        if (conexion == null) {
            throw new SQLException("Base de datos no disponible");
        }
        return conexion;
    }
}
