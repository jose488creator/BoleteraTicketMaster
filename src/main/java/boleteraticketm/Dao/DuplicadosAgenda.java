package boleteraticketm.Dao;

import java.text.Normalizer;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.Locale;
import java.util.regex.Pattern;

final class DuplicadosAgenda {
    private static final Pattern ACENTOS = Pattern.compile("\\p{M}+");
    private static final Pattern SEPARADORES = Pattern.compile("[^\\p{L}\\p{N}]+");
    private static final Pattern TIPO_SEDE = Pattern.compile(
        "^(?:estadio|arena|teatro|auditorio|foro|recinto|palacio) "
    );

    private DuplicadosAgenda() {}

    static String normalizar(String texto) {
        String normalizado = Normalizer.normalize(texto.toLowerCase(Locale.ROOT), Normalizer.Form.NFD);
        return SEPARADORES.matcher(ACENTOS.matcher(normalizado).replaceAll("")).replaceAll(" ").strip();
    }

    static String ciudad(String texto) {
        String ciudad = normalizar(texto);
        return switch (ciudad) {
            case "cdmx", "cd mx", "cd mexico", "cd de mexico", "ciudad mexico", "ciudad de mexico",
                 "ciudad de mexico cdmx", "ciudad de mxico", "mexico df", "mexico d f", "df", "d f",
                 "distrito federal" -> "ciudad de mexico";
            default -> ciudad;
        };
    }

    static boolean mismoLugar(String primero, String segundo) {
        String nombreA = primero.replaceFirst("^sede ", "");
        String nombreB = segundo.replaceFirst("^sede ", "");
        if (nombreA.equals(nombreB)) return true;

        String cortoA = TIPO_SEDE.matcher(nombreA).replaceFirst("");
        String cortoB = TIPO_SEDE.matcher(nombreB).replaceFirst("");
        return (nombreA.equals(cortoA) || nombreB.equals(cortoB)) && cortoA.equals(cortoB);
    }

    static boolean mismoMinuto(LocalTime primera, LocalTime segunda) {
        return primera.truncatedTo(ChronoUnit.MINUTES).equals(segunda.truncatedTo(ChronoUnit.MINUTES));
    }
}
