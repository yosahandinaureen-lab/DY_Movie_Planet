
package dao;

import conexion.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class PromocionDAO {

    public List<Map<String, Object>> listarActivas()
            throws SQLException {

        List<Map<String, Object>> promociones = new ArrayList<>();

        String sql =
                "select id_promocion, nombre, descripcion, "
                + "tipo_descuento, valor_descuento "
                + "from promocion "
                + "where estado = 'ACTIVA' "
                + "and curdate() between fecha_inicio and fecha_fin "
                + "order by nombre";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> promocion = new HashMap<>();

                promocion.put("id", rs.getLong("id_promocion"));
                promocion.put("nombre", rs.getString("nombre"));
                promocion.put("descripcion", rs.getString("descripcion"));
                promocion.put("tipo", rs.getString("tipo_descuento"));
                promocion.put("valor", rs.getBigDecimal("valor_descuento"));

                promociones.add(promocion);
            }
        }

        return promociones;
    }
}
