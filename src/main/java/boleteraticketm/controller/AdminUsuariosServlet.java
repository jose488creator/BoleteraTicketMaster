
package boleteraticketm.controller;

import boleteraticketm.Dao.AdminUsuariosDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.UUID;

@WebServlet("/admin/usuarios")
public class AdminUsuariosServlet extends HttpServlet {

    private final AdminUsuariosDAO dao = new AdminUsuariosDAO();

    private static final String VISTA =
            "/WEB-INF/Vista/Admin-Usuarios.jsp";

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse res
    ) throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        if (sesion == null ||
                !Boolean.TRUE.equals(sesion.getAttribute("administrador"))) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        res.setHeader("Cache-Control", "no-store");

        try {

            req.setAttribute("usuarios", dao.listarUsuarios());

            String idUsuarioTexto = req.getParameter("usuario");

            if (idUsuarioTexto != null) {

                int idUsuario = Integer.parseInt(idUsuarioTexto);

                if (idUsuario <= 0) {
                    res.sendError(400);
                    return;
                }

                var usuario = dao.obtenerUsuario(idUsuario);

                if (usuario == null) {
                    res.sendError(404);
                    return;
                }

                req.setAttribute("usuarioSeleccionado", usuario);
                req.setAttribute("compras", dao.listarCompras(idUsuario));

                String idCompraTexto = req.getParameter("compra");

                if (idCompraTexto != null) {

                    int idCompra = Integer.parseInt(idCompraTexto);

                    if (idCompra <= 0) {
                        res.sendError(400);
                        return;
                    }

                    req.setAttribute(
                            "detalles",
                            dao.listarDetallesCompra(idCompra, idUsuario)
                    );

                    req.setAttribute("compraSeleccionada", idCompra);
                }
            }

            req.getRequestDispatcher(VISTA).forward(req, res);

        } catch (NumberFormatException ex) {

            res.sendError(400);

        } catch (SQLException ex) {

            log("Error al consultar la administración de usuarios", ex);
            res.sendError(503, "No fue posible consultar los usuarios.");
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse res
    ) throws IOException {

        req.setCharacterEncoding("UTF-8");

        HttpSession sesion = req.getSession(false);

        if (sesion == null ||
                !Boolean.TRUE.equals(sesion.getAttribute("administrador"))) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String tokenSesion = (String) sesion.getAttribute("tokenSesion");
        String tokenFormulario = req.getParameter("token");

        if (tokenSesion == null ||
                !tokenSesion.equals(tokenFormulario)) {

            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {

            int idUsuario = Integer.parseInt(req.getParameter("idUsuario"));
            int idAdministrador = (Integer) sesion.getAttribute("usuarioId");

            if (idUsuario <= 0) {
                res.sendError(400);
                return;
            }

            boolean desactivado =
                    dao.desactivarUsuario(idUsuario, idAdministrador);

            String mensaje = desactivado
                    ? "desactivado"
                    : "no-desactivado";

            res.sendRedirect(
                    req.getContextPath()
                    + "/admin/usuarios?resultado=" + mensaje
            );

        } catch (NumberFormatException ex) {

            res.sendError(400);

        } catch (SQLException ex) {

            log("Error al desactivar usuario", ex);
            res.sendError(503, "No fue posible desactivar la cuenta.");
        }
    }
}
