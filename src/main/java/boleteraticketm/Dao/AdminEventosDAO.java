
package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AdminEventosDAO {

    public static final class RegistroDuplicado extends IllegalArgumentException {
        private RegistroDuplicado(String mensaje) {
            super(mensaje);
        }
    }

    public record Horario(LocalDate fecha, LocalTime inicio, LocalTime fin) {}

    public record TarifaZona(int cupo, BigDecimal precio) {}

    private record InventarioInicial(int zona, int cupo, BigDecimal precio) {}

    public List<Map<String, Object>> sedes() throws SQLException {
        String sql = """
            SELECT s.id_sede, CONCAT(s.nombre, ' · ', s.ciudad) AS sede,
                s.nombre, s.direccion, s.ciudad, s.capacidad_total,
                z.id_zona, z.nombre AS zona,
                LEAST(z.capacidad, s.capacidad_total) AS capacidad
            FROM sede s
            LEFT JOIN zona z ON z.id_sede = s.id_sede
            WHERE 1 = 1 %s
            ORDER BY s.ciudad, s.nombre, s.id_sede, z.nombre
            """;
        var sedes = new LinkedHashMap<Integer, Map<String, Object>>();
        var zonas = new LinkedHashMap<Integer, List<Map<String, Object>>>();

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql.formatted(filtroSedeActiva(conexion)));
             var filas = consulta.executeQuery()) {
            while (filas.next()) {
                int sede = filas.getInt("id_sede");
                var zonasSede = zonas.computeIfAbsent(sede, id -> new ArrayList<>());
                sedes.putIfAbsent(sede, Map.of(
                    "id", sede, "nombre", filas.getString("sede"), "zonas", zonasSede,
                    "nombreSede", filas.getString("nombre"), "direccion", filas.getString("direccion"),
                    "ciudad", filas.getString("ciudad"), "capacidadTotal", filas.getInt("capacidad_total")
                ));
                int zona = filas.getInt("id_zona");
                zonasSede.add(Map.of(
                    "id", zona,
                    "nombre", zona == 0 ? "General" : filas.getString("zona"),
                    "capacidad", filas.getInt(zona == 0 ? "capacidad_total" : "capacidad")
                ));
            }
        }
        return new ArrayList<>(sedes.values());
    }

    public void crearSede(String nombre, String direccion,
            String ciudad, int capacidad) throws SQLException {

        String sql = """
            INSERT INTO sede (nombre, direccion, ciudad, capacidad_total)
            VALUES (?, ?, ?, ?)
            """;

        try (var conexion = abrirParaValidarDuplicados();
             var consulta = conexion.prepareStatement(sql)) {

            comprobarSedeDuplicada(conexion, 0, nombre, ciudad);
            consulta.setString(1, nombre);
            consulta.setString(2, direccion);
            consulta.setString(3, ciudad);
            consulta.setInt(4, capacidad);
            consulta.executeUpdate();
        }
    }

    public void editarSede(int sede, String nombre, String direccion,
            String ciudad, int capacidad) throws SQLException {
        try (var conexion = abrirParaValidarDuplicados()) {
            conexion.setAutoCommit(false);
            try {
                int capacidadActual = bloquearCapacidadSede(conexion, sede);
                comprobarSedeDuplicada(conexion, sede, nombre, ciudad);
                if (capacidad < capacidadActual) {
                    validarReduccionCapacidad(conexion, sede, capacidad);
                }

                try (var consulta = conexion.prepareStatement("""
                        UPDATE sede SET nombre = ?, direccion = ?, ciudad = ?, capacidad_total = ?
                        WHERE id_sede = ?
                        """)) {
                    consulta.setString(1, nombre);
                    consulta.setString(2, direccion);
                    consulta.setString(3, ciudad);
                    consulta.setInt(4, capacidad);
                    consulta.setInt(5, sede);
                    consulta.executeUpdate();
                }
                conexion.commit();
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    public void eliminarSede(int sede) throws SQLException {
        String sql = """
            UPDATE sede SET eliminada_en = CURRENT_TIMESTAMP
            WHERE id_sede = ? AND eliminada_en IS NULL
            """;
        try (var conexion = abrirParaValidarDuplicados()) {
            if (!admiteEliminarSedes(conexion)) {
                throw new IllegalArgumentException(
                    "Para eliminar sedes, aplica primero la migración agregar-eliminacion-sede.sql."
                );
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setInt(1, sede);
                if (consulta.executeUpdate() == 0) {
                    throw new IllegalArgumentException("La sede ya fue eliminada o no existe.");
                }
            }
        }
    }

    private boolean admiteEliminarSedes(Connection conexion) throws SQLException {
        String sql = """
            SELECT 1 FROM information_schema.COLUMNS
            WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sede' AND COLUMN_NAME = 'eliminada_en'
            """;
        try (var consulta = conexion.prepareStatement(sql);
             var columnas = consulta.executeQuery()) {
            return columnas.next();
        }
    }

    private String filtroSedeActiva(Connection conexion) throws SQLException {
        return admiteEliminarSedes(conexion) ? " AND s.eliminada_en IS NULL" : "";
    }

    private void comprobarSedeDuplicada(Connection conexion, int sede, String nombre,
            String ciudad) throws SQLException {
        String sql = """
            SELECT s.id_sede, s.nombre, s.ciudad FROM sede s WHERE 1 = 1
            """;
        String ciudadBuscada = DuplicadosAgenda.ciudad(ciudad);
        String nombreBuscado = DuplicadosAgenda.normalizar(nombre);
        boolean mismaIdentidad = false;
        String coincidencia = null;

        try (var consulta = conexion.prepareStatement(sql + filtroSedeActiva(conexion));
             var filas = consulta.executeQuery()) {
            while (filas.next()) {
                String nombreExistente = filas.getString("nombre");
                String ciudadExistente = filas.getString("ciudad");
                if (!ciudadBuscada.equals(DuplicadosAgenda.ciudad(ciudadExistente))) continue;

                if (filas.getInt("id_sede") == sede) {
                    mismaIdentidad = nombreBuscado.equals(DuplicadosAgenda.normalizar(nombreExistente));
                } else if (DuplicadosAgenda.mismoLugar(nombreBuscado, DuplicadosAgenda.normalizar(nombreExistente))) {
                    coincidencia = nombreExistente + " · " + ciudadExistente;
                }
            }
        }

        if (!mismaIdentidad && coincidencia != null) {
            throw new RegistroDuplicado("Ya existe una sede con ese nombre en la misma ciudad: " + coincidencia + ".");
        }
    }

    private void validarReduccionCapacidad(Connection conexion, int sede, int capacidad)
            throws SQLException {
        String sql = """
            SELECT SUM(i.capacidad_venta) AS cupo
            FROM fecha_evento f
            JOIN evento e ON e.id_evento = f.id_evento
            JOIN inventario_zona_fecha i ON i.id_fecha = f.id_fecha
            WHERE f.id_sede = ? AND e.estado IN ('activo', 'inactivo')
                AND TIMESTAMP(f.fecha, COALESCE(f.hora_fin, f.hora_inicio)) > ?
            GROUP BY f.id_fecha
            HAVING SUM(i.capacidad_venta) > ?
            ORDER BY cupo DESC
            LIMIT 1
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, sede);
            consulta.setObject(2, LocalDateTime.now(ZoneId.of("America/Mexico_City")));
            consulta.setInt(3, capacidad);
            try (var filas = consulta.executeQuery()) {
                if (filas.next()) {
                    throw new IllegalArgumentException(
                        "Una función próxima tiene " + filas.getLong("cupo")
                        + " boletos de cupo. Ajusta primero el cupo de sus zonas."
                    );
                }
            }
        }
    }

    public List<Map<String, Object>> eventosActivos() throws SQLException {

        String sql = """
            SELECT e.id_evento, e.nombre, c.nombre AS categoria
            FROM evento e
            JOIN categoria c ON c.id_categoria = e.id_categoria
            WHERE e.estado = 'activo'
            ORDER BY e.nombre
            """;

        var resultado = new ArrayList<Map<String, Object>>();

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql);
             var filas = consulta.executeQuery()) {

            while (filas.next()) {
                resultado.add(Map.of(
                    "id", filas.getInt("id_evento"),
                    "nombre", filas.getString("nombre"),
                    "categoria", filas.getString("categoria"),
                    "requiereFin", EventoDAO.requiereHoraFin(filas.getString("categoria"))
                ));
            }
        }

        return resultado;
    }


    // CONSULTAR ZONAS DE UNA FUNCIÓN
    public List<Map<String, Object>> zonas(int funcion) throws SQLException {

        String sql = """
            SELECT
                z.id_zona,
                z.nombre,
                LEAST(z.capacidad, s.capacidad_total) AS capacidad,
                z.numero_sala,
                COALESCE(i.cantidad_reservada + i.cantidad_vendida, 0) AS ocupados,
                COALESCE(i.capacidad_venta,
                    LEAST(z.capacidad, s.capacidad_total)) AS cupo,
                COALESCE(i.precio_base, 0) AS precio
            FROM fecha_evento f
            JOIN sede s ON s.id_sede = f.id_sede
            JOIN zona z ON z.id_sede = s.id_sede
            LEFT JOIN inventario_zona_fecha i
                ON i.id_fecha = f.id_fecha
                AND i.id_zona = z.id_zona
            WHERE f.id_fecha = ?
            ORDER BY z.nombre
            """;

        var resultado = new ArrayList<Map<String, Object>>();

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql)) {

            consulta.setInt(1, funcion);

            try (var filas = consulta.executeQuery()) {

                while (filas.next()) {

                    var zona = new java.util.HashMap<String, Object>();

                    zona.put("id", filas.getInt("id_zona"));
                    zona.put("nombre", filas.getString("nombre"));
                    zona.put("capacidad", filas.getInt("capacidad"));
                    zona.put("ocupados", filas.getInt("ocupados"));
                    zona.put("cupo", filas.getInt("cupo"));
                    zona.put("precio", filas.getBigDecimal("precio"));
                    zona.put("numeroSala",
                        filas.getObject("numero_sala", Integer.class));

                    resultado.add(zona);
                }
            }
        }

        return resultado;
    }

    // CREAR EVENTO Y SU PRIMERA FUNCIÓN
    public int crearEvento(String nombre, String descripcion,
            int categoria, int responsable, int sede,
            List<Horario> horarios, Map<Integer, TarifaZona> tarifas) throws SQLException {

        String sql = """
            INSERT INTO evento
                (id_categoria, id_organizador, nombre, descripcion, estado)
            SELECT id_categoria, ?, ?, ?, 'activo'
            FROM categoria
            WHERE id_categoria = ? AND estado = 'activo'
            """;

        try (var conexion = abrirParaValidarDuplicados()) {

            conexion.setAutoCommit(false);

            try (var consulta = conexion.prepareStatement(
                    sql, Statement.RETURN_GENERATED_KEYS)) {

                consulta.setInt(1, responsable);
                consulta.setString(2, nombre);
                consulta.setString(3, descripcion);
                consulta.setInt(4, categoria);

                int evento = claveGenerada(
                    consulta,
                    "La categoría seleccionada ya no está activa."
                );

                int funcion = programarFunciones(
                    conexion, evento, sede, horarios, tarifas
                );

                conexion.commit();

                return funcion;

            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    public int agregarFunciones(int evento, int sede,
            List<Horario> horarios) throws SQLException {

        try (var conexion = abrirParaValidarDuplicados()) {

            conexion.setAutoCommit(false);

            try {
                int primera = programarFunciones(
                    conexion, evento, sede, horarios, null
                );

                conexion.commit();
                return primera;

            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    int programarFunciones(Connection conexion, int evento,
            int sede, List<Horario> horarios, Map<Integer, TarifaZona> tarifas)
            throws SQLException {

        if (horarios == null || horarios.isEmpty()) {
            throw new IllegalArgumentException(
                "Debes ingresar al menos un horario."
            );
        }

        String categoria;
        String nombre;
        try (var consulta = conexion.prepareStatement("""
                SELECT c.nombre AS categoria, e.nombre AS evento
                FROM evento e
                JOIN categoria c ON c.id_categoria = e.id_categoria
                WHERE e.id_evento = ? AND e.estado = 'activo'
                FOR UPDATE
                """)) {
            consulta.setInt(1, evento);
            try (var filas = consulta.executeQuery()) {
                if (!filas.next()) {
                    throw new IllegalArgumentException("Elige un evento activo.");
                }
                categoria = filas.getString("categoria");
                nombre = filas.getString("evento");
            }
        }
        if (horarios.size() > 1 && !EventoDAO.admiteProgramacionDiaria(categoria)) {
            throw new IllegalArgumentException(
                "Solo Cine y Teatro admiten varios horarios en este formulario."
            );
        }

        boolean requiereFin = EventoDAO.requiereHoraFin(categoria);
        var inventario = prepararInventario(conexion, sede, categoria, tarifas);
        int primera = agregarFuncion(
            conexion, evento, sede, nombre, horarioParaCategoria(horarios.get(0), requiereFin), inventario
        );

        for (var horario : horarios.subList(1, horarios.size())) {
            agregarFuncion(conexion, evento, sede, nombre, horarioParaCategoria(horario, requiereFin), inventario);
        }

        return primera;
    }

    // AGREGAR FUNCIÓN Y ASIGNAR AUTOMÁTICAMENTE TODAS SUS ZONAS
    private int agregarFuncion(Connection conexion, int evento,
            int sede, String nombre, Horario horario, List<InventarioInicial> inventario) throws SQLException {
        comprobarFuncionDuplicada(conexion, 0, sede, nombre, horario);

        String sql = """
            INSERT INTO fecha_evento
                (fecha, hora_inicio, hora_fin, id_evento, id_sede)
            SELECT ?, ?, ?, e.id_evento, s.id_sede
            FROM evento e
            CROSS JOIN sede s
            WHERE e.id_evento = ?
                AND s.id_sede = ?
                AND e.estado = 'activo'
            """;

        try (var consulta = conexion.prepareStatement(
                sql, Statement.RETURN_GENERATED_KEYS)) {

            asignarHorario(consulta, horario);
            consulta.setInt(4, evento);
            consulta.setInt(5, sede);

            // Obtener el ID de la función recién creada
            int idFecha = claveGenerada(
                consulta,
                "Elige un evento activo y una sede registrada."
            );

            for (var zona : inventario) {
                actualizarInventario(conexion, idFecha, zona.zona(), zona.cupo(), zona.precio());
            }

            return idFecha;
        }
    }

    private int bloquearCapacidadSede(Connection conexion, int sede) throws SQLException {
        try (var consulta = conexion.prepareStatement(
                "SELECT s.capacidad_total FROM sede s WHERE s.id_sede = ?"
                    + filtroSedeActiva(conexion) + " FOR UPDATE")) {
            consulta.setInt(1, sede);
            try (var filas = consulta.executeQuery()) {
                if (!filas.next()) {
                    throw new IllegalArgumentException("Elige una sede registrada.");
                }
                return filas.getInt(1);
            }
        }
    }

    private List<InventarioInicial> prepararInventario(Connection conexion,
            int sede, String categoria, Map<Integer, TarifaZona> tarifas) throws SQLException {
        int capacidadSede = bloquearCapacidadSede(conexion, sede);

        var inventario = new ArrayList<InventarioInicial>();
        try (var consulta = conexion.prepareStatement("""
                SELECT id_zona, nombre, capacidad FROM zona
                WHERE id_sede = ? ORDER BY id_zona FOR UPDATE
                """)) {
            consulta.setInt(1, sede);
            try (var filas = consulta.executeQuery()) {
                while (filas.next()) {
                    int zona = filas.getInt("id_zona");
                    int capacidad = Math.min(capacidadSede, filas.getInt("capacidad"));
                    var tarifa = tarifaInicial(tarifas, zona, filas.getString("nombre"), capacidad);
                    inventario.add(new InventarioInicial(zona, tarifa.cupo(), tarifa.precio()));
                }
            }
        }

        if (tarifas != null && inventario.isEmpty()) {
            var tarifa = tarifaInicial(tarifas, 0, "General", capacidadSede);
            if (tarifas.size() != 1) {
                throw new IllegalArgumentException("Revisa las zonas de la sede seleccionada.");
            }
            int zona = insertarZona(conexion, sede, "General", capacidadSede, categoria);
            inventario.add(new InventarioInicial(zona, tarifa.cupo(), tarifa.precio()));
        }
        if (tarifas != null && tarifas.size() != inventario.size()) {
            throw new IllegalArgumentException("Revisa las zonas de la sede seleccionada.");
        }
        return inventario;
    }

    private TarifaZona tarifaInicial(Map<Integer, TarifaZona> tarifas,
            int zona, String nombre, int capacidad) {
        if (tarifas == null) {
            return new TarifaZona(capacidad, BigDecimal.ZERO);
        }
        var tarifa = tarifas.get(zona);
        if (tarifa == null) {
            throw new IllegalArgumentException("Completa el precio y el cupo de " + nombre + ".");
        }
        if (tarifa.cupo() < 0 || tarifa.cupo() > capacidad) {
            throw new IllegalArgumentException(
                "El cupo de " + nombre + " debe estar entre 0 y " + capacidad + "."
            );
        }
        return tarifa;
    }

    public void modificarHorario(int funcion,
            Horario horario) throws SQLException {
        String sql = """
            UPDATE fecha_evento
            SET fecha = ?, hora_inicio = ?, hora_fin = ?
            WHERE id_fecha = ?
            """;

        try (var conexion = abrirParaValidarDuplicados()) {
            conexion.setAutoCommit(false);
            try (var consulta = conexion.prepareStatement(sql)) {
                var actual = buscarFuncionParaEditar(conexion, funcion);
                if (!actual.fecha().equals(horario.fecha())
                        || !DuplicadosAgenda.mismoMinuto(actual.inicio(), horario.inicio())) {
                    comprobarFuncionDuplicada(conexion, funcion, actual.sede(), actual.nombre(), horario);
                }
                asignarHorario(consulta, horarioParaCategoria(
                    horario, EventoDAO.requiereHoraFin(actual.categoria())
                ));
                consulta.setInt(4, funcion);
                consulta.executeUpdate();
                conexion.commit();
            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    private record FuncionEditable(int evento, int sede, String nombre, String categoria,
            LocalDate fecha, LocalTime inicio) {}

    private FuncionEditable buscarFuncionParaEditar(Connection conexion, int funcion) throws SQLException {
        try (var consulta = conexion.prepareStatement("""
                SELECT e.id_evento, f.id_sede, e.nombre AS evento, c.nombre AS categoria,
                       f.fecha, f.hora_inicio
                FROM fecha_evento f
                JOIN evento e ON e.id_evento = f.id_evento
                JOIN categoria c ON c.id_categoria = e.id_categoria
                WHERE f.id_fecha = ? AND e.estado IN ('activo', 'inactivo')
                FOR UPDATE
                """)) {
            consulta.setInt(1, funcion);
            try (var filas = consulta.executeQuery()) {
                if (!filas.next()) {
                    throw new IllegalArgumentException("El evento ya no admite cambios.");
                }
                return new FuncionEditable(filas.getInt("id_evento"), filas.getInt("id_sede"),
                    filas.getString("evento"), filas.getString("categoria"),
                    filas.getObject("fecha", LocalDate.class), filas.getObject("hora_inicio", LocalTime.class));
            }
        }
    }

    private void comprobarFuncionDuplicada(Connection conexion, int funcion, int sede,
            String nombre, Horario horario) throws SQLException {
        String sql = """
            SELECT e.nombre
            FROM fecha_evento f JOIN evento e ON e.id_evento = f.id_evento
            WHERE f.id_sede = ? AND f.fecha = ? AND f.id_fecha <> ?
                AND f.hora_inicio BETWEEN ? AND ?
            """;
        LocalTime minuto = horario.inicio().withSecond(0).withNano(0);
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, sede);
            consulta.setObject(2, horario.fecha());
            consulta.setInt(3, funcion);
            consulta.setObject(4, minuto);
            consulta.setObject(5, minuto.withSecond(59));
            rechazarNombresDuplicados(consulta, nombre);
        }
    }

    private void comprobarNombreDeEvento(Connection conexion, int evento, String nombre)
            throws SQLException {
        String sql = """
            SELECT e.nombre
            FROM fecha_evento propia
            JOIN fecha_evento otra ON otra.id_sede = propia.id_sede AND otra.fecha = propia.fecha
                AND TIME_FORMAT(otra.hora_inicio, '%H:%i') = TIME_FORMAT(propia.hora_inicio, '%H:%i')
                AND otra.id_evento <> propia.id_evento
            JOIN evento e ON e.id_evento = otra.id_evento
            WHERE propia.id_evento = ?
            """;
        try (var consulta = conexion.prepareStatement(sql)) {
            consulta.setInt(1, evento);
            rechazarNombresDuplicados(consulta, nombre);
        }
    }

    private void rechazarNombresDuplicados(PreparedStatement consulta, String nombre) throws SQLException {
        String buscado = DuplicadosAgenda.normalizar(nombre);
        try (var filas = consulta.executeQuery()) {
            while (filas.next()) {
                if (buscado.equals(DuplicadosAgenda.normalizar(filas.getString(1)))) {
                    throw new RegistroDuplicado(
                        "Ya existe un evento con ese nombre en la misma sede, fecha y hora de inicio."
                    );
                }
            }
        }
    }

    private Horario horarioParaCategoria(Horario horario, boolean requiereFin) {
        if (!requiereFin) {
            return new Horario(horario.fecha(), horario.inicio(), null);
        }
        if (horario.fin() == null || !horario.fin().isAfter(horario.inicio())) {
            throw new IllegalArgumentException(
                "Elige una hora de fin posterior a la de inicio."
            );
        }
        return horario;
    }

    public void editarEvento(int funcion, String nombre,
            int categoria) throws SQLException {

        String sql = """
            UPDATE evento e
            JOIN fecha_evento f ON f.id_evento = e.id_evento
            JOIN categoria c
                ON c.id_categoria = ? AND c.estado = 'activo'
            SET e.nombre = ?, e.id_categoria = c.id_categoria
            WHERE f.id_fecha = ?
                AND e.estado IN ('activo', 'inactivo')
            """;

        try (var conexion = abrirParaValidarDuplicados();
             var consulta = conexion.prepareStatement(sql)) {

            var actual = buscarFuncionParaEditar(conexion, funcion);
            if (!DuplicadosAgenda.normalizar(actual.nombre()).equals(DuplicadosAgenda.normalizar(nombre))) {
                comprobarNombreDeEvento(conexion, actual.evento(), nombre);
            }
            consulta.setInt(1, categoria);
            consulta.setString(2, nombre);
            consulta.setInt(3, funcion);
            consulta.executeUpdate();
        }
    }

    public void cancelarEvento(int funcion) throws SQLException {

        String sql = """
            UPDATE evento e
            JOIN fecha_evento f ON f.id_evento = e.id_evento
            SET e.estado = 'cancelado'
            WHERE f.id_fecha = ?
                AND e.estado IN ('activo', 'inactivo')
            """;

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql)) {

            consulta.setInt(1, funcion);
            consulta.executeUpdate();
        }
    }

    public void cambiarVisibilidad(int evento,
            boolean visible) throws SQLException {

        String sql = """
            UPDATE evento
            SET estado = ?
            WHERE id_evento = ? AND estado = ?
            """;

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql)) {

            consulta.setString(1, visible ? "activo" : "inactivo");
            consulta.setInt(2, evento);
            consulta.setString(3, visible ? "inactivo" : "activo");

            if (consulta.executeUpdate() != 1) {
                throw new IllegalArgumentException(
                    "El evento ya no admite ese cambio de visibilidad."
                );
            }
        }
    }

    public void guardarNumeroSala(int funcion, int zona,
            Integer numero) throws SQLException {

        String sql = """
            UPDATE zona z
            JOIN fecha_evento f ON f.id_sede = z.id_sede
            JOIN evento e ON e.id_evento = f.id_evento
                AND e.estado IN ('activo', 'inactivo')
            JOIN categoria c ON c.id_categoria = e.id_categoria
                AND LOWER(c.nombre) = 'cine'
            SET z.numero_sala = ?
            WHERE f.id_fecha = ? AND z.id_zona = ?
            """;

        try (var conexion = abrir();
             var consulta = conexion.prepareStatement(sql)) {

            consulta.setObject(1, numero, Types.INTEGER);
            consulta.setInt(2, funcion);
            consulta.setInt(3, zona);

            if (consulta.executeUpdate() != 1) {
                throw new IllegalArgumentException(
                    "La zona seleccionada no pertenece a esta función de cine."
                );
            }
        }
    }

    public void guardarBoletos(int funcion, int zona,
            Integer cupoPersonalizado, BigDecimal precio)
            throws SQLException {

        String bloquearZona = """
            SELECT
                LEAST(z.capacidad, s.capacidad_total) AS capacidad,
                COALESCE(i.capacidad_venta,
                    LEAST(z.capacidad, s.capacidad_total)) AS cupo
            FROM fecha_evento f
            JOIN sede s ON s.id_sede = f.id_sede
            JOIN evento e ON e.id_evento = f.id_evento
                AND e.estado IN ('activo', 'inactivo')
            JOIN zona z ON z.id_sede = f.id_sede
            LEFT JOIN inventario_zona_fecha i
                ON i.id_fecha = f.id_fecha
                AND i.id_zona = z.id_zona
            WHERE f.id_fecha = ? AND z.id_zona = ?
            FOR UPDATE
            """;

        try (var conexion = abrir()) {

            conexion.setAutoCommit(false);

            try (var consulta = conexion.prepareStatement(bloquearZona)) {

                consulta.setInt(1, funcion);
                consulta.setInt(2, zona);

                int cupo;

                try (var filas = consulta.executeQuery()) {

                    if (!filas.next()) {
                        throw new IllegalArgumentException(
                            "La zona no pertenece a la sede de esta función."
                        );
                    }

                    cupo = cupoPersonalizado == null
                        ? filas.getInt("cupo")
                        : cupoPersonalizado;

                    if (cupo < 0 || cupo > filas.getInt("capacidad")) {
                        throw new IllegalArgumentException(
                            "El cupo no puede superar la capacidad de una zona de la sede."
                        );
                    }
                }

                actualizarInventario(
                    conexion, funcion, zona, cupo, precio
                );

                conexion.commit();

            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    // CREAR ZONA SIN COLUMNAS ADICIONALES
    public void crearZona(int funcion, String nombre,
            int capacidad, int cupo, BigDecimal precio,
            int filasConfiguradas, int asientosPorFila)
            throws SQLException {

        try (var conexion = abrir()) {

            conexion.setAutoCommit(false);

            try {
                crearZona(conexion, funcion, nombre,
                    capacidad, cupo, precio);

                conexion.commit();

            } catch (SQLException | RuntimeException ex) {
                conexion.rollback();
                throw ex;
            }
        }
    }

    void crearZona(Connection conexion, int funcion,
            String nombre, int capacidad, int cupo,
            BigDecimal precio) throws SQLException {

        if (cupo > capacidad) {
            throw new IllegalArgumentException(
                "El cupo de boletos no puede superar la capacidad de la zona."
            );
        }

        String sedeFuncion = """
            SELECT s.id_sede, s.capacidad_total, c.nombre
            FROM fecha_evento f
            JOIN sede s ON s.id_sede = f.id_sede
            JOIN evento e ON e.id_evento = f.id_evento
                AND e.estado IN ('activo', 'inactivo')
            JOIN categoria c ON c.id_categoria = e.id_categoria
            WHERE f.id_fecha = ?
            FOR UPDATE
            """;

        int sede;
        String categoria;

        try (var consulta = conexion.prepareStatement(sedeFuncion)) {

            consulta.setInt(1, funcion);

            try (var filas = consulta.executeQuery()) {

                if (!filas.next()) {
                    throw new IllegalArgumentException(
                        "La función ya no está disponible para agregar zonas."
                    );
                }

                if (capacidad > filas.getInt("capacidad_total")) {
                    throw new IllegalArgumentException(
                        "La capacidad de la zona no puede superar la capacidad de la sede."
                    );
                }

                sede = filas.getInt("id_sede");
                categoria = filas.getString("nombre");
            }
        }

        int zona = insertarZona(conexion, sede, nombre, capacidad, categoria);
        actualizarInventario(conexion, funcion, zona, cupo, precio);
    }

    private int insertarZona(Connection conexion, int sede, String nombre,
            int capacidad, String categoria) throws SQLException {
        String acceso = "Festivales".equalsIgnoreCase(categoria)
                ? "general" : "numerado";

        String sql = """
            INSERT INTO zona
                (id_sede, nombre, capacidad, tipo_acceso)
            SELECT ?, ?, ?, ?
            WHERE NOT EXISTS (
                SELECT 1 FROM zona
                WHERE id_sede = ? AND nombre = ?
            )
            """;

        try (var consulta = conexion.prepareStatement(
                sql, Statement.RETURN_GENERATED_KEYS)) {

            consulta.setInt(1, sede);
            consulta.setString(2, nombre);
            consulta.setInt(3, capacidad);
            consulta.setString(4, acceso);
            consulta.setInt(5, sede);
            consulta.setString(6, nombre);

            return claveGenerada(
                consulta,
                "Esa zona ya existe en la sede. Edita su precio y cupo en la lista."
            );
        }
    }

    // INSERTAR O ACTUALIZAR INVENTARIO DE UNA ZONA
    private void actualizarInventario(Connection conexion,
            int funcion, int zona, int cupo,
            BigDecimal precio) throws SQLException {

        String sql = """
            SELECT cantidad_reservada + cantidad_vendida
            FROM inventario_zona_fecha
            WHERE id_fecha = ? AND id_zona = ?
            FOR UPDATE
            """;

        try (var consulta = conexion.prepareStatement(sql)) {

            consulta.setInt(1, funcion);
            consulta.setInt(2, zona);

            try (var filas = consulta.executeQuery()) {

                if (filas.next() && filas.getLong(1) > cupo) {
                    throw new IllegalArgumentException(
                        "El cupo no puede quedar por debajo de los boletos vendidos y reservados."
                    );
                }
            }
        }

        String guardar = """
            INSERT INTO inventario_zona_fecha
                (capacidad_venta, precio_base, id_fecha, id_zona)
            VALUES (?, ?, ?, ?)
            ON DUPLICATE KEY UPDATE
                capacidad_venta = VALUES(capacidad_venta),
                precio_base = VALUES(precio_base)
            """;

        try (var consulta = conexion.prepareStatement(guardar)) {

            consulta.setInt(1, cupo);
            consulta.setBigDecimal(2, precio);
            consulta.setInt(3, funcion);
            consulta.setInt(4, zona);
            consulta.executeUpdate();
        }
    }

    private void asignarHorario(PreparedStatement consulta,
            Horario horario) throws SQLException {

        consulta.setObject(1, horario.fecha());
        consulta.setObject(2, horario.inicio());
        if (horario.fin() == null) {
            consulta.setNull(3, Types.TIME);
        } else {
            consulta.setObject(3, horario.fin(), Types.TIME);
        }
    }

    private int claveGenerada(PreparedStatement consulta,
            String mensaje) throws SQLException {

        if (consulta.executeUpdate() != 1) {
            throw new IllegalArgumentException(mensaje);
        }

        try (var claves = consulta.getGeneratedKeys()) {

            if (claves.next()) {
                return claves.getInt(1);
            }
        }

        throw new SQLException(
            "No se recibió la clave del registro creado."
        );
    }

    private Connection abrirParaValidarDuplicados() throws SQLException {
        var conexion = abrir();
        // DriverManager abre una conexión física: al cerrarla, se libera este bloqueo de sesión.
        try (var consulta = conexion.prepareStatement(
                "SELECT GET_LOCK(SHA2(CONCAT(DATABASE(), ':boletera-agenda'), 256), 5)");
             var resultado = consulta.executeQuery()) {
            if (!resultado.next() || resultado.getInt(1) != 1) {
                throw new SQLException("No se pudo reservar el turno para validar duplicados.");
            }
            return conexion;
        } catch (SQLException ex) {
            try {
                conexion.close();
            } catch (SQLException cierre) {
                ex.addSuppressed(cierre);
            }
            throw ex;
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
