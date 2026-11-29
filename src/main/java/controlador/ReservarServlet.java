
package controlador;

import dao.ReservacionDAO;
import dao.CarritoDAO;
import modelo.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/reservar")
public class ReservarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();
        HttpSession sesion = request.getSession(false);

        // Verificar que el usuario haya iniciado sesión.
        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        String idFuncionTexto = request.getParameter("idFuncion");
        String[] idsSeleccionados = request.getParameterValues("asientos");

        // Validar los datos recibidos.
        if (idFuncionTexto == null
                || idsSeleccionados == null
                || idsSeleccionados.length == 0) {

            sesion.setAttribute(
                    "mensajeReserva",
                    "Selecciona al menos un asiento."
            );

            response.sendRedirect(contexto + "/peliculas");
            return;
        }

        long idFuncion;

        try {
            idFuncion = Long.parseLong(idFuncionTexto);

            if (idFuncion <= 0) {
                throw new NumberFormatException();
            }

            List<Long> idsAsientos = new ArrayList<>();

            for (String id : idsSeleccionados) {
                long idAsiento = Long.parseLong(id);

                if (idAsiento <= 0 || idsAsientos.contains(idAsiento)) {
                    throw new NumberFormatException();
                }

                idsAsientos.add(idAsiento);
            }

            // 1. Crear las reservaciones de los asientos.
            ReservacionDAO reservacionDAO = new ReservacionDAO();

            reservacionDAO.crearReservaciones(
                    usuario.getIdUsuario(),
                    idFuncion,
                    idsAsientos
            );

            // 2. Agregar las reservaciones al carrito.
            CarritoDAO carritoDAO = new CarritoDAO();

            long idCarrito = carritoDAO.agregarReservaciones(
                    usuario.getIdUsuario(),
                    idFuncion
            );

            // 3. Guardar información en la sesión.
            sesion.setAttribute("idCarrito", idCarrito);
            sesion.setAttribute("reservaFuncion", idFuncion);

            sesion.setAttribute(
                    "mensajeCarrito",
                    "¡Reservación realizada correctamente! "
                    + "Tienes 10 minutos para completar tu compra."
            );

            // 4. Redirigir al carrito.
            response.sendRedirect(contexto + "/carrito");

        } catch (NumberFormatException e) {

            sesion.setAttribute(
                    "mensajeReserva",
                    "Los datos de la función o de los asientos no son válidos."
            );

            response.sendRedirect(contexto + "/peliculas");

        } catch (SQLException e) {

            e.printStackTrace();

            sesion.setAttribute(
                    "mensajeReserva",
                    "No se pudo completar la reservación: " + e.getMessage()
            );

            try {
                if (idFuncionTexto != null) {
                    long funcion = Long.parseLong(idFuncionTexto);

                    response.sendRedirect(
                            contexto + "/asientos?idFuncion=" + funcion
                    );
                } else {
                    response.sendRedirect(contexto + "/peliculas");
                }

            } catch (NumberFormatException ex) {
                response.sendRedirect(contexto + "/peliculas");
            }
        }
    }
}

