
package boleteraticketm.controller;

import boleteraticketm.Dao.AsientoDAO;
import boleteraticketm.Dao.BoletoDAO;
import boleteraticketm.Dao.EventoDAO;
import boleteraticketm.Dao.ListaEventosDAO;
import boleteraticketm.Dao.PedidoDAO;
import boleteraticketm.model.PagoSimulado;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.Instant;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

@WebServlet(name = "EventoServlet", urlPatterns = {"/eventos"})
public class EventoServlet extends HttpServlet {

    static final String SELECCION_PENDIENTE = "seleccionPendiente";
    private static final String VISTAS = "/WEB-INF/Vista/";
    private static final String PAGO_SIMULADO = "pagoSimulado";

    private static final Set<String> METODOS =
            Set.of("tarjeta", "transferencia", "oxxo");

    private final EventoDAO dao = new EventoDAO();
    private final AsientoDAO asientos = new AsientoDAO();
    private final ListaEventosDAO lista = new ListaEventosDAO();
    private final PedidoDAO pedidos = new PedidoDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        var sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("usuarioId") == null
                || !(sesion.getAttribute("tokenSesion") instanceof String token)
                || !token.equals(request.getParameter("token"))) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (request.getParameter("funcion") == null
                || request.getParameter("zona") == null
                || !"pago".equals(request.getParameter("paso"))) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        mostrar(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String ordenConfirmada = request.getParameter("pagoConfirmado");

        if (ordenConfirmada != null) {
            mostrarPagoConfirmado(request, response, ordenConfirmada);
            return;
        }

        mostrar(request, response);
    }

    private void mostrarPagoConfirmado(HttpServletRequest request,
            HttpServletResponse response, String orden)
            throws ServletException, IOException {

        response.setHeader("Cache-Control", "no-store");

        var sesion = request.getSession(false);

        if (sesion == null
                || !(sesion.getAttribute("usuarioId") instanceof Integer usuario)) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {

            var pedido = pedidos.buscar(usuario, UUID.fromString(orden));

            if (pedido == null || !pedido.pagada()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.getRequestDispatcher(
                    VISTAS + "Pago-Confirmado.jsp"
            ).forward(request, response);

        } catch (IllegalArgumentException ex) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST);

        } catch (SQLException ex) {

            log("No se pudo consultar la confirmación del pago", ex);

            response.sendError(
                    HttpServletResponse.SC_SERVICE_UNAVAILABLE
            );
        }
    }

    private void mostrar(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setHeader("Cache-Control", "no-store");

        String vista = "Catalogo-Eventos.jsp";

        try {

            if (request.getParameter("funcion") == null) {

                var funciones = dao.listarFunciones();
                var sedes = dao.listarSedes();

                var ciudades = sedes.stream()
                        .map(sede -> sede.get("ciudad"))
                        .filter(ciudad -> !ciudad.isBlank())
                        .distinct()
                        .sorted()
                        .toList();

                String ciudad = request.getParameter("ciudad");

                request.setAttribute("ciudades", ciudades);
                request.setAttribute("ciudadSeleccionada", ciudad);

                if (ciudad != null && !ciudad.isBlank()) {

                    funciones = funciones.stream()
                            .filter(funcion ->
                                    ciudad.equals(funcion.get("ciudad")))
                            .toList();

                    sedes = sedes.stream()
                            .filter(sede ->
                                    ciudad.equals(sede.get("ciudad")))
                            .toList();
                }

                request.setAttribute("sedes", sedes);
                request.setAttribute("funciones", funciones);
                request.setAttribute("categorias", dao.listarCategorias());

            } else {

                int idFecha = leerPositivo(request, "funcion");

                var funcion = dao.buscarFuncion(idFecha);

                if (funcion == null) {

                    response.setStatus(
                            HttpServletResponse.SC_NOT_FOUND
                    );

                    request.setAttribute(
                            "error",
                            "Esta función ya no aparece en la cartelera."
                    );

                } else {

                    vista = "Detalle-Evento.jsp";

                    var zonas = dao.listarZonas(idFecha);

                    String categoria =
                            (String) funcion.get("categoria");

                    // TODOS LOS EVENTOS PERMITEN SELECCIONAR ASIENTOS.
                    boolean festival = false;

                    // El mapa se habilita para todas las categorías.
                    boolean mostrarMapaDirecto = true;

                    request.setAttribute("funcion", funcion);
                    request.setAttribute("zonas", zonas);
                    request.setAttribute("festival", festival);

                    boolean teatro =
                            "Teatro".equalsIgnoreCase(categoria);

                    request.setAttribute("teatro", teatro);

                    if (teatro) {

                        request.setAttribute(
                                "zonasTeatro",
                                zonas.stream()
                                        .sorted(Comparator.comparingInt(
                                                zona -> ordenZonaTeatro(
                                                        (String) zona.get("nombre")
                                                )
                                        ))
                                        .toList()
                        );
                    }

                    if (request.getParameter("zona") != null
                            || request.getParameter("cantidad") != null
                            || request.getParameterValues("asiento") != null) {

                        int idZona = leerPositivo(request, "zona");

                        var zona = zonas.stream()
                                .filter(item ->
                                        item.get("id").equals(idZona))
                                .findFirst()
                                .orElse(null);

                        if (zona == null) {

                            response.setStatus(
                                    HttpServletResponse.SC_BAD_REQUEST
                            );

                            request.setAttribute(
                                    "aviso",
                                    "La zona seleccionada no pertenece a esta función."
                            );

                        } else if (prepararSeleccion(
                                request,
                                response,
                                idFecha,
                                idZona,
                                zona,
                                false,
                                true
                        )) {

                            if (Boolean.TRUE.equals(
                                    request.getAttribute("pasoPago"))
                                    && request.getSession()
                                            .getAttribute("usuarioId") == null) {

                                response.sendRedirect(
                                        request.getContextPath() + "/login"
                                );

                                return;
                            }

                            if (Boolean.TRUE.equals(
                                    request.getAttribute("pasoPago"))
                                    && procesarPago(request, response)) {

                                return;
                            }

                            vista = "Confirmacion-Compra.jsp";
                        }

                    } else if (mostrarMapaDirecto && zonas.size() == 1) {

                        var zona = zonas.get(0);

                        prepararSeleccion(
                                request,
                                response,
                                idFecha,
                                (Integer) zona.get("id"),
                                zona,
                                false,
                                true
                        );
                    }

                    if (mostrarMapaDirecto
                            && request.getAttribute("zonaNumerada")
                                    instanceof Map<?, ?> activa) {

                        request.setAttribute(
                                "zonasVisibles",
                                zonas.stream()
                                        .filter(zona ->
                                                !zona.get("id").equals(
                                                        activa.get("id")
                                                )
                                        )
                                        .toList()
                        );

                    } else {

                        request.setAttribute("zonasVisibles", zonas);
                    }
                }
            }

        } catch (IllegalArgumentException ex) {

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            request.setAttribute(
                    "error",
                    "La función, zona o cantidad seleccionada no es válida."
            );

        } catch (SQLException ex) {

            log("No se pudo consultar la cartelera", ex);

            response.setStatus(
                    HttpServletResponse.SC_SERVICE_UNAVAILABLE
            );

            request.setAttribute(
                    "error",
                    "La cartelera no está disponible por el momento. Intenta de nuevo más tarde."
            );
        }

        if ("Detalle-Evento.jsp".equals(vista)
                && request.getAttribute("funcion") instanceof Map<?, ?> funcion) {

            if (EventoDAO.admiteProgramacionDiaria(
                    (String) funcion.get("categoria"))) {

                try {

                    request.setAttribute(
                            "funcionesDelDia",
                            dao.listarFuncionesDelDia(
                                    (Integer) funcion.get("idEvento"),
                                    (Integer) funcion.get("idSede"),
                                    (java.sql.Date) funcion.get("fecha")
                            )
                    );

                } catch (SQLException ex) {

                    log("No se pudieron consultar los horarios del día", ex);
                }
            }

            var sesion = request.getSession(false);

            if (sesion != null
                    && sesion.getAttribute("usuarioId") instanceof Integer usuario) {

                try {

                    request.setAttribute(
                            "eventoGuardado",
                            lista.contiene(
                                    usuario,
                                    (Integer) funcion.get("idEvento")
                            )
                    );

                } catch (SQLException ex) {

                    log("No se pudo comprobar si el evento está guardado", ex);
                }
            }
        }

        request.getRequestDispatcher(
                VISTAS + vista
        ).forward(request, response);
    }

    private static int ordenZonaTeatro(String nombre) {

        return switch (nombre.strip().toUpperCase(Locale.ROOT)) {
            case "VIP" -> 0;
            case "ORQUESTA" -> 1;
            case "PREFERENTE 1" -> 2;
            case "PREFERENTE 2" -> 3;
            default -> 4;
        };
    }

    private boolean prepararSeleccion(
            HttpServletRequest request,
            HttpServletResponse response,
            int funcion,
            int idZona,
            Map<String, Object> zona,
            boolean festival,
            boolean ajustarButacasAlCupo
    ) throws SQLException {

        int disponibles = (Integer) zona.get("disponibles");

        String seleccion =
                "?funcion=" + funcion + "&zona=" + idZona;

        int cantidad;

        // Todas las categorías utilizan asientos numerados.
        var mapa = asientos.listarMapa(
                funcion,
                idZona,
                true
        );

        request.setAttribute("zonaNumerada", zona);

        request.setAttribute(
                "filasAsientos",
                agruparPorFila(mapa)
        );

        request.setAttribute(
                "puedeElegirAsientos",
                disponibles > 0
                && mapa.stream().anyMatch(
                        AsientoDAO.AsientoEnMapa::disponible
                )
        );

        var ids = request.getParameterValues("asiento");

        if (ids == null
                && request.getParameter("revisar") == null
                && request.getParameter("cantidad") == null) {

            return false;
        }

        var elegidos = new HashSet<Integer>();

        if (ids != null) {

            for (String id : ids) {
                elegidos.add(Integer.parseInt(id));
            }
        }

        var seleccionados = mapa.stream()
                .filter(asiento ->
                        asiento.disponible()
                        && elegidos.contains(asiento.id())
                )
                .toList();

        cantidad = seleccionados.size();

        if (ids == null
                || cantidad == 0
                || cantidad != ids.length
                || cantidad > disponibles
                || request.getParameter("cantidad") != null) {

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            request.setAttribute(
                    "aviso",
                    "Elige asientos disponibles de esta zona sin superar su cupo."
            );

            return false;
        }

        request.setAttribute(
                "filasSeleccionadas",
                agruparPorFila(seleccionados)
        );

        request.setAttribute(
                "asientosPago",
                seleccionados.stream()
                        .map(AsientoDAO.AsientoEnMapa::id)
                        .toList()
        );

        var destino = new StringBuilder(seleccion);

        for (var asiento : seleccionados) {

            destino.append("&asiento=")
                    .append(asiento.id());
        }

        seleccion = destino.toString();

        request.setAttribute("zona", zona);
        request.setAttribute("cantidad", cantidad);

        request.setAttribute(
                "subtotal",
                ((BigDecimal) zona.get("precio"))
                        .multiply(BigDecimal.valueOf(cantidad))
        );

        boolean pasoPago =
                "pago".equals(request.getParameter("paso"));

        request.setAttribute("pasoPago", pasoPago);

        request.setAttribute(
                "seleccionValidada",
                seleccion
        );

        request.setAttribute(
                "rutaPago",
                request.getContextPath()
                + "/eventos"
                + seleccion
                + "&paso=pago"
        );

        var sesion = request.getSession();

        if (sesion.getAttribute("usuarioId") == null) {

            sesion.setAttribute(
                    SELECCION_PENDIENTE,
                    seleccion + (pasoPago ? "&paso=pago" : "")
            );
        }

        return true;
    }

    private boolean procesarPago(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException, SQLException {

        String metodo = request.getParameter("metodo");

        boolean enviar = "POST".equals(request.getMethod());

        if (metodo == null || !METODOS.contains(metodo)) {

            if (enviar) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST
                );
            }

            return enviar;
        }

        request.setAttribute("metodoPago", metodo);

        String seleccion =
                (String) request.getAttribute("seleccionValidada");

        var sesion = request.getSession(false);

        int usuario = (Integer) sesion.getAttribute("usuarioId");

        Instant ahora = Instant.now();

        if (enviar) {

            if ("tarjeta".equals(metodo)) {

                String error = validarTarjetaDePrueba(
                        request,
                        ahora
                );

                if (error != null) {

                    response.setStatus(
                            HttpServletResponse.SC_BAD_REQUEST
                    );

                    request.setAttribute("errorPago", error);

                    return false;
                }
            }

            PagoSimulado pago;

            BigDecimal total =
                    (BigDecimal) request.getAttribute("subtotal");

            synchronized (sesion) {

                var previo = (PagoSimulado)
                        sesion.getAttribute(PAGO_SIMULADO);

                PedidoDAO.Pedido registrado =
                        previo != null
                        && previo.seleccion().equals(seleccion)
                        && previo.metodo().equals(metodo)
                        && previo.total().compareTo(total) == 0
                        && ahora.isBefore(previo.vence())
                        ? pedidos.buscar(usuario, previo.id())
                        : null;

                if (registrado != null
                        && !registrado.cancelacionSolicitada()) {

                    pago = previo;

                } else {

                    pago = PagoSimulado.crear(
                            seleccion,
                            metodo,
                            total,
                            ahora
                    );

                    var funcion =
                            (Map<?, ?>) request.getAttribute("funcion");

                    try {

                        pedidos.guardar(
                                usuario,
                                (String) funcion.get("titulo"),
                                pago,
                                ahora
                        );

                    } catch (BoletoDAO.NoDisponible ex) {

                        response.setStatus(
                                HttpServletResponse.SC_CONFLICT
                        );

                        request.setAttribute(
                                "errorPago",
                                ex.getMessage()
                        );

                        return false;
                    }

                    sesion.setAttribute(PAGO_SIMULADO, pago);
                }
            }

            String destino = "tarjeta".equals(metodo)
                    ? request.getContextPath()
                    + "/eventos?pagoConfirmado=" + pago.id()
                    : request.getAttribute("rutaPago")
                    + "&metodo=" + metodo
                    + "&orden=" + pago.id();

            response.sendRedirect(destino);

            return true;
        }

        String orden = request.getParameter("orden");

        if (orden == null) {
            return false;
        }

        var pedido = pedidos.buscar(
                usuario,
                UUID.fromString(orden)
        );

        if (pedido != null
                && pedido.pago().seleccion().equals(seleccion)
                && pedido.pago().metodo().equals(metodo)) {

            var pago = pedido.pago();

            boolean ordenPendiente =
                    !"tarjeta".equals(metodo);

            boolean vencido =
                    ordenPendiente && !ahora.isBefore(pago.vence());

            request.setAttribute("pagoTotal", pago.total());
            request.setAttribute("pagoVencido", vencido);

            request.setAttribute(
                    "pagoCancelacion",
                    pedido.cancelacionSolicitada()
            );

            request.setAttribute(
                    "pagoReferencia",
                    pago.referencia()
            );

            request.setAttribute(
                    "pagoLimite",
                    pago.fechaLimite()
            );

            request.setAttribute(
                    "ordenEvento",
                    pedido.evento()
            );

            if (ordenPendiente
                    && !vencido
                    && !pedido.cancelacionSolicitada()) {

                request.setAttribute(
                        "enlaceOrden",
                        request.getContextPath()
                        + "/mis-pedidos?orden=" + pago.id()
                );

                if ("oxxo".equals(metodo)) {

                    request.setAttribute(
                            "pagoBarras",
                            pago.barras()
                    );
                }
            }
        }

        return false;
    }

    private String validarTarjetaDePrueba(
            HttpServletRequest request,
            Instant ahora
    ) {

        String titular = request.getParameter("titular");

        if (titular == null
                || titular.isBlank()
                || titular.strip().length() > 100) {

            return "Ingresa el nombre del titular de prueba.";
        }

        String tarjeta = request.getParameter("tarjeta");

        if (tarjeta == null
                || !tarjeta.matches("[0-9]{16}")) {

            return "Ingresa exactamente 16 dígitos de prueba.";
        }

        String expiracion =
                request.getParameter("expiracion");

        if (expiracion == null
                || !expiracion.matches("[0-9]{4}-(0[1-9]|1[0-2])")) {

            return "Ingresa el mes y año de expiración.";
        }

        YearMonth actual = YearMonth.from(
                ahora.atZone(
                        ZoneId.of("America/Mexico_City")
                )
        );

        if (YearMonth.parse(expiracion).isBefore(actual)) {

            return "La fecha de expiración debe ser del mes actual o posterior.";
        }

        String codigo =
                request.getParameter("codigoSeguridad");

        if (codigo == null
                || !codigo.matches("[0-9]{3,4}")) {

            return "Ingresa un código de seguridad de prueba de 3 o 4 dígitos.";
        }

        return null;
    }

    private Map<String, List<AsientoDAO.AsientoEnMapa>> agruparPorFila(
            List<AsientoDAO.AsientoEnMapa> asientos
    ) {

        return asientos.stream().collect(
                Collectors.groupingBy(
                        AsientoDAO.AsientoEnMapa::fila,
                        LinkedHashMap::new,
                        Collectors.toList()
                )
        );
    }

    private int leerPositivo(
            HttpServletRequest request,
            String nombre
    ) {

        int valor = Integer.parseInt(
                request.getParameter(nombre)
        );

        if (valor < 1) {
            throw new IllegalArgumentException(nombre);
        }

        return valor;
    }
}
