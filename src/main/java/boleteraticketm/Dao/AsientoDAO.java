/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;

public class AsientoDAO {
    public record AsientoEnMapa(int id, String fila, String numero, boolean disponible) {
        public boolean isDisponible() {
            return disponible;
        }

        public int getId() {
            return id;
        }

        public String getFila() {
            return fila;
        }

        public String getNumero() {
            return numero;
        }
    }

    public List<AsientoEnMapa> listarMapa(int funcion, int zona, boolean ajustarAlCupo) throws SQLException {
        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Conexión a la base de datos no disponible");
            }
            if (!ajustarAlCupo) {
                return consultarMapa(conexion, funcion, zona, false);
            }
            conexion.setAutoCommit(false);
            try {
                int cupo = bloquearCupo(conexion, funcion, zona);
                var mapa = consultarMapa(conexion, funcion, zona, true);
                if (mapa.size() < cupo) {
                    completarButacas(conexion, zona, cupo - mapa.size());
                    mapa = consultarMapa(conexion, funcion, zona, true);
                }
                if (mapa.size() > cupo) {
                    mapa = limitarMapa(mapa, cupo);
                }
                conexion.commit();
                return mapa;
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    private List<AsientoEnMapa> limitarMapa(List<AsientoEnMapa> mapa, int cupo) {
        // Conserva las butacas ocupadas aunque el cupo se haya reducido.
        long libres = Math.max(0, cupo - mapa.stream().filter(asiento -> !asiento.disponible()).count());
        var resultado = new ArrayList<AsientoEnMapa>();
        for (var asiento : mapa) {
            if (!asiento.disponible()) {
                resultado.add(asiento);
            } else if (libres > 0) {
                resultado.add(asiento);
                libres--;
            }
        }
        return resultado;
    }

    private int bloquearCupo(Connection conexion, int funcion, int zona) throws SQLException {
        // El bloqueo de la zona también serializa la generación entre distintas funciones.
        String sql = """
            SELECT i.capacidad_venta
            FROM inventario_zona_fecha i
            JOIN zona z ON z.id_zona = i.id_zona
            JOIN fecha_evento f ON f.id_fecha = i.id_fecha AND f.id_sede = z.id_sede
            WHERE i.id_fecha = ? AND z.id_zona = ?
            FOR UPDATE
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, funcion);
            consulta.setInt(2, zona);
            try (var filas = consulta.executeQuery()) {
                return filas.next() ? filas.getInt("capacidad_venta") : 0;
            }
        }
    }

    private void completarButacas(Connection conexion, int zona, int faltantes) throws SQLException {
        record Posicion(String fila, String numero) {}
        var registradas = new HashSet<Posicion>();
        try (var consulta = conexion.prepareStatement("SELECT fila, numero FROM asiento WHERE id_zona = ?")) {
            consulta.setInt(1, zona);
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    registradas.add(new Posicion(filas.getString("fila").strip().toUpperCase(Locale.ROOT),
                            filas.getString("numero").strip()));
                }
            }
        }
        String insertar = "INSERT INTO asiento (id_zona, fila, numero, estado) VALUES (?, ?, ?, 'activo')";
        try (var consulta = conexion.prepareStatement(insertar)) {
            int pendientes = 0;
            for (long indice = 0; faltantes > 0; indice++) {
                var posicion = new Posicion(letraFila((int) (indice / 10)), Long.toString(indice % 10 + 1));
                if (!registradas.contains(posicion)) {
                    consulta.setInt(1, zona);
                    consulta.setString(2, posicion.fila());
                    consulta.setString(3, posicion.numero());
                    consulta.addBatch();
                    faltantes--;
                    if (++pendientes == 250) {
                        consulta.executeBatch();
                        pendientes = 0;
                    }
                }
            }
            if (pendientes > 0) {
                consulta.executeBatch();
            }
        }
    }

    private String letraFila(int indice) {
        var letras = new StringBuilder();
        for (int fila = indice; fila >= 0; fila = fila / 26 - 1) {
            letras.append((char) ('A' + fila % 26));
        }
        return letras.reverse().toString();
    }

    private List<AsientoEnMapa> consultarMapa(Connection conexion, int funcion, int zona, boolean ordenarFilasPorLongitud)
            throws SQLException {
        String sql = """
            SELECT a.id_asiento, a.fila, a.numero,
                (o.id_asiento IS NULL OR o.estado = 'disponible') AS disponible
            FROM asiento a
            JOIN zona z ON z.id_zona = a.id_zona
            JOIN fecha_evento f ON f.id_fecha = ? AND f.id_sede = z.id_sede
            LEFT JOIN ocupacion_asiento o ON o.id_asiento = a.id_asiento AND o.id_fecha = f.id_fecha
            WHERE a.id_zona = ? AND a.estado = 'activo'
            ORDER BY CASE WHEN ? THEN CHAR_LENGTH(a.fila) END, a.fila,
                CASE WHEN a.numero REGEXP '^[0-9]+$' THEN CHAR_LENGTH(TRIM(LEADING '0' FROM a.numero)) END,
                a.numero, a.id_asiento
            """;
        var asientos = new ArrayList<AsientoEnMapa>();
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, funcion);
            consulta.setInt(2, zona);
            consulta.setBoolean(3, ordenarFilasPorLongitud);
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    asientos.add(new AsientoEnMapa(filas.getInt("id_asiento"),
                            filas.getString("fila"), filas.getString("numero"), filas.getBoolean("disponible")));
                }
            }
        }
        return asientos;
    }
}
