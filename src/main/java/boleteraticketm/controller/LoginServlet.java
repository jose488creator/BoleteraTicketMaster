package boleteraticketm.controller;

import boleteraticketm.Dao.UsuarioDAO;
import boleteraticketm.config.Contrasenas;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.UUID;

@WebServlet({"/login", "/logout", "/registro"})
public class LoginServlet extends HttpServlet {
    private static final String VISTA_LOGIN = "/WEB-INF/Vista/Login.jsp";
    private static final String VISTA_REGISTRO = "/WEB-INF/Vista/Registro.jsp";
    private final UsuarioDAO usuarios = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        if ("/logout".equals(req.getServletPath())) {
            res.setHeader("Allow", "POST");
            res.sendError(405);
            return;
        }
        res.setHeader("Cache-Control", "no-store");
        HttpSession sesion = req.getSession();
        if (sesion.getAttribute("usuarioId") != null) {
            redirigir(req, res);
            return;
        }
        String volverFuncion = req.getParameter("volverFuncion");
        if ("/login".equals(req.getServletPath()) && volverFuncion != null) {
            try {
                int funcion = Integer.parseInt(volverFuncion);
                if (funcion > 0) {
                    sesion.setAttribute("funcionListaPendiente", funcion);
                }
            } catch (NumberFormatException ex) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
        }
        if (sesion.getAttribute("tokenSesion") == null) {
            sesion.setAttribute("tokenSesion", UUID.randomUUID().toString());
        }
        req.getRequestDispatcher(vista(req)).forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        res.setHeader("Cache-Control", "no-store");
        var sesion = req.getSession(false);
        if (sesion == null || !(sesion.getAttribute("tokenSesion") instanceof String token)
                || !token.equals(req.getParameter("token"))) {
            res.sendError(403);
            return;
        }
        if ("/logout".equals(req.getServletPath())) {
            sesion.invalidate();
            redirigir(req, res);
            return;
        }
        if (sesion.getAttribute("usuarioId") != null) {
            redirigir(req, res);
            return;
        }
        String correo = req.getParameter("correo");
        String contrasena = req.getParameter("contrasena");
        if ("/registro".equals(req.getServletPath())) {
            registrar(req, res, correo, contrasena);
            return;
        }
        if (correo != null && !correo.isBlank() && correo.length() <= 150
                && contrasena != null && !contrasena.isEmpty() && contrasena.length() <= 256) {
            char[] clave = contrasena.toCharArray();
            try {
                var usuario = usuarios.buscarActivo(correo.strip());
                if (Contrasenas.verificar(clave, usuario == null ? null : usuario.hash())) {
                    boolean administrador = usuarios.esAdministrador(usuario.id());
                    req.changeSessionId();
                    sesion.setAttribute("tokenSesion", UUID.randomUUID().toString());
                    sesion.setAttribute("usuarioId", usuario.id());
                    sesion.setAttribute("usuarioNombre", usuario.nombre());
                    sesion.setAttribute("administrador", administrador);
                    String seleccion = (String) sesion.getAttribute(EventoServlet.SELECCION_PENDIENTE);
                    sesion.removeAttribute(EventoServlet.SELECCION_PENDIENTE);
                    Integer funcionLista = (Integer) sesion.getAttribute("funcionListaPendiente");
                    sesion.removeAttribute("funcionListaPendiente");
                    String destino = funcionLista != null ? "/eventos?funcion=" + funcionLista
                            : administrador ? "/admin/eventos" : "/eventos" + (seleccion == null ? "" : seleccion);
                    res.sendRedirect(req.getContextPath() + destino);
                    return;
                }
            } catch (SQLException ex) {
                log("Error al consultar usuarios", ex);
                mostrarError(req, res, 503, "El inicio de sesión no está disponible por el momento.");
                return;
            } finally {
                Arrays.fill(clave, '\0');
            }
        }
        mostrarError(req, res, 400, "Revisa tu correo y contraseña.");
    }

    private void registrar(HttpServletRequest req, HttpServletResponse res, String correo, String contrasena)
            throws IOException, ServletException {
        String nombre = req.getParameter("nombre");
        String telefono = req.getParameter("telefono");
        nombre = nombre == null ? "" : nombre.strip();
        correo = correo == null ? "" : correo.strip();
        telefono = telefono == null ? "" : telefono.strip();
        req.setAttribute("nombre", nombre);
        req.setAttribute("correo", correo);
        req.setAttribute("telefono", telefono);
        if (nombre.isEmpty() || nombre.length() > 100 || correo.length() > 150
                || !correo.matches("[^\\s@]+@[^\\s@]+")
                || contrasena == null || contrasena.length() < 15 || contrasena.length() > 256) {
            mostrarError(req, res, 400, "Revisa el nombre, el correo y la longitud de la contraseña.");
            return;
        }
        String numero = telefono.replaceAll("[ ().-]", "");
        if (!telefono.isEmpty() && (telefono.length() > 30 || !numero.matches("\\+?[0-9]{7,15}"))) {
            mostrarError(req, res, 400, "Introduce un teléfono válido con entre 7 y 15 dígitos.");
            return;
        }
        char[] clave = contrasena.toCharArray();
        try {
            if (usuarios.registrar(nombre, correo, telefono.isEmpty() ? null : numero, Contrasenas.generar(clave))) {
                res.sendRedirect(req.getContextPath() + "/login?registro=ok");
                return;
            }
            mostrarError(req, res, 409, "Ese correo ya está registrado. Puedes iniciar sesión.");
        } catch (SQLException ex) {
            log("Error al registrar usuario", ex);
            mostrarError(req, res, 503, "El registro no está disponible por el momento.");
        } finally {
            Arrays.fill(clave, '\0');
        }
    }

    private String vista(HttpServletRequest req) {
        return "/registro".equals(req.getServletPath()) ? VISTA_REGISTRO : VISTA_LOGIN;
    }

    private void mostrarError(HttpServletRequest req, HttpServletResponse res, int estado, String error)
            throws ServletException, IOException {
        res.setStatus(estado);
        req.setAttribute("error", error);
        req.getRequestDispatcher(vista(req)).forward(req, res);
    }

    private void redirigir(HttpServletRequest req, HttpServletResponse res) throws IOException {
        var sesion = req.getSession(false);
        String destino = sesion != null && Boolean.TRUE.equals(sesion.getAttribute("administrador"))
                ? "/admin/eventos" : "/eventos";
        res.sendRedirect(req.getContextPath() + destino);
    }
}
