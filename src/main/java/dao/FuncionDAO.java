
package dao;

import conexion.Conexion;
import modelo.Funcion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.Time;

import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;

public class FuncionDAO {

    public List<Funcion> listarPorPelicula(long idPelicula)
            throws SQLException {

        List<Funcion> funciones = new ArrayList<>();

        String sql =
                "select id_funcion, id_pelicula, id_sala, "
                + "fecha_funcion, hora_funcion, precio, estado "
                + "from funcion "
                + "where id_pelicula = ? "
                +  "and estado = 'PROGRAMADA' "
                + "and (fecha_funcion > curdate() "
                + "or (fecha_funcion = curdate() "
                + "and hora_funcion >= curtime())) ";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idPelicula);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Funcion funcion = new Funcion();

                    funcion.setIdFuncion(
                            rs.getLong("id_funcion"));

                    funcion.setIdPelicula(
                            rs.getLong("id_pelicula"));

                    funcion.setIdSala(
                            rs.getLong("id_sala"));

                    Date fecha = rs.getDate("fecha_funcion");
                    if (fecha != null) {
                        funcion.setFechaFuncion(
                                fecha.toLocalDate());
                    }

                    Time hora = rs.getTime("hora_funcion");
                    if (hora != null) {
                        funcion.setHoraFuncion(
                                hora.toLocalTime());
                    }

                    BigDecimal precio = rs.getBigDecimal("precio");
                    funcion.setPrecio(precio);

                    funcion.setEstado(
                            rs.getString("estado"));

                    funciones.add(funcion);
                }
            }
        }

        return funciones;
    }
}

