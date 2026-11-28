
package dao;

import conexion.Conexion;
import modelo.Pelicula;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;

import java.util.ArrayList;
import java.util.List;

public class PeliculaDAO {

    public List<Pelicula> listarPeliculas() throws SQLException {

        List<Pelicula> peliculas = new ArrayList<>();

        String sql =
               "select id_pelicula, titulo, sinopsis, duracion_min, "
                + "clasificacion, idioma_original, poster_url, "
                + "trailer_url, fecha_estreno, estado "
                + "from pelicula "
                + "where estado in ('EN_CARTELERA', 'PROXIMAMENTE') "
                + "order by titulo";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Pelicula pelicula = new Pelicula();

                pelicula.setIdPelicula(
                        rs.getLong("id_pelicula"));

                pelicula.setTitulo(
                        rs.getString("titulo"));

                pelicula.setSinopsis(
                        rs.getString("sinopsis"));

                pelicula.setDuracionMin(
                        rs.getInt("duracion_min"));

                pelicula.setClasificacion(
                        rs.getString("clasificacion"));

                pelicula.setIdiomaOriginal(
                        rs.getString("idioma_original"));

                pelicula.setPosterUrl(
                        rs.getString("poster_url"));

                pelicula.setTrailerUrl(
                        rs.getString("trailer_url"));

                Date fecha = rs.getDate("fecha_estreno");

                if (fecha != null) {
                    pelicula.setFechaEstreno(
                            fecha.toLocalDate());
                }

                pelicula.setEstado(
                        rs.getString("estado"));

                peliculas.add(pelicula);
            }
        }

        return peliculas;
    }
}

