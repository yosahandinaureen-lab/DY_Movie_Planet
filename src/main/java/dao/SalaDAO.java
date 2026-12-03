
package dao;

import conexion.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class SalaDAO {

    private static final long ID_CINE = 1;

    // LISTAR TODAS LAS SALAS PARA ADMINISTRACION
    public List<String[]> listarTodas() throws SQLException {

        List<String[]> salas = new ArrayList<>();

        String sql =
                "select id_sala, nombre, capacidad, tipo_sala, estado "
                + "from sala "
                + "where id_cine = ? "
                + "order by id_sala";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, ID_CINE);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] sala = new String[5];

                    sala[0] = String.valueOf(rs.getLong("id_sala"));
                    sala[1] = rs.getString("nombre");
                    sala[2] = String.valueOf(rs.getInt("capacidad"));
                    sala[3] = rs.getString("tipo_sala");
                    sala[4] = rs.getString("estado");

                    salas.add(sala);
                }
            }
        }

        return salas;
    }

    // LISTAR SALAS ACTIVAS PARA LAS FUNCIONES
    public List<String[]> listarSalasActivas() throws SQLException {

        List<String[]> salas = new ArrayList<>();

        String sql =
                "select id_sala, nombre, capacidad, tipo_sala "
                + "from sala "
                + "where id_cine = ? "
                + "and estado = 'ACTIVA' "
                + "order by nombre";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, ID_CINE);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] sala = new String[4];

                    sala[0] = String.valueOf(rs.getLong("id_sala"));
                    sala[1] = rs.getString("nombre");
                    sala[2] = String.valueOf(rs.getInt("capacidad"));
                    sala[3] = rs.getString("tipo_sala");

                    salas.add(sala);
                }
            }
        }

        return salas;
    }

    // BUSCAR SALA POR ID
    public String[] buscarPorId(long idSala) throws SQLException {

        String sql =
                "select id_sala, nombre, capacidad, tipo_sala, estado "
                + "from sala "
                + "where id_sala = ? "
                + "and id_cine = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSala);
            ps.setLong(2, ID_CINE);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String[] sala = new String[5];

                    sala[0] = String.valueOf(rs.getLong("id_sala"));
                    sala[1] = rs.getString("nombre");
                    sala[2] = String.valueOf(rs.getInt("capacidad"));
                    sala[3] = rs.getString("tipo_sala");
                    sala[4] = rs.getString("estado");

                    return sala;
                }
            }
        }

        return null;
    }

    // REGISTRAR SALA
    public boolean insertar(String nombre, int capacidad,
            String tipoSala) throws SQLException {

        String sql =
                "insert into sala "
                + "(id_cine, nombre, capacidad, tipo_sala, estado) "
                + "values (?, ?, ?, ?, 'ACTIVA')";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, ID_CINE);
            ps.setString(2, nombre);
            ps.setInt(3, capacidad);
            ps.setString(4, tipoSala);

            return ps.executeUpdate() > 0;
        }
    }

    // ACTUALIZAR SALA
    public boolean actualizar(long idSala, String nombre,
            int capacidad, String tipoSala) throws SQLException {

        String sql =
                "update sala set "
                + "nombre = ?, "
                + "capacidad = ?, "
                + "tipo_sala = ? "
                + "where id_sala = ? "
                + "and id_cine = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setInt(2, capacidad);
            ps.setString(3, tipoSala);
            ps.setLong(4, idSala);
            ps.setLong(5, ID_CINE);

            return ps.executeUpdate() > 0;
        }
    }

    // CAMBIAR ESTADO DE LA SALA
    public boolean cambiarEstado(long idSala, String estado)
            throws SQLException {

        String sql =
                "update sala set estado = ? "
                + "where id_sala = ? "
                + "and id_cine = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, idSala);
            ps.setLong(3, ID_CINE);

            return ps.executeUpdate() > 0;
        }
    }

    // VERIFICAR SI TIENE FUNCIONES FUTURAS PROGRAMADAS
    public boolean tieneFuncionesFuturas(long idSala)
            throws SQLException {

        String sql =
                "select count(*) "
                + "from funcion "
                + "where id_sala = ? "
                + "and estado = 'PROGRAMADA' "
                + "and (fecha_funcion > curdate() "
                + "or (fecha_funcion = curdate() "
                + "and hora_funcion >= curtime()))";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSala);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }

        return false;
    }
}

