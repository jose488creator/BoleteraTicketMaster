package boleteraticketm.model;

import java.util.Locale;
import java.util.UUID;

public final class CodigoBarras {
    private static final int[] DIGITOS_CODE39 = {0x034, 0x121, 0x061, 0x160, 0x031,
            0x130, 0x070, 0x025, 0x124, 0x064};

    private CodigoBarras() {}

    public static String referencia(UUID id) {
        return String.format(Locale.ROOT, "000%019d", id.getMostSignificantBits() & Long.MAX_VALUE);
    }

    public static String trazado(String referencia) {
        var trazado = new StringBuilder();
        int x = 12;
        for (char ch : ("*" + referencia + "*").toCharArray()) {
            int patron = ch == '*' ? 0x094 : DIGITOS_CODE39[ch - '0'];
            for (int banda = 0; banda < 9; banda++) {
                int ancho = (patron & (1 << (8 - banda))) == 0 ? 1 : 3;
                if (banda % 2 == 0) {
                    trazado.append("M").append(x).append(" 0h").append(ancho).append("v48h-")
                            .append(ancho).append("z");
                }
                x += ancho;
            }
            x++;
        }
        return trazado.toString();
    }
}
