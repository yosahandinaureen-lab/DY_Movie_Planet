
package controlador;

import dao.FuncionDAO;
import modelo.Funcion;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/funciones")
public class FuncionesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("idPelicula");

        if (id == null || id.trim().isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/peliculas");
            return;
        }

        try {
            long idPelicula = Long.parseLong(id);

            FuncionDAO dao = new FuncionDAO();

            List<Funcion> funciones =
                    dao.listarPorPelicula(idPelicula);

            request.setAttribute("funciones", funciones);
            request.setAttribute("idPelicula", idPelicula);

            request.getRequestDispatcher("/funciones.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/peliculas");

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar las funciones.", e);
        }
    }
}
