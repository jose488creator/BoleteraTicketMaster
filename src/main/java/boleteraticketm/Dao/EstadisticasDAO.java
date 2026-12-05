package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import boleteraticketm.model.BusquedaPorPalabras;
import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class EstadisticasDAO {

    public record Filtros(String ciudad, String sede, String evento,
            LocalDate fecha, LocalTime hora) {}

    public record Informe(List<Map<String, Object>> eventos,
            Map<String, Object> seleccionado, Map<String, Object> resumen,
            List<Map<String, Object>> zonas, List<Map<String, Object>> horarios,
            Map<String, List<String>> sugerencias) {}

    private static final String DATOS = """
        , pagadas AS (
            SELECT b.id_fecha, b.id_zona, c.id_compra, dc.precio_unitario
            FROM funciones f
            JOIN boleto b ON b.id_fecha = f.id_fecha
            JOIN detalle_compra dc ON dc.id_boleto = b.id_boleto
            JOIN compra c ON c.id_compra = dc.id_compra AND c.estado = 'pagada'
        ), ventas AS (
            SELECT id_fecha, id_zona, COUNT(*) AS vendidos, SUM(precio_unitario) AS ingresos
            FROM pagadas GROUP BY id_fecha, id_zona
        ), zonas_funcion AS (
            SELECT i.id_fecha, i.id_zona
            FROM inventario_zona_fecha i JOIN funciones f ON f.id_fecha = i.id_fecha
            UNION
            SELECT id_fecha, id_zona FROM ventas
        ), metricas AS (
            SELECT f.id_evento, f.evento, zf.id_zona,
                COALESCE(v.vendidos, 0) AS vendidos,
                GREATEST(COALESCE(i.capacidad_venta, 0) - COALESCE(v.vendidos, 0), 0) AS sinVender,
                COALESCE(v.ingresos, 0) AS ingresos
            FROM zonas_funcion zf
            JOIN funciones f ON f.id_fecha = zf.id_fecha
            LEFT JOIN ventas v ON v.id_fecha = zf.id_fecha AND v.id_zona = zf.id_zona
            LEFT JOIN inventario_zona_fecha i ON i.id_fecha = zf.id_fecha AND i.id_zona = zf.id_zona
        )
        """;

    private static final String EVENTOS = """
        , eventos_encontrados AS (
            SELECT id_evento, evento, COUNT(*) AS funciones FROM funciones GROUP BY id_evento, evento
        ), totales AS (
            SELECT id_evento, SUM(vendidos) AS vendidos, SUM(sinVender) AS sinVender,
                SUM(ingresos) AS ingresos
            FROM metricas GROUP BY id_evento
        )
        SELECT e.id_evento AS id, e.evento, e.funciones,
            COALESCE(t.vendidos, 0) AS vendidos, COALESCE(t.sinVender, 0) AS sinVender,
            COALESCE(t.ingresos, 0) AS ingresos,
            (SELECT COUNT(DISTINCT l.id_usuario)
                FROM watchlist_evento le JOIN watchlist l ON l.id_watchlist = le.id_watchlist
                WHERE le.id_evento = e.id_evento AND l.nombre = 'Mi lista') AS guardados
        FROM eventos_encontrados e
        LEFT JOIN totales t ON t.id_evento = e.id_evento
        ORDER BY e.evento, e.id_evento
        """;

    private static final String RESUMEN = """
        SELECT COALESCE(SUM(vendidos), 0) AS vendidos,
            COALESCE(SUM(sinVender), 0) AS sinVender,
            COALESCE(SUM(ingresos), 0) AS ingresos,
            (SELECT COUNT(DISTINCT id_compra) FROM pagadas) AS compras
        FROM metricas
        """;

    private static final String ZONAS = """
        SELECT m.evento, z.nombre AS zona, SUM(m.vendidos) AS vendidos,
            SUM(m.sinVender) AS sinVender, SUM(m.ingresos) AS ingresos
        FROM metricas m JOIN zona z ON z.id_zona = m.id_zona
        GROUP BY m.id_evento, m.evento, z.id_zona, z.nombre
        ORDER BY m.evento, z.nombre
        """;

    private static final String HORARIOS = """
        SELECT sede, ciudad, fecha, TIME_FORMAT(hora_inicio, '%H:%i') AS inicio
        FROM funciones ORDER BY fecha, hora_inicio, sede
        """;

    public Informe consultar(Filtros filtros, Integer eventoId) throws SQLException {
        try (var conexion = abrirConexion()) {
            conexion.setTransactionIsolation(Connection.TRANSACTION_REPEATABLE_READ);
            conexion.setReadOnly(true);
            conexion.setAutoCommit(false);
            var sugerencias = sugerencias(conexion);
            var eventos = consultar(conexion, filtros, sugerencias, null, EVENTOS);
            var seleccionado = eventos.stream()
                .filter(evento -> eventoId != null && ((Number) evento.get("id")).intValue() == eventoId)
                .findFirst().orElse(Map.of());
            var resumen = consultar(conexion, filtros, sugerencias, eventoId, RESUMEN).get(0);
            var zonas = consultar(conexion, filtros, sugerencias, eventoId, ZONAS);
            var horarios = seleccionado.isEmpty() ? List.<Map<String, Object>>of()
                : consultar(conexion, filtros, sugerencias, eventoId, HORARIOS);
            conexion.commit();
            return new Informe(eventos, seleccionado, resumen, zonas, horarios, sugerencias);
        }
    }

    private List<Map<String, Object>> consultar(Connection conexion, Filtros filtros,
            Map<String, List<String>> sugerencias, Integer eventoId, String reporte) throws SQLException {
        var sql = new StringBuilder("""
            WITH funciones AS (
                SELECT f.id_fecha, e.id_evento, e.nombre AS evento,
                    f.fecha, f.hora_inicio, s.nombre AS sede, s.ciudad
                FROM fecha_evento f
                JOIN evento e ON e.id_evento = f.id_evento
                JOIN sede s ON s.id_sede = f.id_sede
                WHERE 1 = 1
            """);
        var parametros = new ArrayList<Object>();
        agregarCoincidencias(sql, parametros, "s.ciudad", filtros.ciudad(), sugerencias.get("ciudad"));
        agregarCoincidencias(sql, parametros, "s.nombre", filtros.sede(), sugerencias.get("sede"));
        agregarCoincidencias(sql, parametros, "e.nombre", filtros.evento(), sugerencias.get("evento"));
        agregarFiltro(sql, parametros, "f.fecha = ?", filtros.fecha());
        agregarFiltro(sql, parametros, "TIME_FORMAT(f.hora_inicio, '%H:%i') = ?",
            filtros.hora() == null ? null : filtros.hora().withSecond(0).withNano(0).toString());
        agregarFiltro(sql, parametros, "e.id_evento = ?", eventoId);
        sql.append(")\n").append(DATOS).append(reporte);

        var resultados = new ArrayList<Map<String, Object>>();
        try (var consulta = conexion.prepareStatement(sql.toString())) {
            for (int indice = 0; indice < parametros.size(); indice++) {
                consulta.setObject(indice + 1, parametros.get(indice));
            }
            try (var filas = consulta.executeQuery()) {
                var columnas = filas.getMetaData();
                while (filas.next()) {
                    var fila = new LinkedHashMap<String, Object>();
                    for (int indice = 1; indice <= columnas.getColumnCount(); indice++) {
                        fila.put(columnas.getColumnLabel(indice), filas.getObject(indice));
                    }
                    resultados.add(fila);
                }
            }
        }
        return resultados;
    }

    private Map<String, List<String>> sugerencias(Connection conexion) throws SQLException {
        var valores = new LinkedHashMap<String, List<String>>();
        valores.put("ciudad", opciones(conexion, "SELECT DISTINCT ciudad FROM sede ORDER BY ciudad"));
        valores.put("sede", opciones(conexion, "SELECT DISTINCT nombre FROM sede ORDER BY nombre"));
        valores.put("evento", opciones(conexion, """
            SELECT DISTINCT e.nombre FROM evento e
            JOIN fecha_evento f ON f.id_evento = e.id_evento ORDER BY e.nombre
            """));
        return valores;
    }

    private List<String> opciones(Connection conexion, String sql) throws SQLException {
        var valores = new ArrayList<String>();
        try (var consulta = conexion.prepareStatement(sql); var filas = consulta.executeQuery()) {
            while (filas.next()) valores.add(filas.getString(1));
        }
        return valores;
    }

    private void agregarCoincidencias(StringBuilder sql, List<Object> parametros,
            String columna, String consulta, List<String> valores) {
        var prefijos = BusquedaPorPalabras.prefijos(consulta);
        if (prefijos.isEmpty()) return;

        var coincidencias = valores.stream()
            .filter(valor -> BusquedaPorPalabras.coincide(valor, prefijos)).toList();
        if (coincidencias.isEmpty()) {
            sql.append(" AND 1 = 0");
            return;
        }

        sql.append(" AND ").append(columna).append(" IN (")
            .append(String.join(", ", Collections.nCopies(coincidencias.size(), "?"))).append(")");
        parametros.addAll(coincidencias);
    }

    private void agregarFiltro(StringBuilder sql, List<Object> parametros,
            String condicion, Object valor) {
        if (valor == null || "".equals(valor)) return;
        sql.append(" AND ").append(condicion).append('\n');
        parametros.add(valor);
    }

    private Connection abrirConexion() throws SQLException {
        var conexion = new Conexion().getConexion();
        if (conexion == null) {
            throw new SQLException("No se pudo conectar con la base de datos.");
        }
        return conexion;
    }
}
