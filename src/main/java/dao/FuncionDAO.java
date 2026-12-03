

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

    // FUNCIONES DISPONIBLES PARA LOS CLIENTES
    public List<Funcion> listarPorPelicula(long idPelicula)
            throws SQLException {

        List<Funcion> funciones = new ArrayList<>();

        String sql =
                "select id_funcion, id_pelicula, id_sala, "
                + "fecha_funcion, hora_funcion, precio, estado "
                + "from funcion "
                + "where id_pelicula = ? "
                + "and estado = 'PROGRAMADA' "
                + "and (fecha_funcion > curdate() "
                + "or (fecha_funcion = curdate() "
                + "and hora_funcion >= curtime()))";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idPelicula);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    funciones.add(mapearFuncion(rs));
                }
            }
        }

        return funciones;
    }

    // LISTAR TODAS LAS FUNCIONES PARA EL ADMINISTRADOR
    // AHORA INCLUYE EL NOMBRE DE LA PELICULA Y DE LA SALA
    public List<Funcion> listarTodas() throws SQLException {

        List<Funcion> funciones = new ArrayList<>();

        String sql =
                "select f.id_funcion, f.id_pelicula, f.id_sala, "
                + "f.fecha_funcion, f.hora_funcion, "
                + "f.precio, f.estado, "
                + "p.titulo as titulo_pelicula, "
                + "s.nombre as nombre_sala "
                + "from funcion f "
                + "inner join pelicula p "
                + "on f.id_pelicula = p.id_pelicula "
                + "inner join sala s "
                + "on f.id_sala = s.id_sala "
                + "order by f.fecha_funcion desc, "
                + "f.hora_funcion desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Funcion funcion = mapearFuncion(rs);

                funcion.setTituloPelicula(
                        rs.getString("titulo_pelicula"));

                funcion.setNombreSala(
                        rs.getString("nombre_sala"));

                funciones.add(funcion);
            }
        }

        return funciones;
    }

    // BUSCAR FUNCION POR ID
    public Funcion buscarPorId(long idFuncion) throws SQLException {

        String sql =
                "select id_funcion, id_pelicula, id_sala, "
                + "fecha_funcion, hora_funcion, precio, estado "
                + "from funcion "
                + "where id_funcion = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idFuncion);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapearFuncion(rs);
                }
            }
        }

        return null;
    }

    // REGISTRAR FUNCION
    public boolean insertar(Funcion funcion) throws SQLException {

        String sql =
                "insert into funcion "
                + "(id_pelicula, id_sala, fecha_funcion, "
                + "hora_funcion, precio, estado) "
                + "values (?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, funcion.getIdPelicula());
            ps.setLong(2, funcion.getIdSala());
            ps.setDate(3, Date.valueOf(funcion.getFechaFuncion()));
            ps.setTime(4, Time.valueOf(funcion.getHoraFuncion()));
            ps.setBigDecimal(5, funcion.getPrecio());
            ps.setString(6, funcion.getEstado());

            return ps.executeUpdate() > 0;
        }
    }

    // ACTUALIZAR FUNCION
    public boolean actualizar(Funcion funcion) throws SQLException {

        String sql =
                "update funcion set "
                + "id_pelicula = ?, "
                + "id_sala = ?, "
                + "fecha_funcion = ?, "
                + "hora_funcion = ?, "
                + "precio = ?, "
                + "estado = ? "
                + "where id_funcion = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, funcion.getIdPelicula());
            ps.setLong(2, funcion.getIdSala());
            ps.setDate(3, Date.valueOf(funcion.getFechaFuncion()));
            ps.setTime(4, Time.valueOf(funcion.getHoraFuncion()));
            ps.setBigDecimal(5, funcion.getPrecio());
            ps.setString(6, funcion.getEstado());
            ps.setLong(7, funcion.getIdFuncion());

            return ps.executeUpdate() > 0;
        }
    }

    // CANCELAR FUNCION SIN ELIMINARLA
    public boolean cancelar(long idFuncion) throws SQLException {

        String sql =
                "update funcion "
                + "set estado = 'CANCELADA' "
                + "where id_funcion = ? "
                + "and estado = 'PROGRAMADA'";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idFuncion);

            return ps.executeUpdate() > 0;
        }
    }

    // CONVERTIR RESULTADO DE MYSQL A OBJETO FUNCION
    private Funcion mapearFuncion(ResultSet rs) throws SQLException {

        Funcion funcion = new Funcion();

        funcion.setIdFuncion(rs.getLong("id_funcion"));
        funcion.setIdPelicula(rs.getLong("id_pelicula"));
        funcion.setIdSala(rs.getLong("id_sala"));

        Date fecha = rs.getDate("fecha_funcion");

        if (fecha != null) {
            funcion.setFechaFuncion(fecha.toLocalDate());
        }

        Time hora = rs.getTime("hora_funcion");

        if (hora != null) {
            funcion.setHoraFuncion(hora.toLocalTime());
        }

        BigDecimal precio = rs.getBigDecimal("precio");
        funcion.setPrecio(precio);

        funcion.setEstado(rs.getString("estado"));

        return funcion;
    }

    // VERIFICAR SI EXISTE CONFLICTO DE HORARIO EN UNA SALA
    public boolean existeConflictoHorario(
            long idSala,
            java.time.LocalDate fecha,
            java.time.LocalTime hora,
            int duracionMin,
            long idFuncionExcluir) throws SQLException {

        String sql =
                "select count(*) "
                + "from funcion f "
                + "inner join pelicula p "
                + "on f.id_pelicula = p.id_pelicula "
                + "where f.id_sala = ? "
                + "and f.fecha_funcion = ? "
                + "and f.estado = 'PROGRAMADA' "
                + "and f.id_funcion <> ? "
                + "and timestamp(f.fecha_funcion, f.hora_funcion) "
                + "< timestampadd(minute, ?, timestamp(?, ?)) "
                + "and timestampadd(minute, p.duracion_min, "
                + "timestamp(f.fecha_funcion, f.hora_funcion)) "
                + "> timestamp(?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSala);
            ps.setDate(2, Date.valueOf(fecha));
            ps.setLong(3, idFuncionExcluir);
            ps.setInt(4, duracionMin);
            ps.setDate(5, Date.valueOf(fecha));
            ps.setTime(6, Time.valueOf(hora));
            ps.setDate(7, Date.valueOf(fecha));
            ps.setTime(8, Time.valueOf(hora));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }

        return false;
    }
}
