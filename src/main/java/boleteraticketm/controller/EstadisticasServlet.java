package boleteraticketm.controller;

import boleteraticketm.Dao.EstadisticasDAO;
import boleteraticketm.Dao.EstadisticasDAO.Filtros;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.Map;

@WebServlet("/admin/estadisticas")
public class EstadisticasServlet extends HttpServlet {
    private final EstadisticasDAO dao = new EstadisticasDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String fecha = parametro(request, "fecha");
            String hora = parametro(request, "hora");
            String id = parametro(request, "eventoId");
            String indicador = parametro(request, "indicador");
            Integer eventoId = id.isEmpty() ? null : Integer.valueOf(id);

            var filtros = new Filtros(
                parametro(request, "ciudad"), parametro(request, "sede"), parametro(request, "evento"),
                fecha.isEmpty() ? null : LocalDate.parse(fecha),
                hora.isEmpty() ? null : LocalTime.parse(hora)
            );
            var informe = dao.consultar(filtros, eventoId);

            request.setAttribute("seleccionado", informe.seleccionado());
            request.setAttribute("resumen", informe.resumen());
            request.setAttribute("ventasEventos", informe.eventos().stream()
                .filter(evento -> coincideIndicador(indicador, evento)).toList());
            request.setAttribute("ventasZonas", informe.zonas());
            request.setAttribute("horarios", informe.horarios());
            request.setAttribute("sugerencias", informe.sugerencias());
            request.getRequestDispatcher("/WEB-INF/Vista/Estadisticas.jsp").forward(request, response);
        } catch (DateTimeParseException | NumberFormatException ex) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Revisa la fecha, la hora o el evento.");
        } catch (SQLException ex) {
            log("Error al consultar las estadísticas de ventas", ex);
            response.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE,
                "No fue posible consultar las estadísticas.");
        }
    }

    private boolean coincideIndicador(String indicador, Map<String, Object> evento) {
        return switch (indicador) {
            case "vendidos" -> ((Number) evento.get("vendidos")).longValue() > 0;
            case "sinVender" -> ((Number) evento.get("sinVender")).longValue() > 0;
            case "guardados" -> ((Number) evento.get("guardados")).longValue() > 0;
            default -> true;
        };
    }

    private String parametro(HttpServletRequest request, String nombre) {
        String valor = request.getParameter(nombre);
        return valor == null ? "" : valor.strip();
    }
}
