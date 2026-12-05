package boleteraticketm.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter({"/CompraServlet", "/mis-boletos", "/mis-pedidos", "/mi-lista"})
public class AutenticacionFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        var req = (HttpServletRequest) request;
        var res = (HttpServletResponse) response;
        res.setHeader("Cache-Control", "no-store");
        var sesion = req.getSession(false);
        if (sesion == null || sesion.getAttribute("usuarioId") == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        chain.doFilter(request, response);
    }
}
