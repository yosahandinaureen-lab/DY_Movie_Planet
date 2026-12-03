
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
import java.util.HashMap;
import java.util.Map;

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
    
    
    public void confirmarCompra(long idCompra, long idUsuario)
        throws SQLException {

    if (idCompra <= 0 || idUsuario <= 0) {
        throw new SQLException("Los datos de la compra no son válidos.");
    }

    class BoletoTemporal {
        long idFuncion;
        long idAsiento;
        long idReservacion;
        BigDecimal precio;
    }

    String sqlCompra =
            "select subtotal, descuento, total, estado "
            + "from compra "
            + "where id_compra = ? and id_usuario = ? "
            + "for update";

    String sqlPago =
            "select id_pago, monto, estado "
            + "from pago "
            + "where id_compra = ? "
            + "order by id_pago desc limit 1 "
            + "for update";

    String sqlCarrito =
            "select id_carrito from carrito "
            + "where id_usuario = ? and estado = 'ACTIVO' "
            + "order by id_carrito desc limit 1 "
            + "for update";

    String sqlDetalles =
            "select dc.id_funcion, dc.id_asiento, "
            + "dc.precio_unitario, dc.cantidad, "
            + "r.id_reservacion, f.id_funcion as funcion_valida "
            + "from detalle_carrito dc "
            + "left join reservacion r "
            + "on r.id_funcion = dc.id_funcion "
            + "and r.id_asiento = dc.id_asiento "
            + "and r.id_usuario = ? "
            + "and r.estado = 'ACTIVA' "
            + "and r.fecha_vencimiento > now() "
            + "left join funcion f "
            + "on f.id_funcion = dc.id_funcion "
            + "and f.estado = 'PROGRAMADA' "
            + "and (f.fecha_funcion > curdate() "
            + "or (f.fecha_funcion = curdate() "
            + "and f.hora_funcion > curtime())) "
            + "where dc.id_carrito = ? "
            + "order by dc.id_detalle_carrito "
            + "for update";

    String sqlBoleto =
            "insert into boleto "
            + "(id_compra, id_funcion, id_asiento, precio, "
            + "descuento, precio_final, estado) "
            + "values (?, ?, ?, ?, ?, ?, 'PAGADO')";

    String sqlConfirmarReservacion =
            "update reservacion "
            + "set estado = 'CONFIRMADA' "
            + "where id_reservacion = ? "
            + "and id_usuario = ? "
            + "and estado = 'ACTIVA' "
            + "and fecha_vencimiento > now()";

    String sqlConfirmarPago =
            "update pago "
            + "set estado = 'APROBADO', fecha_pago = now() "
            + "where id_pago = ? and estado = 'PENDIENTE'";

    String sqlConfirmarCompra =
            "update compra "
            + "set estado = 'PAGADA' "
            + "where id_compra = ? and estado = 'PENDIENTE'";

    String sqlCerrarCarrito =
            "update carrito "
            + "set estado = 'COMPRADO' "
            + "where id_carrito = ? and estado = 'ACTIVO'";

    try (Connection conexion = Conexion.getConexion()) {

        boolean autoCommitOriginal = conexion.getAutoCommit();
        conexion.setAutoCommit(false);

        try {

            // 1. Comprobar la compra.
            BigDecimal subtotal;
            BigDecimal descuentoTotal;
            BigDecimal total;

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlCompra)) {

                ps.setLong(1, idCompra);
                ps.setLong(2, idUsuario);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {
                        throw new SQLException("La compra no existe.");
                    }

                    if (!"PENDIENTE".equals(rs.getString("estado"))) {
                        throw new SQLException(
                                "La compra ya fue procesada.");
                    }

                    subtotal = rs.getBigDecimal("subtotal");
                    descuentoTotal = rs.getBigDecimal("descuento");
                    total = rs.getBigDecimal("total");
                }
            }

            // 2. Comprobar el pago pendiente.
            long idPago;
            BigDecimal montoPago;

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlPago)) {

                ps.setLong(1, idCompra);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {
                        throw new SQLException(
                                "No existe un pago para esta compra.");
                    }

                    idPago = rs.getLong("id_pago");
                    montoPago = rs.getBigDecimal("monto");

                    if (!"PENDIENTE".equals(rs.getString("estado"))) {
                        throw new SQLException(
                                "El pago ya fue procesado.");
                    }
                }
            }

            if (montoPago == null || total == null
                    || montoPago.compareTo(total) != 0) {
                throw new SQLException(
                        "El monto del pago no coincide con la compra.");
            }

            // 3. Buscar el carrito activo.
            long idCarrito = 0;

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
                throw new SQLException("No existe un carrito activo.");
            }

            // 4. Recuperar todos los detalles y sus reservaciones.
            List<BoletoTemporal> boletos = new ArrayList<>();
            BigDecimal subtotalCalculado = BigDecimal.ZERO;

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlDetalles)) {

                ps.setLong(1, idUsuario);
                ps.setLong(2, idCarrito);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        long idReservacion =
                                rs.getLong("id_reservacion");

                        if (rs.wasNull()) {
                            throw new SQLException(
                                    "Una reservación venció o ya no está activa.");
                        }

                        long idFuncionValida =
                                rs.getLong("funcion_valida");

                        if (rs.wasNull()) {
                            throw new SQLException(
                                    "Una función ya no está disponible.");
                        }

                        if (rs.getInt("cantidad") != 1) {
                            throw new SQLException(
                                    "Cada asiento debe tener su propio detalle.");
                        }

                        BigDecimal precio =
                                rs.getBigDecimal("precio_unitario");

                        if (precio == null
                                || precio.compareTo(BigDecimal.ZERO) < 0) {
                            throw new SQLException(
                                    "Se encontró un precio inválido.");
                        }

                        BoletoTemporal boleto = new BoletoTemporal();

                        boleto.idFuncion =
                                rs.getLong("id_funcion");

                        boleto.idAsiento =
                                rs.getLong("id_asiento");

                        boleto.idReservacion = idReservacion;
                        boleto.precio = precio;

                        boletos.add(boleto);
                        subtotalCalculado =
                                subtotalCalculado.add(precio);
                    }
                }
            }

            if (boletos.isEmpty()) {
                throw new SQLException(
                        "No existen boletos para confirmar.");
            }

            subtotalCalculado =
                    subtotalCalculado.setScale(2, RoundingMode.HALF_UP);

            if (subtotal == null
                    || subtotal.compareTo(subtotalCalculado) != 0) {
                throw new SQLException(
                        "El subtotal ya no coincide con el carrito.");
            }

            if (descuentoTotal == null
                    || descuentoTotal.compareTo(BigDecimal.ZERO) < 0
                    || descuentoTotal.compareTo(subtotalCalculado) > 0) {
                throw new SQLException(
                        "El descuento de la compra no es válido.");
            }

            if (total == null
                    || subtotalCalculado.subtract(descuentoTotal)
                    .compareTo(total) != 0) {
                throw new SQLException(
                        "El total de la compra no es correcto.");
            }

            // 5. Generar un boleto por cada asiento.
            BigDecimal descuentoRestante = descuentoTotal;

            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlBoleto)) {

                for (int i = 0; i < boletos.size(); i++) {

                    BoletoTemporal boleto = boletos.get(i);

                    BigDecimal descuentoBoleto;

                    if (i == boletos.size() - 1) {
                        // El último boleto recibe el ajuste de redondeo.
                        descuentoBoleto = descuentoRestante;
                    } else if (subtotalCalculado.compareTo(
                            BigDecimal.ZERO) > 0) {

                        descuentoBoleto = descuentoTotal
                                .multiply(boleto.precio)
                                .divide(subtotalCalculado, 2,
                                        RoundingMode.HALF_UP);

                        descuentoBoleto = descuentoBoleto.min(
                                boleto.precio).min(descuentoRestante);
                    } else {
                        descuentoBoleto = BigDecimal.ZERO;
                    }

                    descuentoRestante =
                            descuentoRestante.subtract(descuentoBoleto);

                    BigDecimal precioFinal =
                            boleto.precio.subtract(descuentoBoleto);

                    ps.setLong(1, idCompra);
                    ps.setLong(2, boleto.idFuncion);
                    ps.setLong(3, boleto.idAsiento);
                    ps.setBigDecimal(4, boleto.precio);
                    ps.setBigDecimal(5, descuentoBoleto);
                    ps.setBigDecimal(6, precioFinal);

                    ps.executeUpdate();
                }
            }

            // 6. Confirmar las reservaciones.
            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlConfirmarReservacion)) {

                for (BoletoTemporal boleto : boletos) {

                    ps.setLong(1, boleto.idReservacion);
                    ps.setLong(2, idUsuario);

                    if (ps.executeUpdate() != 1) {
                        throw new SQLException(
                                "No se pudo confirmar una reservación.");
                    }
                }
            }

            // 7. Aprobar el pago.
            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlConfirmarPago)) {

                ps.setLong(1, idPago);

                if (ps.executeUpdate() != 1) {
                    throw new SQLException(
                            "No se pudo aprobar el pago.");
                }
            }

            // 8. Marcar la compra como pagada.
            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlConfirmarCompra)) {

                ps.setLong(1, idCompra);

                if (ps.executeUpdate() != 1) {
                    throw new SQLException(
                            "No se pudo confirmar la compra.");
                }
            }

            // 9. Cerrar el carrito.
            try (PreparedStatement ps =
                    conexion.prepareStatement(sqlCerrarCarrito)) {

                ps.setLong(1, idCarrito);

                if (ps.executeUpdate() != 1) {
                    throw new SQLException(
                            "No se pudo cerrar el carrito.");
                }
            }

            conexion.commit();

        } catch (SQLException | RuntimeException e) {

            conexion.rollback();
            throw e;

        } finally {
            conexion.setAutoCommit(autoCommitOriginal);
        }
    }
}
    
        // ==========================================
    // LISTAR TODAS LAS COMPRAS PARA ADMINISTRADOR
    // ==========================================
    public List<Map<String, Object>> listarCompras()
            throws SQLException {

        List<Map<String, Object>> compras = new ArrayList<>();

        String sql =
                "select c.id_compra, "
                + "c.id_usuario, "
                + "u.nombre as cliente, "
                + "u.correo, "
                + "c.subtotal, "
                + "c.descuento, "
                + "c.total, "
                + "c.metodo_pago, "
                + "c.estado as estado_compra, "
                + "c.fecha_compra, "
                + "p.estado as estado_pago, "
                + "p.referencia, "
                + "p.fecha_pago "
                + "from compra c "
                + "inner join usuario u "
                + "on u.id_usuario = c.id_usuario "
                + "left join pago p "
                + "on p.id_pago = ( "
                + "select max(p2.id_pago) "
                + "from pago p2 "
                + "where p2.id_compra = c.id_compra "
                + ") "
                + "order by c.fecha_compra desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> compra = new HashMap<>();

                compra.put("idCompra",
                        rs.getLong("id_compra"));

                compra.put("idUsuario",
                        rs.getLong("id_usuario"));

                compra.put("cliente",
                        rs.getString("cliente"));

                compra.put("correo",
                        rs.getString("correo"));

                compra.put("subtotal",
                        rs.getBigDecimal("subtotal"));

                compra.put("descuento",
                        rs.getBigDecimal("descuento"));

                compra.put("total",
                        rs.getBigDecimal("total"));

                compra.put("metodoPago",
                        rs.getString("metodo_pago"));

                compra.put("estadoCompra",
                        rs.getString("estado_compra"));

                compra.put("fechaCompra",
                        rs.getTimestamp("fecha_compra"));

                compra.put("estadoPago",
                        rs.getString("estado_pago"));

                compra.put("referencia",
                        rs.getString("referencia"));

                compra.put("fechaPago",
                        rs.getTimestamp("fecha_pago"));

                compras.add(compra);
            }
        }

        return compras;
    }

    // ==========================================
    // CONSULTAR BOLETOS DE UNA COMPRA
    // ==========================================
    public List<Map<String, Object>> listarBoletosPorCompra(
            long idCompra) throws SQLException {

        if (idCompra <= 0) {
            throw new SQLException("El número de compra no es válido.");
        }

        List<Map<String, Object>> boletos = new ArrayList<>();

        String sql =
                "select id_boleto, "
                + "id_funcion, "
                + "id_asiento, "
                + "precio, "
                + "descuento, "
                + "precio_final, "
                + "estado, "
                + "fecha_registro "
                + "from boleto "
                + "where id_compra = ? "
                + "order by id_boleto";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idCompra);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> boleto = new HashMap<>();

                    boleto.put("idBoleto",
                            rs.getLong("id_boleto"));

                    boleto.put("idFuncion",
                            rs.getLong("id_funcion"));

                    boleto.put("idAsiento",
                            rs.getLong("id_asiento"));

                    boleto.put("precio",
                            rs.getBigDecimal("precio"));

                    boleto.put("descuento",
                            rs.getBigDecimal("descuento"));

                    boleto.put("precioFinal",
                            rs.getBigDecimal("precio_final"));

                    boleto.put("estado",
                            rs.getString("estado"));

                    boleto.put("fechaRegistro",
                            rs.getTimestamp("fecha_registro"));

                    boletos.add(boleto);
                }
            }
        }

        return boletos;
    }
    
    
    
    
    // ==========================================
    // CONSULTAR PAGOS DE UNA COMPRA
    // ==========================================
    public List<Map<String, Object>> listarPagosPorCompra(
            long idCompra) throws SQLException {

        if (idCompra <= 0) {
            throw new SQLException("El número de compra no es válido.");
        }

        List<Map<String, Object>> pagos = new ArrayList<>();

        String sql =
                "select id_pago, monto, metodo_pago, estado, "
                + "referencia, fecha_pago "
                + "from pago "
                + "where id_compra = ? "
                + "order by id_pago desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idCompra);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> pago = new HashMap<>();

                    pago.put("idPago", rs.getLong("id_pago"));
                    pago.put("monto", rs.getBigDecimal("monto"));
                    pago.put("metodoPago", rs.getString("metodo_pago"));
                    pago.put("estado", rs.getString("estado"));
                    pago.put("referencia", rs.getString("referencia"));
                    pago.put("fechaPago", rs.getTimestamp("fecha_pago"));

                    pagos.add(pago);
                }
            }
        }

        return pagos;
    }

    
}

