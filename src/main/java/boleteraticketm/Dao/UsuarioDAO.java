
package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import java.sql.SQLException;
import java.time.format.DateTimeFormatter;

public class UsuarioDAO {

    public record Usuario(int id, String nombre, String hash) {}

    public record Perfil(
            int id,
            String nombre,
            String correo,
            String telefono,
            String fechaRegistro
    ) {}

    public boolean esAdministrador(int idUsuario) throws SQLException {
        String sql = """
            SELECT 1 FROM usuario u
            JOIN usuario_rol ur ON ur.id_usuario = u.id_usuario
            JOIN rol r ON r.id_rol = ur.id_rol
            WHERE u.id_usuario = ?
            AND u.estado = 'activo'
            AND r.nombre = 'Administrador'
            """;

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setInt(1, idUsuario);

                try (var filas = consulta.executeQuery()) {
                    return filas.next();
                }
            }
        }
    }

    public boolean registrar(
            String nombre,
            String correo,
            String telefono,
            String hash
    ) throws SQLException {

        String sql = """
            INSERT INTO usuario
            (nombre, correo, telefono, contrasena_hash, estado)
            VALUES (?, ?, ?, ?, 'activo')
            """;

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setString(1, nombre);
                consulta.setString(2, correo);
                consulta.setString(3, telefono);
                consulta.setString(4, hash);

                return consulta.executeUpdate() == 1;
            }
        } catch (SQLException ex) {
            if (ex.getErrorCode() == 1062) {
                return false;
            }
            throw ex;
        }
    }

    public Usuario buscarActivo(String correo) throws SQLException {
        String sql = """
            SELECT id_usuario, nombre, contrasena_hash
            FROM usuario
            WHERE correo = ? AND estado = 'activo'
            """;

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setString(1, correo);

                try (var filas = consulta.executeQuery()) {
                    return filas.next()
                            ? new Usuario(
                                    filas.getInt("id_usuario"),
                                    filas.getString("nombre"),
                                    filas.getString("contrasena_hash")
                            )
                            : null;
                }
            }
        }
    }

    public Perfil obtenerPerfil(int idUsuario) throws SQLException {
        String sql = """
            SELECT id_usuario, nombre, correo, telefono, fecha_registro
            FROM usuario
            WHERE id_usuario = ? AND estado = 'activo'
            """;

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setInt(1, idUsuario);

                try (var filas = consulta.executeQuery()) {
                    if (!filas.next()) {
                        return null;
                    }

                    return new Perfil(
                            filas.getInt("id_usuario"),
                            filas.getString("nombre"),
                            filas.getString("correo"),
                            filas.getString("telefono"),
                            filas.getTimestamp("fecha_registro")
                                    .toLocalDateTime()
                                    .format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"))
                    );
                }
            }
        }
    }

    public boolean actualizarPerfil(
            int idUsuario,
            String nombre,
            String correo,
            String telefono,
            String nuevoHash
    ) throws SQLException {

        String sql;

        if (nuevoHash == null) {
            sql = """
                UPDATE usuario
                SET nombre = ?, correo = ?, telefono = ?
                WHERE id_usuario = ? AND estado = 'activo'
                """;
        } else {
            sql = """
                UPDATE usuario
                SET nombre = ?, correo = ?, telefono = ?,
                    contrasena_hash = ?
                WHERE id_usuario = ? AND estado = 'activo'
                """;
        }

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setString(1, nombre);
                consulta.setString(2, correo);
                consulta.setString(3, telefono);

                if (nuevoHash == null) {
                    consulta.setInt(4, idUsuario);
                } else {
                    consulta.setString(4, nuevoHash);
                    consulta.setInt(5, idUsuario);
                }

                return consulta.executeUpdate() == 1;
            }
        }
    }

    public String obtenerHash(int idUsuario) throws SQLException {
        String sql = """
            SELECT contrasena_hash
            FROM usuario
            WHERE id_usuario = ? AND estado = 'activo'
            """;

        try (var conexion = new Conexion().getConexion()) {
            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {
                consulta.setInt(1, idUsuario);

                try (var filas = consulta.executeQuery()) {
                    return filas.next()
                            ? filas.getString("contrasena_hash")
                            : null;
                }
            }
        }
    }
}
