
package controlador;

import dao.CarritoDAO;
import modelo.Usuario;
import modelo.DetalleCarrito;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/carrito")
public class CarritoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("usuario") == null) {

            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario =
                (Usuario) sesion.getAttribute("usuario");

        String idFuncionTexto =
                request.getParameter("idFuncion");

        if (idFuncionTexto == null
                || idFuncionTexto.trim().isEmpty()) {

            response.sendRedirect(contexto + "/peliculas");
            return;
        }

        try {

            long idFuncion = Long.parseLong(idFuncionTexto);

            if (idFuncion <= 0) {
                response.sendRedirect(contexto + "/peliculas");
                return;
            }

            CarritoDAO dao = new CarritoDAO();

            long idCarrito = dao.agregarReservaciones(
                    usuario.getIdUsuario(),
                    idFuncion
            );

            sesion.setAttribute("idCarrito", idCarrito);

            response.sendRedirect(contexto + "/carrito");

        } catch (NumberFormatException e) {

            sesion.setAttribute(
                    "mensajeCarrito",
                    "El identificador de la función no es válido.");

            response.sendRedirect(contexto + "/peliculas");

        } catch (SQLException e) {

            sesion.setAttribute(
                    "mensajeCarrito",
                    "No fue posible agregar las reservaciones: "
                    + e.getMessage());

            response.sendRedirect(contexto + "/peliculas");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("usuario") == null) {

            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario =
                (Usuario) sesion.getAttribute("usuario");

        try {

            CarritoDAO dao = new CarritoDAO();

            List<DetalleCarrito> detalles =
                    dao.listarDetalles(usuario.getIdUsuario());

            request.setAttribute("detallesCarrito", detalles);

            request.getRequestDispatcher("/carrito.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "No fue posible consultar el carrito.", e);
        }
    }
}

