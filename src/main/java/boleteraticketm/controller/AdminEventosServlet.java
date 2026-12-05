
package boleteraticketm.controller;

import boleteraticketm.Dao.AdminEventosDAO;
import boleteraticketm.Dao.AdminEventosDAO.Horario;
import boleteraticketm.Dao.AdminEventosDAO.TarifaZona;
import boleteraticketm.Dao.EventoDAO;
import boleteraticketm.model.BusquedaPorPalabras;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.time.DateTimeException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/eventos")
public class AdminEventosServlet extends HttpServlet {

    private final EventoDAO eventos = new EventoDAO();
    private final AdminEventosDAO admin = new AdminEventosDAO();

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse res)
            throws IOException, ServletException {

        try {

            String funcion = req.getParameter("funcion");

            if (funcion == null || funcion.isBlank()) {

                var funciones =
                    eventos.consultarFuncionesAdministrativas(null);

                var prefijos = BusquedaPorPalabras.prefijos(texto(req, "buscar"));
                req.setAttribute("nombresFunciones", funciones.stream()
                    .map(item -> (String) item.get("titulo"))
                    .distinct().sorted(String.CASE_INSENSITIVE_ORDER).toList());

                String fecha = texto(req, "fechaFiltro");
                String estado = texto(req, "estadoFiltro");

                req.setAttribute(
                    "hayFunciones", !funciones.isEmpty()
                );

                req.setAttribute(
                    "funciones",
                    funciones.stream()
                        .filter(item -> coincide(
                            item, prefijos, fecha, estado
                        ))
                        .toList()
                );

                req.setAttribute(
                    "categorias", eventos.listarCategorias()
                );

                var sedes = admin.sedes();
                req.setAttribute("sedes", sedes);
                String sedeEditar = texto(req, "sedeEditar");
                sedes.stream()
                    .filter(sede -> sede.get("id").toString().equals(sedeEditar))
                    .findFirst()
                    .ifPresent(sede -> req.setAttribute("sedeEditada", sede));

                req.setAttribute(
                    "eventosActivos", admin.eventosActivos()
                );

            } else {

                int id = entero(funcion, 1);

                var resultado =
                    eventos.consultarFuncionesAdministrativas(id);

                if (resultado.isEmpty()) {
                    res.sendError(
                        HttpServletResponse.SC_NOT_FOUND
                    );
                    return;
                }

                req.setAttribute("funcion", resultado.get(0));

                if (!"cancelado".equals(
                        resultado.get(0).get("estado"))) {

                    req.setAttribute("zonas", admin.zonas(id));

                    req.setAttribute(
                        "categorias", eventos.listarCategorias()
                    );
                }
            }

        } catch (IllegalArgumentException ex) {

            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;

        } catch (SQLException ex) {

            log("No se pudieron consultar las funciones para administración", ex);

            res.sendError(
                HttpServletResponse.SC_SERVICE_UNAVAILABLE
            );
            return;
        }

        req.getRequestDispatcher(
            "/WEB-INF/Vista/Admin-Eventos.jsp"
        ).forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse res)
            throws IOException, ServletException {

        req.setCharacterEncoding("UTF-8");

        var sesion = req.getSession(false);

        if (sesion == null
                || !(sesion.getAttribute("usuarioId")
                    instanceof Integer responsable)
                || !(sesion.getAttribute("tokenSesion")
                    instanceof String token)
                || !token.equals(req.getParameter("token"))) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {

            String accion = texto(req, "accion");
            int funcion = switch (accion) {

                case "sede" -> {

                    admin.crearSede(
                        campoSede(req, "nombre", 150),
                        campoSede(req, "direccion", 255),
                        campoSede(req, "ciudad", 100),
                        entero(req.getParameter("capacidad"), 1)
                    );

                    yield 0;
                }

                case "eliminarSede" -> {
                    admin.eliminarSede(entero(req.getParameter("sedeEditar"), 1));
                    yield 0;
                }

                case "editarSede" -> {
                    admin.editarSede(
                        entero(req.getParameter("sedeEditar"), 1),
                        campoSede(req, "nombre", 150),
                        campoSede(req, "direccion", 255),
                        campoSede(req, "ciudad", 100),
                        entero(req.getParameter("capacidad"), 1)
                    );
                    yield 0;
                }

                case "crear" -> {

                    String descripcion =
                        texto(req, "descripcion").strip();

                    if (descripcion.length() > 4000) {
                        throw new IllegalArgumentException(
                            "Revisa la descripción del evento."
                        );
                    }

                    yield admin.crearEvento(
                        nombreEvento(req),
                        descripcion,
                        entero(req.getParameter("categoria"), 1),
                        responsable,
                        entero(req.getParameter("sede"), 1),
                        horariosDelDia(req),
                        tarifasIniciales(req)
                    );
                }

                case "agregar" -> admin.agregarFunciones(
                    entero(req.getParameter("evento"), 1),
                    entero(req.getParameter("sede"), 1),
                    horariosDelDia(req)
                );

                case "horario" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    admin.modificarHorario(id, horario(req));

                    yield id;
                }

                case "nombre" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    admin.editarEvento(
                        id,
                        nombreEvento(req),
                        entero(req.getParameter("categoria"), 1)
                    );

                    yield id;
                }

                case "cancelar" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    if (!"si".equals(
                            req.getParameter("confirmar"))) {

                        throw new IllegalArgumentException(
                            "Confirma que quieres cancelar todas las funciones del evento."
                        );
                    }

                    admin.cancelarEvento(id);

                    yield id;
                }

                case "ocultar", "mostrar" -> {

                    admin.cambiarVisibilidad(
                        entero(req.getParameter("evento"), 1),
                        "mostrar".equals(
                            req.getParameter("accion")
                        )
                    );

                    yield 0;
                }

                case "numeroSala" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    String numero =
                        texto(req, "numeroSala").strip();

                    admin.guardarNumeroSala(
                        id,
                        entero(req.getParameter("zona"), 1),
                        numero.isEmpty()
                            ? null : entero(numero, 1)
                    );

                    yield id;
                }

                case "boletos" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    Integer cupo =
                        "si".equals(req.getParameter("editarCupo"))
                            ? entero(req.getParameter("cupo"), 0)
                            : null;

                    admin.guardarBoletos(
                        id,
                        entero(req.getParameter("zona"), 1),
                        cupo,
                        precio(req)
                    );

                    yield id;
                }

                case "zona" -> {

                    int id = entero(
                        req.getParameter("funcion"), 1
                    );

                    String nombre =
                        texto(req, "nombreZona").strip();

                    if (nombre.isEmpty() || nombre.length() > 100) {
                        throw new IllegalArgumentException(
                            "Ingresa un nombre de zona de hasta 100 caracteres."
                        );
                    }

                    int capacidad = entero(
                        req.getParameter("capacidadZona"), 1
                    );

                    admin.crearZona(
                        id,
                        nombre,
                        capacidad,
                        entero(req.getParameter("cupo"), 0),
                        precio(req),
                        0,
                        10
                    );

                    yield id;
                }

                default -> throw new IllegalArgumentException(
                    "La acción solicitada no es válida."
                );
            };

            if ("eliminarSede".equals(accion)) {
                res.sendRedirect(req.getContextPath() + "/admin/eventos?sedeEliminada=1#editar-sedes");
                return;
            }

            String destino = funcion == 0
                ? "?guardado=1"
                : "?funcion=" + funcion + "&guardado=1";

            if (funcion == 0) {

                for (String filtro : new String[]{
                        "buscar", "fechaFiltro", "estadoFiltro", "sedeEditar"}) {

                    if (req.getParameter(filtro) != null) {

                        destino += "&" + filtro + "="
                            + URLEncoder.encode(
                                req.getParameter(filtro),
                                StandardCharsets.UTF_8
                            );
                    }
                }
            }

            res.sendRedirect(
                req.getContextPath() + "/admin/eventos" + destino
            );

        } catch (NumberFormatException | DateTimeException ex) {

            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);

            req.setAttribute(
                "error", "Revisa los datos del formulario."
            );

            doGet(req, res);

        } catch (AdminEventosDAO.RegistroDuplicado ex) {
            res.setStatus(HttpServletResponse.SC_CONFLICT);
            req.setAttribute("error", ex.getMessage());
            doGet(req, res);
        } catch (IllegalArgumentException ex) {

            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);

            req.setAttribute("error", ex.getMessage());

            doGet(req, res);

        } catch (SQLException ex) {

            if (ex.getErrorCode() == 1062
                    && ("agregar".equals(req.getParameter("accion"))
                    || "horario".equals(req.getParameter("accion")))) {

                res.setStatus(HttpServletResponse.SC_CONFLICT);

                req.setAttribute(
                    "error",
                    "El evento ya tiene una función en esa sede, fecha y hora."
                );

            } else {

                log("No se pudo guardar la configuración de la función", ex);

                res.setStatus(
                    HttpServletResponse.SC_SERVICE_UNAVAILABLE
                );

                req.setAttribute(
                    "error", "No se pudo guardar el cambio."
                );
            }

            doGet(req, res);
        }
    }

    private boolean coincide(
            Map<String, Object> funcion,
            List<String> prefijos, String fecha, String estado) {

        boolean finalizada =
            Boolean.TRUE.equals(funcion.get("finalizada"));

        boolean coincideEstado = switch (estado) {
            case "pasadas" -> finalizada;
            case "visibles" ->
                "activo".equals(funcion.get("estado"))
                    && !finalizada;
            case "ocultas" ->
                "inactivo".equals(funcion.get("estado"));
            case "canceladas" ->
                "cancelado".equals(funcion.get("estado"));
            default -> true;
        };

        return coincideEstado
            && BusquedaPorPalabras.coincide((String) funcion.get("titulo"), prefijos)
            && (fecha.isEmpty()
                || fecha.equals(funcion.get("fecha").toString()));
    }

    private Map<Integer, TarifaZona> tarifasIniciales(HttpServletRequest req) {
        String[] zonas = req.getParameterValues("zonaBoleto");
        if (zonas == null) {
            throw new IllegalArgumentException("Completa el precio y el cupo de las zonas de la sede.");
        }
        var tarifas = new LinkedHashMap<Integer, TarifaZona>();
        for (String valor : zonas) {
            int zona = entero(valor, 0);
            int cupo = entero(req.getParameter("cupoZona_" + zona), 0);
            BigDecimal precio = precio(texto(req, "precioZona_" + zona));
            if (tarifas.putIfAbsent(zona, new TarifaZona(cupo, precio)) != null) {
                throw new IllegalArgumentException("La configuración incluye una zona repetida.");
            }
        }
        return tarifas;
    }

    private BigDecimal precio(HttpServletRequest req) {
        return precio(texto(req, "precio"));
    }

    private BigDecimal precio(String precio) {

        if (!precio.matches("[0-9]{1,10}(\\.[0-9]{1,2})?")) {
            throw new IllegalArgumentException(
                "Introduce un precio válido con hasta dos decimales."
            );
        }

        return new BigDecimal(precio);
    }

    private Horario horario(HttpServletRequest req) {

        return horario(
            LocalDate.parse(texto(req, "fecha")),
            texto(req, "inicio"),
            texto(req, "fin")
        );
    }

    private List<Horario> horariosDelDia(HttpServletRequest req) {

        var fecha = LocalDate.parse(texto(req, "fecha"));

        String[] inicios = req.getParameterValues("inicio");
        String[] fines = req.getParameterValues("fin");

        String cantidad = req.getParameter("cantidadFunciones");

        if (inicios == null
                || inicios.length == 0
                || inicios.length > 100
                || (fines != null && inicios.length != fines.length)
                || (cantidad != null
                    && entero(cantidad, 1) != inicios.length)) {

            throw new IllegalArgumentException(
                "Completa el horario de cada función del día."
            );
        }

        var horarios = new ArrayList<Horario>();
        var horasRegistradas = new HashSet<LocalTime>();

        for (int i = 0; i < inicios.length; i++) {

            var horario = horario(
                fecha, inicios[i], fines == null ? "" : fines[i]
            );

            if (!horasRegistradas.add(horario.inicio())) {
                throw new IllegalArgumentException(
                    "Cada función del día debe tener una hora de inicio distinta."
                );
            }

            horarios.add(horario);
        }

        return horarios;
    }

    private Horario horario(LocalDate fecha,
            String inicioIngresado, String finIngresado) {

        var inicio = LocalTime.parse(inicioIngresado);
        var fin = finIngresado.isBlank() ? null : LocalTime.parse(finIngresado);

        if (fecha.getYear() < 1000 || fecha.getYear() > 9999) {
            throw new IllegalArgumentException("Elige una fecha válida.");
        }

        return new Horario(fecha, inicio, fin);
    }

    private String campoSede(HttpServletRequest req,
            String campo, int maximo) {

        String valor = texto(req, campo).strip();

        if (valor.isEmpty() || valor.length() > maximo) {
            throw new IllegalArgumentException(
                "Revisa el nombre, la dirección y la ciudad de la sede."
            );
        }

        return valor;
    }

    private String nombreEvento(HttpServletRequest req) {

        String nombre = texto(req, "nombre").strip();

        if (nombre.isEmpty() || nombre.length() > 150) {
            throw new IllegalArgumentException(
                "Ingresa un nombre de hasta 150 caracteres."
            );
        }

        return nombre;
    }

    private int entero(String valor, int minimo) {

        int numero = Integer.parseInt(valor);

        if (numero < minimo) {
            throw new IllegalArgumentException(
                "Revisa los datos del formulario."
            );
        }

        return numero;
    }

    private String texto(HttpServletRequest req, String nombre) {

        String valor = req.getParameter(nombre);

        return valor == null ? "" : valor;
    }
}
