
package dao;

import conexion.Conexion;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CompraDAO {

    public long crearCompraPendiente(long idUsuario,
                                     String metodoPago,
                                     Long idPromocion)
            throws SQLException {

        if (idUsuario <= 0) {
            throw new SQLException("El usuario no es válido.");
        }

        if (!"EFECTIVO".equals(metodoPago)
                && !"TARJETA".equals(metodoPago)
                && !"TRANSFERENCIA".equals(metodoPago)) {

            throw new SQLException("El método de pago no es válido.");
        }

        String sqlCarrito =
                "select id_carrito "
                + "from carrito "
                + "where id_usuario = ? "
                + "and estado = 'ACTIVO' "
                + "order by id_carrito desc "
                + "limit 1 for update";

        String sqlDetalles =
                "select dc.id_funcion, dc.id_asiento, "
                + "dc.precio_unitario, dc.cantidad, "
                + "r.id_reservacion "
                + "from detalle_carrito dc "
                + "inner join reservacion r "
                + "on r.id_funcion = dc.id_funcion "
                + "and r.id_asiento = dc.id_asiento "
                + "and r.id_usuario = ? "
                + "inner join funcion f "
                + "on f.id_funcion = dc.id_funcion "
                + "where dc.id_carrito = ? "
                + "and r.estado = 'ACTIVA' "
                + "and r.fecha_vencimiento > now() "
                + "and f.estado = 'PROGRAMADA' "
                + "and (f.fecha_funcion > curdate() "
                + "or (f.fecha_funcion = curdate() "
                + "and f.hora_funcion > curtime())) "
                + "order by dc.id_detalle_carrito "
                + "for update";

        String sqlPromocion =
                "select tipo_descuento, valor_descuento "
                + "from promocion "
                + "where id_promocion = ? "
                + "and estado = 'ACTIVA' "
                + "and curdate() between fecha_inicio and fecha_fin "
                + "for update";

        String sqlCompra =
                "insert into compra "
                + "(id_usuario, id_promocion, subtotal, descuento, "
                + "total, metodo_pago, estado) "
                + "values (?, ?, ?, ?, ?, ?, 'PENDIENTE')";

        String sqlPago =
                "insert into pago "
                + "(id_compra, monto, metodo_pago, estado) "
                + "values (?, ?, ?, 'PENDIENTE')";

        class DetalleTemporal {
            long idFuncion;
            long idAsiento;
            long idReservacion;
            BigDecimal precio;
            int cantidad;
        }

        try (Connection conexion = Conexion.getConexion()) {

            boolean autoCommitOriginal = conexion.getAutoCommit();
            conexion.setAutoCommit(false);

            try {

                long idCarrito = 0;

                // 1. Buscar carrito activo.
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlCarrito)) {

                    ps.setLong(1, idUsuario);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            idCarrito = rs.getLong("id_carrito");
                        }
                    }
                }

                if (idCarrito == 0) {
                    throw new SQLException("No tienes un carrito activo.");
                }

                // 2. Recuperar reservaciones vigentes.
                List<DetalleTemporal> detalles = new ArrayList<>();

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlDetalles)) {

                    ps.setLong(1, idUsuario);
                    ps.setLong(2, idCarrito);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            DetalleTemporal detalle = new DetalleTemporal();

                            detalle.idFuncion = rs.getLong("id_funcion");
                            detalle.idAsiento = rs.getLong("id_asiento");
                            detalle.idReservacion =
                                    rs.getLong("id_reservacion");

                            detalle.precio =
                                    rs.getBigDecimal("precio_unitario");

                            detalle.cantidad =
                                    rs.getInt("cantidad");

                            detalles.add(detalle);
                        }
                    }
                }

                if (detalles.isEmpty()) {
                    throw new SQLException(
                            "Tu carrito no tiene reservaciones vigentes. "
                            + "Selecciona nuevamente tus asientos.");
                }

                // 3. Calcular subtotal.
                BigDecimal subtotal = BigDecimal.ZERO;

                for (DetalleTemporal detalle : detalles) {

                    if (detalle.cantidad <= 0
                            || detalle.precio == null
                            || detalle.precio.compareTo(BigDecimal.ZERO) < 0) {

                        throw new SQLException(
                                "Se encontró un detalle de compra inválido.");
                    }

                    subtotal = subtotal.add(
                            detalle.precio.multiply(
                                    BigDecimal.valueOf(detalle.cantidad)
                            )
                    );
                }

                subtotal = subtotal.setScale(2, RoundingMode.HALF_UP);

                // 4. Calcular descuento.
                BigDecimal descuento = BigDecimal.ZERO;

                if (idPromocion != null && idPromocion > 0) {

                    try (PreparedStatement ps =
                            conexion.prepareStatement(sqlPromocion)) {

                        ps.setLong(1, idPromocion);

                        try (ResultSet rs = ps.executeQuery()) {

                            if (!rs.next()) {
                                throw new SQLException(
                                        "La promoción no existe, "
                                        + "está inactiva o venció.");
                            }

                            String tipo =
                                    rs.getString("tipo_descuento");

                            BigDecimal valor =
                                    rs.getBigDecimal("valor_descuento");

                            if (valor == null
                                    || valor.compareTo(BigDecimal.ZERO) < 0) {

                                throw new SQLException(
                                        "El descuento de la promoción no es válido.");
                            }

                            if ("PORCENTAJE".equals(tipo)) {

                                if (valor.compareTo(
                                        new BigDecimal("100")) > 0) {

                                    throw new SQLException(
                                            "El porcentaje de descuento "
                                            + "no puede superar el 100%.");
                                }

                                descuento = subtotal
                                        .multiply(valor)
                                        .divide(
                                                new BigDecimal("100"),
                                                2,
                                                RoundingMode.HALF_UP
                                        );

                            } else if ("MONTO_FIJO".equals(tipo)) {

                                descuento = valor.min(subtotal);
                            }
                        }
                    }
                }

                BigDecimal total = subtotal.subtract(descuento)
                        .setScale(2, RoundingMode.HALF_UP);

                // 5. Registrar compra pendiente.
                long idCompra;

                try (PreparedStatement ps =
                        conexion.prepareStatement(
                                sqlCompra,
                                Statement.RETURN_GENERATED_KEYS)) {

                    ps.setLong(1, idUsuario);

                    if (idPromocion != null && idPromocion > 0) {
                        ps.setLong(2, idPromocion);
                    } else {
                        ps.setNull(2, java.sql.Types.BIGINT);
                    }

                    ps.setBigDecimal(3, subtotal);
                    ps.setBigDecimal(4, descuento);
                    ps.setBigDecimal(5, total);
                    ps.setString(6, metodoPago);

                    ps.executeUpdate();

                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                    "No se pudo registrar la compra.");
                        }

                        idCompra = rs.getLong(1);
                    }
                }

                // 6. Registrar pago pendiente.
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlPago)) {

                    ps.setLong(1, idCompra);
                    ps.setBigDecimal(2, total);
                    ps.setString(3, metodoPago);

                    ps.executeUpdate();
                }

                conexion.commit();

                return idCompra;

            } catch (SQLException | RuntimeException e) {

                conexion.rollback();
                throw e;

            } finally {

                conexion.setAutoCommit(autoCommitOriginal);
            }
        }
    }
}

