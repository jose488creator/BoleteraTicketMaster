package boleteraticketm.model;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.Locale;
import java.util.UUID;


public record PagoSimulado(String seleccion, String metodo, BigDecimal total, UUID id, Instant vence) {
    private static final DateTimeFormatter FECHA_MEXICO =
            DateTimeFormatter.ofPattern(
    "dd/MM/yyyy HH:mm",
    new Locale("es", "MX")
);

    public static PagoSimulado crear(String seleccion, String metodo, BigDecimal total, Instant ahora) {
        return new PagoSimulado(seleccion, metodo, total, UUID.randomUUID(), ahora.plus(24, ChronoUnit.HOURS));
    }

    public String referencia() {
        return CodigoBarras.referencia(id);
    }

   public String fechaLimite() {
    return FECHA_MEXICO.format(
        vence.atZone(ZoneId.of("America/Mexico_City"))
    );
}
    public String barras() {
        return CodigoBarras.trazado(referencia());
    }
}
