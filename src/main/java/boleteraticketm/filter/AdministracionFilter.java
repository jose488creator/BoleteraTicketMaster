package boleteraticketm.filter;

import boleteraticketm.Dao.UsuarioDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebFilter("/admin/*")
public class AdministracionFilter implements Filter {
    private final UsuarioDAO usuarios = new UsuarioDAO();

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        var req = (HttpServletRequest) request;
        var res = (HttpServletResponse) response;
        res.setHeader("Cache-Control", "no-store");
        var sesion = req.getSession(false);
        if (sesion == null || !(sesion.getAttribute("usuarioId") instanceof Integer idUsuario)) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        try {
            if (!usuarios.esAdministrador(idUsuario)) {
                sesion.removeAttribute("administrador");
                res.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        } catch (SQLException ex) {
            req.getServletContext().log("No se pudo comprobar el permiso de administración", ex);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            return;
        }
        chain.doFilter(request, response);
    }
}
