package boleteraticketm.controller;

import boleteraticketm.Dao.BoletoDAO;
import boleteraticketm.Dao.PedidoDAO;
import boleteraticketm.model.CodigoBarras;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import java.util.UUID;

@WebServlet("/mis-boletos")
public class MisBoletosServlet extends HttpServlet {
    private final BoletoDAO boletos = new BoletoDAO();
    private final PedidoDAO pedidos = new PedidoDAO();

    public record BoletoVista(List<BoletoDAO.Boleto> boletos, String codigo, boolean agrupado) {
        public String getTipo() { return boletos.get(0).tipo(); }
        public String getZona() { return boletos.get(0).zona(); }
        public String getHoraInicio() { return boletos.get(0).horaInicio(); }
        public String getFila() { return boletos.get(0).fila(); }
        public Integer getAsiento() { return boletos.get(0).asiento(); }
        public String getCodigo() { return codigo; }
        public boolean isAgrupado() { return agrupado; }
        public int getPersonas() { return boletos.size(); }

        public String getAsientos() {
            return boletos.stream().filter(boleto -> boleto.asiento() != null)
                    .map(boleto -> boleto.fila() + "-" + boleto.asiento())
                    .collect(Collectors.joining(", "));
        }

        public String getBarras() {
            return codigo.matches("[0-9]{22}") ? CodigoBarras.trazado(codigo) : null;
        }
    }

    List<BoletoVista> presentarBoletos(UUID orden, List<BoletoDAO.Boleto> emitidos) {
        if (emitidos.isEmpty()) {
            return List.of();
        }
        String categoria = emitidos.get(0).categoria();
        boolean admiteGrupos = "Cine".equalsIgnoreCase(categoria) || "Teatro".equalsIgnoreCase(categoria);
        if (emitidos.size() == 1 || !admiteGrupos) {
            return emitidos.stream().map(boleto -> new BoletoVista(List.of(boleto), boleto.codigo(), false)).toList();
        }

        int maximo = emitidos.size() >= 50 ? 10 : emitidos.size();
        var grupos = new ArrayList<BoletoVista>();
        for (int inicio = 0; inicio < emitidos.size(); inicio += maximo) {
            var integrantes = List.copyOf(emitidos.subList(inicio, Math.min(inicio + maximo, emitidos.size())));
            String referencia = orden + ":grupo:" + integrantes.stream().map(BoletoDAO.Boleto::codigo)
                    .collect(Collectors.joining(","));
            var clave = UUID.nameUUIDFromBytes(referencia.getBytes(StandardCharsets.UTF_8));
            grupos.add(new BoletoVista(integrantes, CodigoBarras.referencia(clave), true));
        }
        return grupos;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        mostrar(req, res, false);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        var sesion = req.getSession(false);
        if (sesion == null || !(sesion.getAttribute("tokenSesion") instanceof String token)
                || !token.equals(req.getParameter("token"))) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        mostrar(req, res, true);
    }

    private void mostrar(HttpServletRequest req, HttpServletResponse res, boolean recuperar)
            throws ServletException, IOException {
        res.setHeader("Cache-Control", "no-store");
        int usuario = (Integer) req.getSession(false).getAttribute("usuarioId");
        String orden = req.getParameter("orden");
        try {
            if (orden == null) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
            UUID id = UUID.fromString(orden);
            var pedido = pedidos.buscar(usuario, id);
            if (pedido == null || !pedido.pagada()) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            if (!pedido.accionesDisponibles(Instant.now())) {
                res.sendError(HttpServletResponse.SC_GONE, "La función ya terminó o su horario no está disponible.");
                return;
            }
            req.setAttribute("orden", id);
            req.setAttribute("evento", pedido.evento());
            req.setAttribute("cancelacionSolicitada", pedido.cancelacionSolicitada());
            if (recuperar) {
                boletos.recuperar(usuario, id);
                res.sendRedirect(req.getContextPath() + "/mis-boletos?orden=" + id);
                return;
            }
            req.setAttribute("boletos", presentarBoletos(id, boletos.listar(usuario, id)));
        } catch (IllegalArgumentException ex) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        } catch (BoletoDAO.NoDisponible ex) {
            res.setStatus(HttpServletResponse.SC_CONFLICT);
            req.setAttribute("errorBoletos", ex.getMessage());
        } catch (SQLException ex) {
            log("No se pudieron consultar o emitir los boletos", ex);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            return;
        }
        req.getRequestDispatcher("/WEB-INF/Vista/Mis-Boletos.jsp").forward(req, res);
    }
}
