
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

public class HistorialCompraDAO {

    public List<Map<String, Object>> listarPorUsuario(long idUsuario)
            throws SQLException {

        List<Map<String, Object>> historial = new ArrayList<>();

        String sql =
                "select c.id_compra, c.subtotal, c.descuento, "
                + "c.total, c.metodo_pago, c.estado, c.fecha_compra, "
                + "(select count(*) from boleto b "
                + "where b.id_compra = c.id_compra) as cantidad_boletos "
                + "from compra c "
                + "where c.id_usuario = ? "
                + "order by c.fecha_compra desc, c.id_compra desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> compra = new HashMap<>();

                    compra.put("idCompra", rs.getLong("id_compra"));
                    compra.put("subtotal", rs.getBigDecimal("subtotal"));
                    compra.put("descuento", rs.getBigDecimal("descuento"));
                    compra.put("total", rs.getBigDecimal("total"));
                    compra.put("metodoPago", rs.getString("metodo_pago"));
                    compra.put("estado", rs.getString("estado"));
                    compra.put("fecha", rs.getTimestamp("fecha_compra"));
                    compra.put("cantidadBoletos",
                            rs.getInt("cantidad_boletos"));

                    historial.add(compra);
                }
            }
        }

        return historial;
    }
}

