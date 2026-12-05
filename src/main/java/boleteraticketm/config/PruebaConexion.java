package boleteraticketm.config;

import java.sql.SQLException;

public class PruebaConexion {
    public static void main(String[] args) throws SQLException {
        try (var connection = new Conexion().getConexion()) {
            if (connection == null || !connection.isValid(5)) {
                throw new SQLException("No se pudo conectar con la base de datos de la boletera.");
            }

            try (var statement = connection.prepareStatement("SELECT COUNT(*) FROM evento");
                 var result = statement.executeQuery()) {
                result.next();
                System.out.printf("Conexión correcta a %s. Eventos registrados: %d%n",
                        connection.getCatalog(), result.getLong(1));
            }
        }
    }
}
