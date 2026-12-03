
package dao;

import conexion.Conexion;
import modelo.Usuario;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    // BUSCAR USUARIO PARA EL LOGIN
    public Usuario buscarPorCorreo(String correo) throws SQLException {

        String sql = "select id_usuario, id_rol, nombre, correo, "
                   + "clave_hash, telefono, fecha_nacimiento, estado "
                   + "from usuario where correo = ?";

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
                        usuario.setFechaNacimiento(fecha.toLocalDate());
                    }

                    usuario.setEstado(rs.getString("estado"));

                    return usuario;
                }
            }
        }

        return null;
    }

    // LISTAR TODOS LOS USUARIOS
    public List<Usuario> listarTodos() throws SQLException {

        List<Usuario> lista = new ArrayList<>();

        String sql = "select id_usuario, id_rol, nombre, correo, "
                   + "telefono, fecha_nacimiento, estado, fecha_registro "
                   + "from usuario order by fecha_registro desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Usuario usuario = new Usuario();

                usuario.setIdUsuario(rs.getLong("id_usuario"));
                usuario.setIdRol(rs.getLong("id_rol"));
                usuario.setNombre(rs.getString("nombre"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setTelefono(rs.getString("telefono"));

                Date fecha = rs.getDate("fecha_nacimiento");

                if (fecha != null) {
                    usuario.setFechaNacimiento(fecha.toLocalDate());
                }

                usuario.setEstado(rs.getString("estado"));

                lista.add(usuario);
            }
        }

        return lista;
    }

    // BUSCAR USUARIOS POR NOMBRE O CORREO
    public List<Usuario> buscar(String texto) throws SQLException {

        List<Usuario> lista = new ArrayList<>();

        String sql = "select id_usuario, id_rol, nombre, correo, "
                   + "telefono, fecha_nacimiento, estado "
                   + "from usuario "
                   + "where nombre like ? or correo like ? "
                   + "order by nombre";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            String filtro = "%" + texto.trim() + "%";

            ps.setString(1, filtro);
            ps.setString(2, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Usuario usuario = new Usuario();

                    usuario.setIdUsuario(rs.getLong("id_usuario"));
                    usuario.setIdRol(rs.getLong("id_rol"));
                    usuario.setNombre(rs.getString("nombre"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setTelefono(rs.getString("telefono"));

                    Date fecha = rs.getDate("fecha_nacimiento");

                    if (fecha != null) {
                        usuario.setFechaNacimiento(fecha.toLocalDate());
                    }

                    usuario.setEstado(rs.getString("estado"));

                    lista.add(usuario);
                }
            }
        }

        return lista;
    }

    // CAMBIAR ESTADO DE UN USUARIO
    public boolean cambiarEstado(long idUsuario, String estado)
            throws SQLException {

        if (!estado.equals("ACTIVO")
                && !estado.equals("BLOQUEADO")
                && !estado.equals("INACTIVO")) {
            throw new IllegalArgumentException("Estado no válido");
        }

        String sql = "update usuario set estado = ? where id_usuario = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idUsuario);

            return ps.executeUpdate() > 0;
        }
    }
}
