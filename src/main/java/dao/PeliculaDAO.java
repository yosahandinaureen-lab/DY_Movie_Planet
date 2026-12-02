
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

    // LISTAR PELICULAS PARA LOS CLIENTES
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
                peliculas.add(mapearPelicula(rs));
            }
        }

        return peliculas;
    }

    // LISTAR TODAS LAS PELICULAS PARA EL ADMINISTRADOR
    public List<Pelicula> listarTodas() throws SQLException {

        List<Pelicula> peliculas = new ArrayList<>();

        String sql =
                "select id_pelicula, titulo, sinopsis, duracion_min, "
                + "clasificacion, idioma_original, poster_url, "
                + "trailer_url, fecha_estreno, estado "
                + "from pelicula order by id_pelicula desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                peliculas.add(mapearPelicula(rs));
            }
        }

        return peliculas;
    }

    // BUSCAR UNA PELICULA POR ID
    public Pelicula buscarPorId(long id) throws SQLException {

        String sql =
                "select id_pelicula, titulo, sinopsis, duracion_min, "
                + "clasificacion, idioma_original, poster_url, "
                + "trailer_url, fecha_estreno, estado "
                + "from pelicula where id_pelicula = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearPelicula(rs);
                }
            }
        }

        return null;
    }

    // REGISTRAR PELICULA
    public boolean insertar(Pelicula pelicula) throws SQLException {

        String sql =
                "insert into pelicula "
                + "(titulo, sinopsis, duracion_min, clasificacion, "
                + "idioma_original, poster_url, trailer_url, "
                + "fecha_estreno, estado) "
                + "values (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, pelicula.getTitulo());
            ps.setString(2, pelicula.getSinopsis());
            ps.setInt(3, pelicula.getDuracionMin());
            ps.setString(4, pelicula.getClasificacion());
            ps.setString(5, pelicula.getIdiomaOriginal());
            ps.setString(6, pelicula.getPosterUrl());
            ps.setString(7, pelicula.getTrailerUrl());

            if (pelicula.getFechaEstreno() != null) {
                ps.setDate(8, Date.valueOf(pelicula.getFechaEstreno()));
            } else {
                ps.setNull(8, java.sql.Types.DATE);
            }

            ps.setString(9, pelicula.getEstado());

            return ps.executeUpdate() > 0;
        }
    }

    // ACTUALIZAR PELICULA
    public boolean actualizar(Pelicula pelicula) throws SQLException {

        String sql =
                "update pelicula set titulo = ?, sinopsis = ?, "
                + "duracion_min = ?, clasificacion = ?, "
                + "idioma_original = ?, poster_url = ?, "
                + "trailer_url = ?, fecha_estreno = ?, estado = ? "
                + "where id_pelicula = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, pelicula.getTitulo());
            ps.setString(2, pelicula.getSinopsis());
            ps.setInt(3, pelicula.getDuracionMin());
            ps.setString(4, pelicula.getClasificacion());
            ps.setString(5, pelicula.getIdiomaOriginal());
            ps.setString(6, pelicula.getPosterUrl());
            ps.setString(7, pelicula.getTrailerUrl());

            if (pelicula.getFechaEstreno() != null) {
                ps.setDate(8, Date.valueOf(pelicula.getFechaEstreno()));
            } else {
                ps.setNull(8, java.sql.Types.DATE);
            }

            ps.setString(9, pelicula.getEstado());
            ps.setLong(10, pelicula.getIdPelicula());

            return ps.executeUpdate() > 0;
        }
    }

    // ELIMINAR SOLO SI NO TIENE FUNCIONES ASOCIADAS
    public boolean eliminar(long id) throws SQLException {

        String sqlVerificar =
                "select count(*) from funcion where id_pelicula = ?";

        String sqlEliminar =
                "delete from pelicula where id_pelicula = ?";

        try (Connection conexion = Conexion.getConexion()) {

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlVerificar)) {

                ps.setLong(1, id);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next() && rs.getLong(1) > 0) {
                        return false;
                    }
                }
            }

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlEliminar)) {

                ps.setLong(1, id);
                return ps.executeUpdate() > 0;
            }
        }
    }

    // CONVERTIR RESULTADO SQL A OBJETO PELICULA
    private Pelicula mapearPelicula(ResultSet rs) throws SQLException {

        Pelicula pelicula = new Pelicula();

        pelicula.setIdPelicula(rs.getLong("id_pelicula"));
        pelicula.setTitulo(rs.getString("titulo"));
        pelicula.setSinopsis(rs.getString("sinopsis"));
        pelicula.setDuracionMin(rs.getInt("duracion_min"));
        pelicula.setClasificacion(rs.getString("clasificacion"));
        pelicula.setIdiomaOriginal(rs.getString("idioma_original"));
        pelicula.setPosterUrl(rs.getString("poster_url"));
        pelicula.setTrailerUrl(rs.getString("trailer_url"));

        Date fecha = rs.getDate("fecha_estreno");

        if (fecha != null) {
            pelicula.setFechaEstreno(fecha.toLocalDate());
        }

        pelicula.setEstado(rs.getString("estado"));

        return pelicula;
    }
    
    
    public List<Pelicula> listarParaFunciones() throws SQLException {

    List<Pelicula> peliculas = new ArrayList<>();

    String sql = "select id_pelicula, titulo, sinopsis, "
            + "duracion_min, clasificacion, idioma_original, "
            + "poster_url, trailer_url, fecha_estreno, estado "
            + "from pelicula "
            + "where estado in ('EN_CARTELERA', 'PROXIMAMENTE') "
            + "order by titulo";

    try (Connection conexion = Conexion.getConexion();
         PreparedStatement ps = conexion.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            peliculas.add(mapearPelicula(rs));
        }
    }

    return peliculas;
}
}
