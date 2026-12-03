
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

    // ==========================================
    // LISTAR ASIENTOS POR FUNCION
    // METODO ORIGINAL: SE CONSERVA
    // ==========================================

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

                    asiento.setIdAsiento(rs.getLong("id_asiento"));
                    asiento.setIdSala(rs.getLong("id_sala"));
                    asiento.setFila(rs.getString("fila"));
                    asiento.setNumero(rs.getInt("numero"));
                    asiento.setTipo(rs.getString("tipo"));
                    asiento.setDisponibilidad(
                            rs.getString("disponibilidad"));

                    asientos.add(asiento);
                }
            }
        }

        return asientos;
    }

    // ==========================================
    // LISTAR ASIENTOS POR SALA
    // PARA ADMINISTRACION
    // ==========================================

    public List<Asiento> listarPorSala(long idSala)
            throws SQLException {

        List<Asiento> asientos = new ArrayList<>();

        String sql =
                "select id_asiento, id_sala, fila, numero, "
                + "tipo, estado "
                + "from asiento "
                + "where id_sala = ? "
                + "order by fila, numero";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSala);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Asiento asiento = new Asiento();

                    asiento.setIdAsiento(rs.getLong("id_asiento"));
                    asiento.setIdSala(rs.getLong("id_sala"));
                    asiento.setFila(rs.getString("fila"));
                    asiento.setNumero(rs.getInt("numero"));
                    asiento.setTipo(rs.getString("tipo"));
                    asiento.setDisponibilidad(rs.getString("estado"));

                    asientos.add(asiento);
                }
            }
        }

        return asientos;
    }

    // ==========================================
    // CONTAR ASIENTOS DE UNA SALA
    // ==========================================

    public int contarPorSala(long idSala)
            throws SQLException {

        String sql =
                "select count(*) from asiento where id_sala = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setLong(1, idSala);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        return 0;
    }

    // ==========================================
    // GENERAR ASIENTOS AUTOMATICAMENTE
    // DISTRIBUYE LA CAPACIDAD ENTRE LAS FILAS
    // ==========================================

    public boolean generarAsientos(
            long idSala, int capacidad, int cantidadFilas)
            throws SQLException {

        if (idSala <= 0 || capacidad <= 0
                || cantidadFilas <= 0
                || cantidadFilas > 26
                || cantidadFilas > capacidad) {

            throw new IllegalArgumentException(
                    "La distribución de asientos no es válida.");
        }

        String sqlConteo =
                "select count(*) from asiento where id_sala = ?";

        String sqlInsertar =
                "insert into asiento "
                + "(id_sala, fila, numero, tipo, estado) "
                + "values (?, ?, ?, 'NORMAL', 'DISPONIBLE')";

        try (Connection conexion = Conexion.getConexion()) {

            conexion.setAutoCommit(false);

            try {

                // Comprobar si la sala ya tiene asientos
                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlConteo)) {

                    ps.setLong(1, idSala);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next() && rs.getInt(1) > 0) {
                            conexion.rollback();
                            return false;
                        }
                    }
                }

                int asientosPorFila = capacidad / cantidadFilas;
                int sobrantes = capacidad % cantidadFilas;

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlInsertar)) {

                    for (int i = 0; i < cantidadFilas; i++) {

                        String fila = String.valueOf((char) ('A' + i));

                        int cantidadFila = asientosPorFila;

                        if (i < sobrantes) {
                            cantidadFila++;
                        }

                        for (int numero = 1;
                                numero <= cantidadFila;
                                numero++) {

                            ps.setLong(1, idSala);
                            ps.setString(2, fila);
                            ps.setInt(3, numero);

                            ps.addBatch();
                        }
                    }

                    ps.executeBatch();
                }

                conexion.commit();
                return true;

            } catch (SQLException | RuntimeException e) {

                conexion.rollback();
                throw e;

            } finally {
                conexion.setAutoCommit(true);
            }
        }
    }

    // ==========================================
    // ACTUALIZAR TIPO Y ESTADO DEL ASIENTO
    // ==========================================

    public boolean actualizarTipoYEstado(
            long idAsiento, String tipo, String estado)
            throws SQLException {

        String sql =
                "update asiento "
                + "set tipo = ?, estado = ? "
                + "where id_asiento = ?";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, tipo);
            ps.setString(2, estado);
            ps.setLong(3, idAsiento);

            return ps.executeUpdate() > 0;
        }
    }
}
