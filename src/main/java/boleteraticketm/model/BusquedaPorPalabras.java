package boleteraticketm.model;

import java.text.Normalizer;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

public final class BusquedaPorPalabras {
    private static final Pattern SEPARADORES = Pattern.compile("[^\\p{L}\\p{N}]+");
    private static final Pattern ACENTOS = Pattern.compile("\\p{M}+");

    private BusquedaPorPalabras() {}

    public static List<String> prefijos(String consulta) {
        return palabras(consulta).stream()
            .map(palabra -> palabra.substring(0, palabra.offsetByCodePoints(0,
                Math.min(3, palabra.codePointCount(0, palabra.length())))))
            .distinct().toList();
    }

    public static boolean coincide(String texto, List<String> prefijos) {
        return prefijos.isEmpty() || palabras(texto).stream()
            .anyMatch(palabra -> prefijos.stream().anyMatch(palabra::startsWith));
    }

    private static List<String> palabras(String texto) {
        String normalizado = Normalizer.normalize(texto.toLowerCase(Locale.ROOT), Normalizer.Form.NFD);
        return Arrays.stream(SEPARADORES.split(ACENTOS.matcher(normalizado).replaceAll("")))
            .filter(palabra -> !palabra.isEmpty()).toList();
    }
}
