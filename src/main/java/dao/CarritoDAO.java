
package dao;

import conexion.Conexion;
import modelo.DetalleCarrito;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.Time;

import java.util.ArrayList;
import java.util.List;

public class CarritoDAO {

    // =====================================================
    // AGREGAR RESERVACIONES AL CARRITO
    // =====================================================

    public long agregarReservaciones(long idUsuario,
                                     long idFuncion)
            throws SQLException {

        if (idUsuario <= 0 || idFuncion <= 0) {
            throw new SQLException("Los datos del carrito no son válidos.");
        }

        String sqlBuscarCarrito =
                "select id_carrito "
                + "from carrito "
                + "where id_usuario = ? "
                + "and estado = 'ACTIVO' "
                + "order by id_carrito desc "
                + "limit 1 for update";

        String sqlCrearCarrito =
                "insert into carrito (id_usuario, estado) "
                + "values (?, 'ACTIVO')";

        String sqlReservaciones =
                "select r.id_asiento, f.precio "
                + "from reservacion r "
                + "inner join funcion f "
                + "on r.id_funcion = f.id_funcion "
                + "where r.id_usuario = ? "
                + "and r.id_funcion = ? "
                + "and r.estado = 'ACTIVA' "
                + "and r.fecha_vencimiento > now() "
                + "and f.estado = 'PROGRAMADA' "
                + "and (f.fecha_funcion > curdate() "
                + "or (f.fecha_funcion = curdate() "
                + "and f.hora_funcion > curtime())) "
                + "order by r.id_asiento "
                + "for update";

        String sqlBuscarDetalle =
                "select id_detalle_carrito "
                + "from detalle_carrito "
                + "where id_carrito = ? "
                + "and id_funcion = ? "
                + "and id_asiento = ?";

        String sqlInsertarDetalle =
                "insert into detalle_carrito "
                + "(id_carrito, id_funcion, id_asiento, "
                + "cantidad, precio_unitario) "
                + "values (?, ?, ?, 1, ?)";

        try (Connection conexion = Conexion.getConexion()) {

            boolean autoCommitOriginal = conexion.getAutoCommit();

            conexion.setAutoCommit(false);

            try {

                long idCarrito = 0;

                // Buscar carrito activo.
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlBuscarCarrito)) {

                    ps.setLong(1, idUsuario);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            idCarrito = rs.getLong("id_carrito");
                        }
                    }
                }

                // Crear carrito si no existe.
                if (idCarrito == 0) {

                    try (PreparedStatement ps =
                            conexion.prepareStatement(
                                    sqlCrearCarrito,
                                    PreparedStatement.RETURN_GENERATED_KEYS)) {

                        ps.setLong(1, idUsuario);
                        ps.executeUpdate();

                        try (ResultSet rs = ps.getGeneratedKeys()) {

                            if (!rs.next()) {
                                throw new SQLException(
                                        "No fue posible crear el carrito.");
                            }

                            idCarrito = rs.getLong(1);
                        }
                    }
                }

                // Recuperar reservaciones vigentes.
                class Detalle {

                    long idAsiento;
                    java.math.BigDecimal precio;

                    Detalle(long idAsiento,
                            java.math.BigDecimal precio) {

                        this.idAsiento = idAsiento;
                        this.precio = precio;
                    }
                }

                List<Detalle> detalles = new ArrayList<>();

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlReservaciones)) {

                    ps.setLong(1, idUsuario);
                    ps.setLong(2, idFuncion);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            detalles.add(new Detalle(
                                    rs.getLong("id_asiento"),
                                    rs.getBigDecimal("precio")
                            ));
                        }
                    }
                }

                if (detalles.isEmpty()) {
                    throw new SQLException(
                            "No tienes reservaciones vigentes "
                            + "para esta función.");
                }

                // Insertar detalles sin duplicar asientos.
                for (Detalle detalle : detalles) {

                    boolean existe = false;

                    try (PreparedStatement ps =
                            conexion.prepareStatement(sqlBuscarDetalle)) {

                        ps.setLong(1, idCarrito);
                        ps.setLong(2, idFuncion);
                        ps.setLong(3, detalle.idAsiento);

                        try (ResultSet rs = ps.executeQuery()) {
                            existe = rs.next();
                        }
                    }

                    if (!existe) {

                        try (PreparedStatement ps =
                                conexion.prepareStatement(sqlInsertarDetalle)) {

                            ps.setLong(1, idCarrito);
                            ps.setLong(2, idFuncion);
                            ps.setLong(3, detalle.idAsiento);
                            ps.setBigDecimal(4, detalle.precio);

                            ps.executeUpdate();
                        }
                    }
                }

                conexion.commit();

                return idCarrito;

            } catch (SQLException | RuntimeException e) {

                conexion.rollback();
                throw e;

            } finally {

                conexion.setAutoCommit(autoCommitOriginal);
            }
        }
    }

    // =====================================================
    // OBTENER EL CARRITO ACTIVO DEL USUARIO
    // =====================================================

    public long obtenerIdCarritoActivo(long idUsuario)
            throws SQLException {

        String sql =
                "select id_carrito "
                + "from carrito "
                + "where id_usuario = ? "
                + "and estado = 'ACTIVO' "
                + "order by id_carrito desc "
                + "limit 1";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getLong("id_carrito");
                }
            }
        }

        return 0;
    }

    // =====================================================
    // LISTAR DETALLES DEL CARRITO
    // =====================================================

    public List<DetalleCarrito> listarDetalles(long idUsuario)
            throws SQLException {

        List<DetalleCarrito> detalles = new ArrayList<>();

        String sql =
                "select "
                + "dc.id_detalle_carrito, "
                + "dc.id_carrito, "
                + "dc.id_funcion, "
                + "dc.id_asiento, "
                + "p.titulo, "
                + "concat(a.fila, a.numero) as nombre_asiento, "
                + "f.fecha_funcion, "
                + "f.hora_funcion, "
                + "dc.cantidad, "
                + "dc.precio_unitario "
                + "from carrito c "
                + "inner join detalle_carrito dc "
                + "on c.id_carrito = dc.id_carrito "
                + "inner join funcion f "
                + "on dc.id_funcion = f.id_funcion "
                + "inner join pelicula p "
                + "on f.id_pelicula = p.id_pelicula "
                + "inner join asiento a "
                + "on dc.id_asiento = a.id_asiento "
                + "where c.id_usuario = ? "
                + "and c.estado = 'ACTIVO' "
                + "and f.estado = 'PROGRAMADA' "
                + "and (f.fecha_funcion > curdate() "
                + "or (f.fecha_funcion = curdate() "
                + "and f.hora_funcion > curtime())) "
                + "and exists ( "
                + "select 1 from reservacion r "
                + "where r.id_usuario = c.id_usuario "
                + "and r.id_funcion = dc.id_funcion "
                + "and r.id_asiento = dc.id_asiento "
                + "and r.estado = 'ACTIVA' "
                + "and r.fecha_vencimiento > now() "
                + ") "
                + "order by f.fecha_funcion, "
                + "f.hora_funcion, a.fila, a.numero";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    DetalleCarrito detalle = new DetalleCarrito();

                    detalle.setIdDetalleCarrito(
                            rs.getLong("id_detalle_carrito"));

                    detalle.setIdCarrito(
                            rs.getLong("id_carrito"));

                    detalle.setIdFuncion(
                            rs.getLong("id_funcion"));

                    detalle.setIdAsiento(
                            rs.getLong("id_asiento"));

                    detalle.setTituloPelicula(
                            rs.getString("titulo"));

                    detalle.setNombreAsiento(
                            rs.getString("nombre_asiento"));

                    Date fecha = rs.getDate("fecha_funcion");

                    if (fecha != null) {
                        detalle.setFechaFuncion(fecha.toLocalDate());
                    }

                    Time hora = rs.getTime("hora_funcion");

                    if (hora != null) {
                        detalle.setHoraFuncion(hora.toLocalTime());
                    }

                    detalle.setCantidad(
                            rs.getInt("cantidad"));

                    detalle.setPrecioUnitario(
                            rs.getBigDecimal("precio_unitario"));

                    detalles.add(detalle);
                }
            }
        }

        return detalles;
    }
}
