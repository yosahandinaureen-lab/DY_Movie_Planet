
package dao;

import conexion.Conexion;
import modelo.Boleto;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class BoletoDAO {

    public List<Boleto> listarPorUsuario(long idUsuario)
            throws SQLException {

        List<Boleto> boletos = new ArrayList<>();

        String sql =
                "select b.id_boleto, b.id_compra, "
                + "b.id_funcion, b.id_asiento, "
                + "b.precio, b.descuento, b.precio_final, "
                + "b.estado, p.titulo, "
                + "a.fila, a.numero, s.nombre as sala, "
                + "f.fecha_funcion, f.hora_funcion "
                + "from boleto b "
                + "inner join compra c "
                + "on b.id_compra = c.id_compra "
                + "inner join funcion f "
                + "on b.id_funcion = f.id_funcion "
                + "inner join pelicula p "
                + "on f.id_pelicula = p.id_pelicula "
                + "inner join asiento a "
                + "on b.id_asiento = a.id_asiento "
                + "inner join sala s "
                + "on f.id_sala = s.id_sala "
                + "where c.id_usuario = ? "
                + "and c.estado = 'PAGADA' "
                + "and b.estado = 'PAGADO' "
                + "order by b.id_boleto desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Boleto boleto = new Boleto();

                    boleto.setIdBoleto(rs.getLong("id_boleto"));
                    boleto.setIdCompra(rs.getLong("id_compra"));
                    boleto.setIdFuncion(rs.getLong("id_funcion"));
                    boleto.setIdAsiento(rs.getLong("id_asiento"));

                    boleto.setTituloPelicula(
                            rs.getString("titulo"));

                    boleto.setNombreAsiento(
                            rs.getString("fila")
                            + rs.getInt("numero"));

                    boleto.setNombreSala(
                            rs.getString("sala"));

                    boleto.setFechaFuncion(
                            rs.getDate("fecha_funcion").toLocalDate());

                    boleto.setHoraFuncion(
                            rs.getTime("hora_funcion").toLocalTime());

                    boleto.setPrecio(rs.getBigDecimal("precio"));
                    boleto.setDescuento(rs.getBigDecimal("descuento"));
                    boleto.setPrecioFinal(rs.getBigDecimal("precio_final"));

                    boleto.setEstado(rs.getString("estado"));

                    boletos.add(boleto);
                }
            }
        }

        return boletos;
    }
}
