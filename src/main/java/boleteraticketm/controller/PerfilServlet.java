

package boleteraticketm.controller;

import boleteraticketm.Dao.UsuarioDAO;
import boleteraticketm.config.Contrasenas;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Arrays;

@WebServlet("/perfil")
public class PerfilServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuarioId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int idUsuario = (Integer) sesion.getAttribute("usuarioId");

            UsuarioDAO.Perfil perfil = usuarioDAO.obtenerPerfil(idUsuario);

            if (perfil == null) {
                sesion.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            cargarDatosPerfil(request, perfil);

            if ("ok".equals(request.getParameter("actualizado"))) {
                request.setAttribute(
                        "mensaje",
                        "Tus datos se actualizaron correctamente."
                );
            }

            request.getRequestDispatcher("/WEB-INF/Vista/Perfil.jsp")
                    .forward(request, response);

        } catch (SQLException | ClassCastException ex) {
            throw new ServletException("Error al consultar el perfil.", ex);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuarioId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String tokenSesion = (String) sesion.getAttribute("tokenSesion");
        String tokenFormulario = request.getParameter("token");

        if (tokenSesion == null || !tokenSesion.equals(tokenFormulario)) {
            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Solicitud no válida."
            );
            return;
        }

        int idUsuario = (Integer) sesion.getAttribute("usuarioId");

        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");

        String contrasenaActual = request.getParameter("contrasenaActual");
        String contrasenaNueva = request.getParameter("contrasenaNueva");

        char[] actual = contrasenaActual == null
                ? new char[0] : contrasenaActual.toCharArray();

        char[] nueva = contrasenaNueva == null
                ? new char[0] : contrasenaNueva.toCharArray();

        try {
            nombre = nombre == null ? "" : nombre.trim();
            correo = correo == null ? "" : correo.trim().toLowerCase();
            telefono = telefono == null ? "" : telefono.trim();

            request.setAttribute("nombre", nombre);
            request.setAttribute("correo", correo);
            request.setAttribute("telefono", telefono);
            request.setAttribute("formularioEnviado", true);

            if (nombre.isBlank() || nombre.length() > 100) {
                mostrarError(
                        request, response,
                        "El nombre es obligatorio y no debe superar 100 caracteres."
                );
                return;
            }

            if (!correo.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")
                    || correo.length() > 150) {
                mostrarError(
                        request, response,
                        "Ingresa un correo electrónico válido."
                );
                return;
            }

            if (telefono.length() > 15
                    || (!telefono.isEmpty()
                    && !telefono.matches("[0-9+() -]+"))) {
                mostrarError(
                        request, response,
                        "El teléfono no es válido."
                );
                return;
            }

            String nuevoHash = null;

            if (actual.length > 0 || nueva.length > 0) {

                if (actual.length == 0 || nueva.length == 0) {
                    mostrarError(
                            request, response,
                            "Para cambiar la contraseña debes completar ambos campos."
                    );
                    return;
                }

                if (nueva.length < 15 || nueva.length > 256) {
                    mostrarError(
                            request, response,
                            "La nueva contraseña debe tener entre 15 y 256 caracteres."
                    );
                    return;
                }

                String hashActual = usuarioDAO.obtenerHash(idUsuario);

                if (hashActual == null
                        || !Contrasenas.verificar(actual, hashActual)) {
                    mostrarError(
                            request, response,
                            "La contraseña actual es incorrecta."
                    );
                    return;
                }

                nuevoHash = Contrasenas.generar(nueva);
            }

            boolean actualizado = usuarioDAO.actualizarPerfil(
                    idUsuario,
                    nombre,
                    correo,
                    telefono.isEmpty() ? null : telefono,
                    nuevoHash
            );

            if (!actualizado) {
                mostrarError(
                        request, response,
                        "No se pudieron actualizar tus datos."
                );
                return;
            }

            sesion.setAttribute("usuarioNombre", nombre);

            response.sendRedirect(
                    request.getContextPath() + "/perfil?actualizado=ok"
            );

        } catch (SQLException ex) {

            if (ex.getErrorCode() == 1062) {
                mostrarError(
                        request, response,
                        "Ese correo electrónico ya está registrado."
                );
            } else {
                throw new ServletException(
                        "Error al actualizar el perfil.", ex
                );
            }

        } finally {
            Arrays.fill(actual, '\0');
            Arrays.fill(nueva, '\0');
        }
    }

    private void cargarDatosPerfil(
            HttpServletRequest request,
            UsuarioDAO.Perfil perfil
    ) {
        request.setAttribute("perfil", perfil);

        request.setAttribute("perfilNombre", perfil.nombre());
        request.setAttribute("perfilCorreo", perfil.correo());
        request.setAttribute("perfilTelefono", perfil.telefono());
        request.setAttribute("perfilFechaRegistro", perfil.fechaRegistro());
    }

    private void mostrarError(
            HttpServletRequest request,
            HttpServletResponse response,
            String mensaje
    ) throws ServletException, IOException {

        try {
            HttpSession sesion = request.getSession(false);

            int idUsuario = (Integer) sesion.getAttribute("usuarioId");

            UsuarioDAO.Perfil perfil = usuarioDAO.obtenerPerfil(idUsuario);

            if (perfil == null) {
                sesion.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            cargarDatosPerfil(request, perfil);

            request.setAttribute("error", mensaje);

            request.getRequestDispatcher("/WEB-INF/Vista/Perfil.jsp")
                    .forward(request, response);

        } catch (SQLException ex) {
            throw new ServletException(
                    "No se pudo recuperar el perfil.", ex
            );
        }
    }
}
