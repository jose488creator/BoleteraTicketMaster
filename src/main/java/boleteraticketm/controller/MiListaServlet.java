package boleteraticketm.controller;

import boleteraticketm.Dao.EventoDAO;
import boleteraticketm.Dao.ListaEventosDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/mi-lista")
public class MiListaServlet extends HttpServlet {
    private final ListaEventosDAO lista = new ListaEventosDAO();
    private final EventoDAO eventos = new EventoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        int usuario = (Integer) req.getSession(false).getAttribute("usuarioId");
        try {
            req.setAttribute("eventosGuardados", lista.listar(usuario));
            req.getRequestDispatcher("/WEB-INF/Vista/Mi-Lista.jsp").forward(req, res);
        } catch (SQLException ex) {
            log("No se pudo consultar Mi lista", ex);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        var sesion = req.getSession(false);
        if (sesion == null || !(sesion.getAttribute("usuarioId") instanceof Integer usuario)
                || !(sesion.getAttribute("tokenSesion") instanceof String token)
                || !token.equals(req.getParameter("token"))) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        try {
            int funcion = Integer.parseInt(req.getParameter("funcion"));
            var evento = eventos.buscarFuncion(funcion);
            if (evento == null) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            lista.agregar(usuario, (Integer) evento.get("idEvento"));
            res.sendRedirect(req.getContextPath() + "/eventos?funcion=" + funcion);
        } catch (NumberFormatException ex) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST);
        } catch (SQLException ex) {
            log("No se pudo agregar el evento a Mi lista", ex);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
        }
    }
}
