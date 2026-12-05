
package boleteraticketm.Dao;

import boleteraticketm.config.Conexion;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminUsuariosDAO {

    public List<Map<String, Object>> listarUsuarios() throws SQLException {

        List<Map<String, Object>> lista = new ArrayList<>();

        String sql = """
            SELECT
                u.id_usuario,
                u.nombre,
                u.correo,
                u.telefono,
                u.estado,
                u.fecha_registro,
                GROUP_CONCAT(DISTINCT r.nombre SEPARATOR ', ') AS roles,
                COUNT(DISTINCT c.id_compra) AS total_compras
            FROM usuario u
            LEFT JOIN usuario_rol ur
                ON ur.id_usuario = u.id_usuario
            LEFT JOIN rol r
                ON r.id_rol = ur.id_rol
            LEFT JOIN compra c
                ON c.id_usuario = u.id_usuario
            GROUP BY
                u.id_usuario,
                u.nombre,
                u.correo,
                u.telefono,
                u.estado,
                u.fecha_registro
            ORDER BY u.id_usuario DESC
            """;

        try (var conexion = new Conexion().getConexion()) {

            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql);
                 var resultado = consulta.executeQuery()) {

                while (resultado.next()) {

                    Map<String, Object> usuario = new HashMap<>();

                    usuario.put("id", resultado.getInt("id_usuario"));
                    usuario.put("nombre", resultado.getString("nombre"));
                    usuario.put("correo", resultado.getString("correo"));
                    usuario.put("telefono", resultado.getString("telefono"));
                    usuario.put("estado", resultado.getString("estado"));
                    usuario.put("fechaRegistro", resultado.getTimestamp("fecha_registro"));
                    usuario.put("roles", resultado.getString("roles"));
                    usuario.put("totalCompras", resultado.getInt("total_compras"));

                    lista.add(usuario);
                }
            }
        }

        return lista;
    }

    public Map<String, Object> obtenerUsuario(int idUsuario) throws SQLException {

        String sql = """
            SELECT
                id_usuario,
                nombre,
                correo,
                telefono,
                estado,
                fecha_registro
            FROM usuario
            WHERE id_usuario = ?
            """;

        try (var conexion = new Conexion().getConexion()) {

            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {

                consulta.setInt(1, idUsuario);

                try (var resultado = consulta.executeQuery()) {

                    if (!resultado.next()) {
                        return null;
                    }

                    Map<String, Object> usuario = new HashMap<>();

                    usuario.put("id", resultado.getInt("id_usuario"));
                    usuario.put("nombre", resultado.getString("nombre"));
                    usuario.put("correo", resultado.getString("correo"));
                    usuario.put("telefono", resultado.getString("telefono"));
                    usuario.put("estado", resultado.getString("estado"));
                    usuario.put("fechaRegistro", resultado.getTimestamp("fecha_registro"));

                    return usuario;
                }
            }
        }
    }

    public List<Map<String, Object>> listarCompras(int idUsuario) throws SQLException {

        List<Map<String, Object>> lista = new ArrayList<>();

        String sql = """
            SELECT
                c.id_compra,
                c.fecha_compra,
                c.subtotal,
                c.descuento,
                c.cargos,
                c.total,
                c.moneda,
                c.estado,
                COUNT(dc.id_detalle) AS cantidad_boletos
            FROM compra c
            LEFT JOIN detalle_compra dc
                ON dc.id_compra = c.id_compra
            WHERE c.id_usuario = ?
            GROUP BY
                c.id_compra,
                c.fecha_compra,
                c.subtotal,
                c.descuento,
                c.cargos,
                c.total,
                c.moneda,
                c.estado
            ORDER BY c.fecha_compra DESC
            """;

        try (var conexion = new Conexion().getConexion()) {

            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {

                consulta.setInt(1, idUsuario);

                try (var resultado = consulta.executeQuery()) {

                    while (resultado.next()) {

                        Map<String, Object> compra = new HashMap<>();

                        compra.put("id", resultado.getInt("id_compra"));
                        compra.put("fecha", resultado.getTimestamp("fecha_compra"));
                        compra.put("subtotal", resultado.getBigDecimal("subtotal"));
                        compra.put("descuento", resultado.getBigDecimal("descuento"));
                        compra.put("cargos", resultado.getBigDecimal("cargos"));
                        compra.put("total", resultado.getBigDecimal("total"));
                        compra.put("moneda", resultado.getString("moneda"));
                        compra.put("estado", resultado.getString("estado"));
                        compra.put("cantidadBoletos", resultado.getInt("cantidad_boletos"));

                        lista.add(compra);
                    }
                }
            }
        }

        return lista;
    }

    public List<Map<String, Object>> listarDetallesCompra(
            int idCompra,
            int idUsuario
    ) throws SQLException {

        List<Map<String, Object>> lista = new ArrayList<>();

        String sql = """
            SELECT
                b.id_boleto,
                b.codigo,
                b.precio,
                b.estado AS estado_boleto,
                e.nombre AS evento,
                fe.fecha,
                fe.hora_inicio,
                s.nombre AS sede,
                z.nombre AS zona,
                tb.nombre AS tipo_boleto,
                a.fila,
                a.numero
            FROM compra c
            INNER JOIN detalle_compra dc
                ON dc.id_compra = c.id_compra
            INNER JOIN boleto b
                ON b.id_boleto = dc.id_boleto
            LEFT JOIN fecha_evento fe
                ON fe.id_fecha = b.id_fecha
            LEFT JOIN evento e
                ON e.id_evento = fe.id_evento
            LEFT JOIN sede s
                ON s.id_sede = fe.id_sede
            LEFT JOIN zona z
                ON z.id_zona = b.id_zona
            LEFT JOIN tipo_boleto tb
                ON tb.id_tipo_boleto = b.id_tipo_boleto
            LEFT JOIN asiento a
                ON a.id_asiento = b.id_asiento
            WHERE c.id_compra = ?
              AND c.id_usuario = ?
            ORDER BY b.id_boleto
            """;

        try (var conexion = new Conexion().getConexion()) {

            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {

                consulta.setInt(1, idCompra);
                consulta.setInt(2, idUsuario);

                try (var resultado = consulta.executeQuery()) {

                    while (resultado.next()) {

                        Map<String, Object> boleto = new HashMap<>();

                        boleto.put("id", resultado.getInt("id_boleto"));
                        boleto.put("codigo", resultado.getString("codigo"));
                        boleto.put("precio", resultado.getBigDecimal("precio"));
                        boleto.put("estado", resultado.getString("estado_boleto"));
                        boleto.put("evento", resultado.getString("evento"));
                        boleto.put("fecha", resultado.getDate("fecha"));
                        boleto.put("hora", resultado.getTime("hora_inicio"));
                        boleto.put("sede", resultado.getString("sede"));
                        boleto.put("zona", resultado.getString("zona"));
                        boleto.put("tipo", resultado.getString("tipo_boleto"));
                        boleto.put("fila", resultado.getString("fila"));
                        boleto.put("numero", resultado.getObject("numero"));

                        lista.add(boleto);
                    }
                }
            }
        }

        return lista;
    }

    public boolean desactivarUsuario(int idUsuario, int idAdministrador)
            throws SQLException {

        String sql = """
            UPDATE usuario
            SET estado = 'inactivo'
            WHERE id_usuario = ?
              AND estado = 'activo'
              AND id_usuario <> ?
              AND NOT EXISTS (
                  SELECT 1
                  FROM usuario_rol ur
                  INNER JOIN rol r ON r.id_rol = ur.id_rol
                  WHERE ur.id_usuario = usuario.id_usuario
                    AND r.nombre = 'Administrador'
              )
            """;

        try (var conexion = new Conexion().getConexion()) {

            if (conexion == null) {
                throw new SQLException("Base de datos no disponible");
            }

            try (var consulta = conexion.prepareStatement(sql)) {

                consulta.setInt(1, idUsuario);
                consulta.setInt(2, idAdministrador);

                return consulta.executeUpdate() == 1;
            }
        }
    }
}
