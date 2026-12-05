package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

public class ListaEventosDAO {
    private static final String NOMBRE_LISTA = "Mi lista";

    public record EventoGuardado(String titulo, String categoria, Integer funcion) {
        public String getTitulo() { return titulo; }
        public String getCategoria() { return categoria; }
        public Integer getFuncion() { return funcion; }
    }

    public boolean contiene(int usuario, int evento) throws SQLException {
        String sql = """
            SELECT 1 FROM watchlist l JOIN watchlist_evento le ON le.id_watchlist = l.id_watchlist
            WHERE l.id_usuario = ? AND l.nombre = ? AND le.id_evento = ? LIMIT 1
            """;
        try (var conexion = abrir(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, usuario);
            consulta.setString(2, NOMBRE_LISTA);
            consulta.setInt(3, evento);
            try (var filas = consulta.executeQuery()) {
                return filas.next();
            }
        }
    }

    public List<EventoGuardado> listar(int usuario) throws SQLException {
        String sql = """
            SELECT e.id_evento, e.nombre, c.nombre AS categoria, MAX(le.fecha_agregado) AS agregado,
                (SELECT f.id_fecha FROM fecha_evento f WHERE f.id_evento = e.id_evento AND e.estado = 'activo'
                    AND TIMESTAMP(f.fecha, COALESCE(f.hora_fin, f.hora_inicio)) > ?
                    ORDER BY f.fecha, f.hora_inicio, f.id_fecha LIMIT 1) AS funcion
            FROM watchlist l JOIN watchlist_evento le ON le.id_watchlist = l.id_watchlist
            JOIN evento e ON e.id_evento = le.id_evento
            JOIN categoria c ON c.id_categoria = e.id_categoria
            WHERE l.id_usuario = ? AND l.nombre = ?
            GROUP BY e.id_evento, e.nombre, c.nombre, e.estado
            ORDER BY agregado DESC, e.id_evento DESC
            """;
        var eventos = new ArrayList<EventoGuardado>();
        try (var conexion = abrir(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setObject(1, LocalDateTime.now(ZoneId.of("America/Mexico_City")));
            consulta.setInt(2, usuario);
            consulta.setString(3, NOMBRE_LISTA);
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    eventos.add(new EventoGuardado(filas.getString("nombre"), filas.getString("categoria"),
                            filas.getObject("funcion", Integer.class)));
                }
            }
        }
        return eventos;
    }

    public void agregar(int usuario, int evento) throws SQLException {
        try (var conexion = abrir()) {
            conexion.setAutoCommit(false);
            try {
                agregar(conexion, usuario, evento);
                conexion.commit();
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    void agregar(Connection conexion, int usuario, int evento) throws SQLException {
        try (var cuenta = conexion.prepareStatement("SELECT id_usuario FROM usuario WHERE id_usuario = ? FOR UPDATE")) {
            cuenta.setInt(1, usuario);
            try (var filas = cuenta.executeQuery()) {
                if (!filas.next()) {
                    throw new SQLException("No se encontró la cuenta para guardar el evento.");
                }
            }
        }
        int lista = obtenerLista(conexion, usuario);
        try (var consulta = conexion.prepareStatement("""
                INSERT INTO watchlist_evento (id_watchlist, id_evento) VALUES (?, ?)
                ON DUPLICATE KEY UPDATE id_evento = VALUES(id_evento)
                """)) {
            consulta.setInt(1, lista);
            consulta.setInt(2, evento);
            consulta.executeUpdate();
        }
    }

    private int obtenerLista(Connection conexion, int usuario) throws SQLException {
        try (var consulta = conexion.prepareStatement("""
                SELECT id_watchlist FROM watchlist WHERE id_usuario = ? AND nombre = ? ORDER BY id_watchlist LIMIT 1
                """)) {
            consulta.setInt(1, usuario);
            consulta.setString(2, NOMBRE_LISTA);
            try (var filas = consulta.executeQuery()) {
                if (filas.next()) {
                    return filas.getInt(1);
                }
            }
        }
        try (var consulta = conexion.prepareStatement("INSERT INTO watchlist (id_usuario, nombre) VALUES (?, ?)",
                Statement.RETURN_GENERATED_KEYS)) {
            consulta.setInt(1, usuario);
            consulta.setString(2, NOMBRE_LISTA);
            consulta.executeUpdate();
            try (var claves = consulta.getGeneratedKeys()) {
                if (claves.next()) {
                    return claves.getInt(1);
                }
            }
        }
        throw new SQLException("No se recibió la clave de la lista.");
    }

    private Connection abrir() throws SQLException {
        var conexion = new Conexion().getConexion();
        if (conexion == null) {
            throw new SQLException("Base de datos no disponible");
        }
        return conexion;
    }
}
