
package boleteraticketm.controller;

import boleteraticketm.Dao.PedidoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.time.Instant;
import java.util.Date;
import java.util.Map;
import java.util.UUID;

@WebServlet("/mis-pedidos")
public class MisPedidosServlet extends HttpServlet {

    private final PedidoDAO pedidos = new PedidoDAO();

    private Integer obtenerUsuario(HttpServletRequest req) {
        var sesion = req.getSession(false);

        if (sesion == null) {
            return null;
        }

        Object id = sesion.getAttribute("usuarioId");

        if (!(id instanceof Integer)) {
            return null;
        }

        return (Integer) id;
    }

    private boolean validarSesion(HttpServletRequest req,
                                  HttpServletResponse res) throws IOException {

        if (obtenerUsuario(req) == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws IOException, ServletException {

        res.setHeader("Cache-Control", "no-store");

        if (!validarSesion(req, res)) {
            return;
        }

        int usuario = obtenerUsuario(req);

        try {
            String formato = req.getParameter("ordenFormato");

            if (formato != null) {
                mostrarOrden(req, res, usuario, formato);
                return;
            }

            Instant ahora = Instant.now();

            req.setAttribute("horaServidorMs", ahora.toEpochMilli());

            req.setAttribute(
                "pedidos",
                pedidos.listar(usuario)
                       .stream()
                       .map(pedido -> vista(pedido, ahora))
                       .toList()
            );

            req.getRequestDispatcher(
                "/WEB-INF/Vista/Mis-Pedidos.jsp"
            ).forward(req, res);

        } catch (IllegalArgumentException ex) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);

        } catch (SQLException ex) {
            log("No se pudieron consultar los pedidos", ex);
            res.sendError(
                HttpServletResponse.SC_SERVICE_UNAVAILABLE
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws IOException {

        if (!validarSesion(req, res)) {
            return;
        }

        var sesion = req.getSession(false);

        Object tokenSesion = sesion.getAttribute("tokenSesion");
        String tokenFormulario = req.getParameter("token");

        if (!(tokenSesion instanceof String)
                || !tokenSesion.equals(tokenFormulario)) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (!"si".equals(req.getParameter("confirmarCancelacion"))) {
            res.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Confirma la solicitud de cancelación."
            );
            return;
        }

        try {
            int usuario = obtenerUsuario(req);

            boolean solicitada = pedidos.solicitarCancelacion(
                usuario,
                idOrden(req),
                Instant.now()
            );

            res.sendRedirect(
                req.getContextPath()
                + "/mis-pedidos?resultado="
                + (solicitada ? "solicitada" : "sin-cambio")
            );

        } catch (IllegalArgumentException ex) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);

        } catch (SQLException ex) {
            log("No se pudo solicitar la cancelación", ex);
            res.sendError(
                HttpServletResponse.SC_SERVICE_UNAVAILABLE
            );
        }
    }

    private Map<String, Object> vista(
            PedidoDAO.Pedido pedido,
            Instant ahora) {

        var pago = pedido.pago();

        boolean tarjeta = "tarjeta".equals(pago.metodo());

        boolean vigente = tarjeta || ahora.isBefore(pago.vence());

        boolean disponible =
                vigente && !pedido.cancelacionSolicitada();

        String estado;

        if (pedido.cancelacionSolicitada()) {
            estado = "Cancelación solicitada";

        } else if (pedido.pagada()) {
            estado = "Pago simulado aprobado";

        } else {
            estado = vigente
                    ? "Pendiente de pago"
                    : "Orden vencida";
        }

        return Map.ofEntries(
            Map.entry("id", pago.id()),
            Map.entry("evento", pedido.evento()),
            Map.entry("metodo", pago.metodo()),
            Map.entry("total", pago.total()),
            Map.entry("creado", Date.from(pedido.creado())),
            Map.entry("estado", estado),
            Map.entry("referencia", pago.referencia()),
            Map.entry("limite", pago.fechaLimite()),
            Map.entry("cancelable", disponible),
            Map.entry(
                "ordenDisponible",
                disponible && !tarjeta && !pedido.pagada()
            ),
            Map.entry("pagada", pedido.pagada()),
            Map.entry("detalle", pedido.detalle()),
            Map.entry(
                "accionesDisponibles",
                pedido.accionesDisponibles(ahora)
            ),
            Map.entry(
                "finFuncionMs",
                pedido.finFuncion() == null
                    ? 0L
                    : pedido.finFuncion().toEpochMilli()
            )
        );
    }

    private void mostrarOrden(
            HttpServletRequest req,
            HttpServletResponse res,
            int usuario,
            String formato)
            throws SQLException, ServletException, IOException {

        if (!"imprimir".equals(formato)
                && !"descargar".equals(formato)) {

            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        var pedido = pedidos.buscar(usuario, idOrden(req));

        if (pedido == null || "tarjeta".equals(pedido.pago().metodo())) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        var pago = pedido.pago();

        if (pedido.cancelacionSolicitada()
                || !Instant.now().isBefore(pago.vence())) {

            res.sendError(HttpServletResponse.SC_GONE);
            return;
        }

        req.setAttribute("ordenEvento", pedido.evento());
        req.setAttribute("metodoPago", pago.metodo());
        req.setAttribute("pagoTotal", pago.total());
        req.setAttribute("pagoReferencia", pago.referencia());
        req.setAttribute("pagoLimite", pago.fechaLimite());

        if ("oxxo".equals(pago.metodo())) {
            req.setAttribute("pagoBarras", pago.barras());
        }

        if ("descargar".equals(formato)) {

            res.setHeader(
                "Content-Disposition",
                "attachment; filename=\"orden-de-pago-"
                + pago.referencia()
                + ".html\""
            );

        } else {
            req.setAttribute("imprimirOrden", true);
        }

        req.getRequestDispatcher(
            "/WEB-INF/Vista/Orden-Pago.jsp"
        ).forward(req, res);
    }

    private UUID idOrden(HttpServletRequest req) {

        String orden = req.getParameter("orden");

        if (orden == null || orden.isBlank()) {
            throw new IllegalArgumentException(
                "Falta identificar el pedido."
            );
        }

        return UUID.fromString(orden);
    }
}
