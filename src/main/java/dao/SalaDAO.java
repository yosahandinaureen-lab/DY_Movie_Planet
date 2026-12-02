

package dao;

import conexion.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class SalaDAO {

    // LISTAR SALAS ACTIVAS
    public List<String[]> listarSalasActivas() throws SQLException {

        List<String[]> salas = new ArrayList<>();

        String sql =
                "select id_sala, nombre, capacidad, tipo_sala "
                + "from sala "
                + "where estado = 'ACTIVA' "
                + "order by nombre";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] sala = new String[4];

                sala[0] = String.valueOf(rs.getLong("id_sala"));
                sala[1] = rs.getString("nombre");
                sala[2] = String.valueOf(rs.getInt("capacidad"));
                sala[3] = rs.getString("tipo_sala");

                salas.add(sala);
            }
        }

        return salas;
    }
}
