
package dao;

import conexion.Conexion;
import modelo.Usuario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.time.LocalDate;

public class UsuarioDAO {

    public Usuario buscarPorCorreo(String correo) throws SQLException {

        String sql = "select id_usuario, id_rol, nombre, correo, "
                   + "clave_hash, telefono, fecha_nacimiento, estado "
                   + "from usuario "
                   + "where correo = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, correo);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Usuario usuario = new Usuario();

                    usuario.setIdUsuario(rs.getLong("id_usuario"));
                    usuario.setIdRol(rs.getLong("id_rol"));
                    usuario.setNombre(rs.getString("nombre"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setClaveHash(rs.getString("clave_hash"));
                    usuario.setTelefono(rs.getString("telefono"));

                    Date fecha = rs.getDate("fecha_nacimiento");

                    if (fecha != null) {
                        usuario.setFechaNacimiento(
                                fecha.toLocalDate()
                        );
                    }

                    usuario.setEstado(rs.getString("estado"));

                    return usuario;
                }
            }
        }

        return null;
    }
}
