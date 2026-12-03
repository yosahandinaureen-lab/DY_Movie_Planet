
package dao;

import conexion.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class PromocionDAO {

    // LISTAR PROMOCIONES ACTIVAS PARA LOS CLIENTES
    public List<Map<String, Object>> listarActivas()
            throws SQLException {

        List<Map<String, Object>> promociones = new ArrayList<>();

        String sql =
                "select id_promocion, nombre, descripcion, "
                + "tipo_descuento, valor_descuento "
                + "from promocion "
                + "where estado = 'ACTIVA' "
                + "and curdate() between fecha_inicio and fecha_fin "
                + "order by nombre";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> promocion = new HashMap<>();

                promocion.put("id", rs.getLong("id_promocion"));
                promocion.put("nombre", rs.getString("nombre"));
                promocion.put("descripcion", rs.getString("descripcion"));
                promocion.put("tipo", rs.getString("tipo_descuento"));
                promocion.put("valor", rs.getBigDecimal("valor_descuento"));

                promociones.add(promocion);
            }
        }

        return promociones;
    }

    // LISTAR TODAS LAS PROMOCIONES PARA ADMINISTRACIÓN
    public List<Map<String, Object>> listarTodas()
            throws SQLException {

        List<Map<String, Object>> promociones = new ArrayList<>();

        String sql =
                "select * from promocion "
                + "order by id_promocion desc";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> p = new HashMap<>();

                p.put("id", rs.getLong("id_promocion"));
                p.put("nombre", rs.getString("nombre"));
                p.put("descripcion", rs.getString("descripcion"));
                p.put("tipo", rs.getString("tipo_descuento"));
                p.put("valor", rs.getBigDecimal("valor_descuento"));
                p.put("fechaInicio", rs.getDate("fecha_inicio"));
                p.put("fechaFin", rs.getDate("fecha_fin"));
                p.put("estado", rs.getString("estado"));

                promociones.add(p);
            }
        }

        return promociones;
    }

    // BUSCAR PROMOCIÓN POR ID
    public Map<String, Object> buscarPorId(long id)
            throws SQLException {

        String sql =
                "select * from promocion where id_promocion = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Map<String, Object> p = new HashMap<>();

                    p.put("id", rs.getLong("id_promocion"));
                    p.put("nombre", rs.getString("nombre"));
                    p.put("descripcion", rs.getString("descripcion"));
                    p.put("tipo", rs.getString("tipo_descuento"));
                    p.put("valor", rs.getBigDecimal("valor_descuento"));
                    p.put("fechaInicio", rs.getDate("fecha_inicio"));
                    p.put("fechaFin", rs.getDate("fecha_fin"));
                    p.put("estado", rs.getString("estado"));

                    return p;
                }
            }
        }

        return null;
    }

    // REGISTRAR PROMOCIÓN
    public boolean insertar(
            String nombre,
            String descripcion,
            String tipo,
            BigDecimal valor,
            Date fechaInicio,
            Date fechaFin) throws SQLException {

        validar(nombre, tipo, valor, fechaInicio, fechaFin);

        String sql =
                "insert into promocion "
                + "(nombre, descripcion, tipo_descuento, "
                + "valor_descuento, fecha_inicio, fecha_fin) "
                + "values (?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, nombre.trim());
            ps.setString(2, descripcion);
            ps.setString(3, tipo);
            ps.setBigDecimal(4, valor);
            ps.setDate(5, fechaInicio);
            ps.setDate(6, fechaFin);

            return ps.executeUpdate() > 0;
        }
    }

    // ACTUALIZAR PROMOCIÓN
    public boolean actualizar(
            long id,
            String nombre,
            String descripcion,
            String tipo,
            BigDecimal valor,
            Date fechaInicio,
            Date fechaFin) throws SQLException {

        validar(nombre, tipo, valor, fechaInicio, fechaFin);

        String sql =
                "update promocion set nombre = ?, "
                + "descripcion = ?, tipo_descuento = ?, "
                + "valor_descuento = ?, fecha_inicio = ?, "
                + "fecha_fin = ? where id_promocion = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, nombre.trim());
            ps.setString(2, descripcion);
            ps.setString(3, tipo);
            ps.setBigDecimal(4, valor);
            ps.setDate(5, fechaInicio);
            ps.setDate(6, fechaFin);
            ps.setLong(7, id);

            return ps.executeUpdate() > 0;
        }
    }

    // CAMBIAR ESTADO
    public boolean cambiarEstado(long id, String estado)
            throws SQLException {

        if (!"ACTIVA".equals(estado)
                && !"INACTIVA".equals(estado)) {

            throw new IllegalArgumentException(
                    "Estado de promoción no válido");
        }

        String sql =
                "update promocion set estado = ? "
                + "where id_promocion = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setLong(2, id);

            return ps.executeUpdate() > 0;
        }
    }

    // VALIDACIONES
    private void validar(
            String nombre,
            String tipo,
            BigDecimal valor,
            Date fechaInicio,
            Date fechaFin) {

        if (nombre == null || nombre.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "El nombre es obligatorio");
        }

        if (!"PORCENTAJE".equals(tipo)
                && !"MONTO_FIJO".equals(tipo)) {
            throw new IllegalArgumentException(
                    "Tipo de descuento no válido");
        }

        if (valor == null
                || valor.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException(
                    "El descuento debe ser mayor que cero");
        }

        if ("PORCENTAJE".equals(tipo)
                && valor.compareTo(new BigDecimal("100")) > 0) {
            throw new IllegalArgumentException(
                    "El porcentaje no puede superar el 100%");
        }

        if (fechaInicio == null || fechaFin == null
                || fechaFin.before(fechaInicio)) {
            throw new IllegalArgumentException(
                    "Las fechas no son válidas");
        }
    }
}
