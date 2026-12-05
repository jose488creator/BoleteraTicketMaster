package boleteraticketm.config;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public final class Contrasenas {
    private static final int ITERACIONES = 600_000;
    private static final String FORMATO = "pbkdf2_sha256";

    private Contrasenas() {}

    public static boolean verificar(char[] clave, String hash) {
        String[] partes = hash == null ? new String[0] : hash.split("\\$", -1);
        byte[] sal = new byte[16];
        byte[] esperado = new byte[32];
        boolean valido = false;
        if (partes.length == 3 && FORMATO.equals(partes[0])) {
            try {
                byte[] salGuardada = Base64.getDecoder().decode(partes[1]);
                byte[] hashGuardado = Base64.getDecoder().decode(partes[2]);
                if (salGuardada.length == sal.length && hashGuardado.length == esperado.length) {
                    sal = salGuardada;
                    esperado = hashGuardado;
                    valido = true;
                }
            } catch (IllegalArgumentException ex) {
                // Un valor malformado se trata como credenciales inválidas.
            }
        }
        return MessageDigest.isEqual(derivar(clave, sal), esperado) && valido;
    }

    public static String generar(char[] clave) {
        byte[] sal = new byte[16];
        new SecureRandom().nextBytes(sal);
        var base64 = Base64.getEncoder();
        return FORMATO + "$" + base64.encodeToString(sal) + "$" + base64.encodeToString(derivar(clave, sal));
    }

    private static byte[] derivar(char[] clave, byte[] sal) {
        var especificacion = new PBEKeySpec(clave, sal, ITERACIONES, 256);
        try {
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(especificacion).getEncoded();
        } catch (GeneralSecurityException ex) {
            throw new IllegalStateException("PBKDF2 no está disponible", ex);
        } finally {
            especificacion.clearPassword();
        }
    }

    public static void main(String[] args) {
        var consola = System.console();
        if (consola == null) {
            throw new IllegalStateException("Ejecuta esta clase desde una terminal interactiva.");
        }
        char[] clave = consola.readPassword("Nueva contraseña (mínimo 15 caracteres): ");
        if (clave == null) {
            return;
        }
        try {
            if (clave.length < 15 || clave.length > 256) {
                throw new IllegalArgumentException("La contraseña debe tener entre 15 y 256 caracteres.");
            }
            consola.printf("%s%n", generar(clave));
        } finally {
            Arrays.fill(clave, '\0');
        }
    }
}
