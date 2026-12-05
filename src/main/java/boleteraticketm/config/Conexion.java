package boleteraticketm.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    // Permite apuntar a otra instancia sin recompilar la aplicación.
    private static final String URL = System.getenv().getOrDefault("BOLETERA_DB_URL", "jdbc:mariadb://127.0.0.1:3306/bd_boletera");
    private static final String USER = System.getenv().getOrDefault("BOLETERA_DB_USER", "root");
    private static final String PASSWORD = System.getenv().getOrDefault("BOLETERA_DB_PASSWORD", "");

    private static Conexion instancia;
    private Connection conexion;

    public Conexion() {
        conectar();
    }

    public static Conexion getInstancia() {
        if (instancia == null) {
            instancia = new Conexion();
        }
        return instancia;
    }

    private void conectar() {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
            conexion = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println(" Conexión establecida correctamente.");
        } catch (ClassNotFoundException e) {
            System.out.println("No se encontró el Driver.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Error al conectar con la base de datos.");
            e.printStackTrace();
        }
    }

    public Connection getConexion() {
        try {
            if (conexion == null || conexion.isClosed()) {
                conectar();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return conexion;
    }
}
