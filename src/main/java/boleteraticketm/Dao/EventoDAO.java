package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import boleteraticketm.model.Evento;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.*;

public class EventoDAO {
    private static final ZoneId ZONA_HORARIA = ZoneId.of("America/Mexico_City");
    private static final String FUNCION_VIGENTE =
            "e.estado = 'activo' AND TIMESTAMP(f.fecha, COALESCE(f.hora_fin, f.hora_inicio)) > ?";
    private static final String FUNCIONES = """
        SELECT e.id_evento, e.id_categoria, e.estado, f.id_sede, e.nombre AS titulo, e.descripcion, c.nombre AS categoria,
               f.id_fecha, f.fecha, f.hora_inicio, f.hora_fin, s.nombre AS sede, s.ciudad
        FROM evento e
        JOIN categoria c ON c.id_categoria = e.id_categoria
        JOIN fecha_evento f ON f.id_evento = e.id_evento
        JOIN sede s ON s.id_sede = f.id_sede
        """;

    private Connection abrirConexion() throws SQLException {
        Connection connection = new Conexion().getConexion();
        if (connection == null) {
            throw new SQLException("Conexión a la base de datos no disponible");
        }
        return connection;
    }

    public List<Map<String, Object>> listarFunciones() throws SQLException {
        return consultarFunciones(null, true);
    }

    public List<Map<String, Object>> listarCategorias() throws SQLException {
        String sql = "SELECT id_categoria, nombre FROM categoria WHERE estado = 'activo' ORDER BY nombre";
        var categorias = new ArrayList<Map<String, Object>>();
        try (var conexion = abrirConexion(); var consulta = conexion.prepareStatement(sql);
                var filas = consulta.executeQuery()) {
            while (filas.next()) {
                String nombre = filas.getString("nombre");
                categorias.add(Map.of("id", filas.getInt("id_categoria"), "nombre", nombre,
                    "requiereFin", requiereHoraFin(nombre)));
            }
        }
        return categorias;
    }

    public List<Map<String, String>> listarSedes() throws SQLException {
        String sql = "SELECT nombre, ciudad FROM sede ORDER BY ciudad, nombre";
        var sedes = new ArrayList<Map<String, String>>();
        try (var connection = abrirConexion(); var stmt = connection.prepareStatement(sql);
                var rows = stmt.executeQuery()) {
            while (rows.next()) {
                sedes.add(Map.of("nombre", rows.getString("nombre"), "ciudad", nombreCiudad(rows.getString("ciudad"))));
            }
        }
        return sedes;
    }

    private String nombreCiudad(String ciudad) {
        return "Ciudad de Mxico".equalsIgnoreCase(ciudad) ? "Ciudad de México" : ciudad;
    }

    public Map<String, Object> buscarFuncion(int idFecha) throws SQLException {
        var funciones = consultarFunciones(idFecha, true);
        return funciones.isEmpty() ? null : funciones.get(0);
    }

    public static boolean requiereHoraFin(String categoria) {
        return switch (categoria.strip().toLowerCase(Locale.ROOT)) {
            case "concierto", "conciertos", "festival", "festivales", "deporte", "deportes" -> false;
            default -> true;
        };
    }

    public static boolean admiteProgramacionDiaria(String categoria) {
        return "Cine".equalsIgnoreCase(categoria) || "Teatro".equalsIgnoreCase(categoria);
    }

    public List<Map<String, Object>> listarFuncionesDelDia(int evento, int sede, java.sql.Date fecha)
            throws SQLException {
        String sql = """
            SELECT f.id_fecha, f.hora_inicio, f.hora_fin
            FROM fecha_evento f JOIN evento e ON e.id_evento = f.id_evento
            WHERE f.id_evento = ? AND f.id_sede = ? AND f.fecha = ? AND
            """ + FUNCION_VIGENTE + " ORDER BY f.hora_inicio, f.id_fecha";
        var resultado = new ArrayList<Map<String, Object>>();
        try (var conexion = abrirConexion(); var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, evento);
            consulta.setInt(2, sede);
            consulta.setDate(3, fecha);
            consulta.setObject(4, LocalDateTime.now(ZONA_HORARIA));
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    var horario = new HashMap<String, Object>();
                    horario.put("id", filas.getInt("id_fecha"));
                    horario.put("inicio", filas.getTime("hora_inicio"));
                    horario.put("fin", filas.getTime("hora_fin"));
                    resultado.add(horario);
                }
            }
        }
        return resultado;
    }

    public List<Map<String, Object>> consultarFuncionesAdministrativas(Integer idFecha) throws SQLException {
        return consultarFunciones(idFecha, false);
    }

    private List<Map<String, Object>> consultarFunciones(Integer idFecha, boolean publicas) throws SQLException {
        var ahora = LocalDateTime.now(ZONA_HORARIA);
        String sql = FUNCIONES + (publicas
                ? " WHERE " + FUNCION_VIGENTE
                : " WHERE e.estado IN ('activo', 'inactivo', 'cancelado')")
                + (idFecha == null ? "" : " AND f.id_fecha = ?")
                + " ORDER BY f.fecha, f.hora_inicio, f.id_fecha";
        var funciones = new ArrayList<Map<String, Object>>();
        try (var connection = abrirConexion(); var stmt = connection.prepareStatement(sql)) {
            int parametro = 1;
            if (publicas) {
                stmt.setObject(parametro++, ahora);
            }
            if (idFecha != null) {
                stmt.setInt(parametro, idFecha);
            }
            try (var rows = stmt.executeQuery()) {
                while (rows.next()) {
                    Map<String, Object> funcion = new HashMap<>();
                    funcion.put("idEvento", rows.getInt("id_evento"));
                    funcion.put("idCategoria", rows.getInt("id_categoria"));
                    funcion.put("idSede", rows.getInt("id_sede"));
                    funcion.put("idFecha", rows.getInt("id_fecha"));
                    funcion.put("titulo", rows.getString("titulo"));
                    funcion.put("estado", rows.getString("estado"));
                    funcion.put("descripcion", rows.getString("descripcion"));
                    String categoria = rows.getString("categoria");
                    funcion.put("categoria", categoria);
                    funcion.put("requiereFin", requiereHoraFin(categoria));
                    funcion.put("sede", rows.getString("sede"));
                    funcion.put("ciudad", nombreCiudad(rows.getString("ciudad")));
                    var fecha = rows.getDate("fecha");
                    var inicio = rows.getTime("hora_inicio");
                    var fin = rows.getTime("hora_fin");
                    funcion.put("fecha", fecha);
                    funcion.put("hora", inicio);
                    funcion.put("horaFin", fin);
                    if (!publicas) {
                        var limite = fecha.toLocalDate().atTime((fin == null ? inicio : fin).toLocalTime());
                        funcion.put("finalizada", !limite.isAfter(ahora));
                    }
                    funciones.add(funcion);
                }
            }
        }
        return funciones;
    }

    public List<Map<String, Object>> listarZonas(int idFecha) throws SQLException {
        String sql = """
            SELECT z.id_zona, z.nombre, z.tipo_acceso, i.precio_base,
                   GREATEST(0, i.capacidad_venta - i.cantidad_reservada - i.cantidad_vendida) AS disponibles
            FROM inventario_zona_fecha i
            JOIN fecha_evento f ON f.id_fecha = i.id_fecha
            JOIN zona z ON z.id_zona = i.id_zona AND z.id_sede = f.id_sede
            WHERE i.id_fecha = ?
            ORDER BY i.precio_base, z.id_zona
            """;
        var zonas = new ArrayList<Map<String, Object>>();
        try (var connection = abrirConexion(); var stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, idFecha);
            try (var rows = stmt.executeQuery()) {
                while (rows.next()) {
                    String acceso = rows.getString("tipo_acceso");
                    zonas.add(Map.of("id", rows.getInt("id_zona"), "nombre", rows.getString("nombre"),
                            "acceso", acceso, "precio", rows.getBigDecimal("precio_base"),
                            "numerada", "numerado".equalsIgnoreCase(acceso) || "numerada".equalsIgnoreCase(acceso),
                            "disponibles", rows.getInt("disponibles")));
                }
            }
        }
        return zonas;
    }

    public List<Evento> listarEventos() {
        var eventos = new ArrayList<Evento>();
        try {
            for (var funcion : listarFunciones()) {
                var evento = new Evento();
                evento.setId((Integer) funcion.get("idEvento"));
                evento.setIdCategoria((Integer) funcion.get("idCategoria"));
                evento.setIdSede((Integer) funcion.get("idSede"));
                evento.setTitulo((String) funcion.get("titulo"));
                evento.setDescripcion((String) funcion.get("descripcion"));
                var fecha = (java.sql.Date) funcion.get("fecha");
                var hora = (Time) funcion.get("hora");
                evento.setFechaHora(Timestamp.valueOf(fecha.toLocalDate().atTime(hora.toLocalTime())));
                eventos.add(evento);
            }
        } catch (SQLException ex) {
            throw new IllegalStateException("No se pudo consultar la cartelera", ex);
        }
        return eventos;
    }
}
