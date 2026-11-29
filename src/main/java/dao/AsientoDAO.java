
package dao;

import conexion.Conexion;
import modelo.Asiento;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

public class AsientoDAO {

    public List<Asiento> listarPorFuncion(long idFuncion)
            throws SQLException {

        List<Asiento> asientos = new ArrayList<>();

        String sql =
                "select "
                + "a.id_asiento, "
                + "a.id_sala, "
                + "a.fila, "
                + "a.numero, "
                + "a.tipo, "
                + "case "
                + "when exists ( "
                + "    select 1 "
                + "    from boleto b "
                + "    where b.id_asiento = a.id_asiento "
                + "    and b.id_funcion = f.id_funcion "
                + "    and b.estado in ('RESERVADO', 'PAGADO') "
                + ") then 'OCUPADO' "
                + "when exists ( "
                + "    select 1 "
                + "    from reservacion r "
                + "    where r.id_asiento = a.id_asiento "
                + "    and r.id_funcion = f.id_funcion "
                + "    and r.estado in ('ACTIVA', 'CONFIRMADA') "
                + "    and r.fecha_vencimiento > now() "
                + ") then 'RESERVADO' "
                + "else 'DISPONIBLE' "
                + "end as disponibilidad "
                + "from asiento a "
                + "inner join funcion f "
                + "on a.id_sala = f.id_sala "
                + "where f.id_funcion = ? "
                + "and a.estado = 'DISPONIBLE' "
                + "order by a.fila, a.numero";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idFuncion);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Asiento asiento = new Asiento();

                    asiento.setIdAsiento(
                            rs.getLong("id_asiento"));

                    asiento.setIdSala(
                            rs.getLong("id_sala"));

                    asiento.setFila(
                            rs.getString("fila"));

                    asiento.setNumero(
                            rs.getInt("numero"));

                    asiento.setTipo(
                            rs.getString("tipo"));

                    asiento.setDisponibilidad(
                            rs.getString("disponibilidad"));

                    asientos.add(asiento);
                }
            }
        }

        return asientos;
    }
}
