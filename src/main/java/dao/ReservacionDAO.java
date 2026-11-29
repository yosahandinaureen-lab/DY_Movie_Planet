
package dao;

import conexion.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class ReservacionDAO {

    public void crearReservaciones(long idUsuario,
                                   long idFuncion,
                                   List<Long> idsAsientos)
            throws SQLException {

        if (idUsuario <= 0 || idFuncion <= 0
                || idsAsientos == null || idsAsientos.isEmpty()) {
            throw new SQLException(
                    "Los datos de la reservación no son válidos.");
        }

        Set<Long> conjunto = new HashSet<>(idsAsientos);

        if (conjunto.size() != idsAsientos.size()) {
            throw new SQLException(
                    "La selección contiene asientos repetidos.");
        }

        List<Long> asientosOrdenados =
                new ArrayList<>(conjunto);

        Collections.sort(asientosOrdenados);

        String sqlFuncion =
                "select id_sala "
                + "from funcion "
                + "where id_funcion = ? "
                + "and estado = 'PROGRAMADA' "
                + "and (fecha_funcion > curdate() "
                + "or (fecha_funcion = curdate() "
                + "and hora_funcion > curtime())) "
                + "for update";

        String sqlAsiento =
                "select id_asiento "
                + "from asiento "
                + "where id_asiento = ? "
                + "and id_sala = ? "
                + "and estado = 'DISPONIBLE' "
                + "for update";

        String sqlBoleto =
                "select count(*) "
                + "from boleto "
                + "where id_asiento = ? "
                + "and id_funcion = ? "
                + "and estado in ('RESERVADO', 'PAGADO')";

        String sqlReservacion =
                "select count(*) "
                + "from reservacion "
                + "where id_asiento = ? "
                + "and id_funcion = ? "
                + "and estado in ('ACTIVA', 'CONFIRMADA') "
                + "and fecha_vencimiento > now()";

        String sqlInsertar =
                "insert into reservacion "
                + "(id_usuario, id_funcion, id_asiento, "
                + "fecha_vencimiento, estado) "
                + "values (?, ?, ?, "
                + "date_add(now(), interval 10 minute), 'ACTIVA')";

        try (Connection conexion = Conexion.getConexion()) {

            conexion.setAutoCommit(false);

            try {

                long idSala;

                // Comprobar que la función siga vigente.
                try (PreparedStatement ps =
                             conexion.prepareStatement(sqlFuncion)) {

                    ps.setLong(1, idFuncion);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                    "La función ya no está disponible.");
                        }

                        idSala = rs.getLong("id_sala");
                    }
                }

                // Verificar y bloquear todos los asientos.
                for (Long idAsiento : asientosOrdenados) {

                    try (PreparedStatement ps =
                                 conexion.prepareStatement(sqlAsiento)) {

                        ps.setLong(1, idAsiento);
                        ps.setLong(2, idSala);

                        try (ResultSet rs = ps.executeQuery()) {

                            if (!rs.next()) {
                                throw new SQLException(
                                        "Un asiento no pertenece a esta sala "
                                        + "o está inactivo.");
                            }
                        }
                    }

                    // Verificar boletos existentes.
                    try (PreparedStatement ps =
                                 conexion.prepareStatement(sqlBoleto)) {

                        ps.setLong(1, idAsiento);
                        ps.setLong(2, idFuncion);

                        try (ResultSet rs = ps.executeQuery()) {
                            rs.next();

                            if (rs.getInt(1) > 0) {
                                throw new SQLException(
                                        "El asiento " + idAsiento
                                        + " ya tiene un boleto.");
                            }
                        }
                    }

                    // Verificar reservaciones vigentes.
                    try (PreparedStatement ps =
                                 conexion.prepareStatement(sqlReservacion)) {

                        ps.setLong(1, idAsiento);
                        ps.setLong(2, idFuncion);

                        try (ResultSet rs = ps.executeQuery()) {
                            rs.next();

                            if (rs.getInt(1) > 0) {
                                throw new SQLException(
                                        "El asiento " + idAsiento
                                        + " ya está reservado.");
                            }
                        }
                    }
                }

                // Insertar las reservaciones.
                try (PreparedStatement ps =
                             conexion.prepareStatement(sqlInsertar)) {

                    for (Long idAsiento : asientosOrdenados) {

                        ps.setLong(1, idUsuario);
                        ps.setLong(2, idFuncion);
                        ps.setLong(3, idAsiento);

                        ps.executeUpdate();
                    }
                }

                conexion.commit();

            } catch (SQLException | RuntimeException e) {

                conexion.rollback();
                throw e;

            } finally {
                conexion.setAutoCommit(true);
            }
        }
    }
}


