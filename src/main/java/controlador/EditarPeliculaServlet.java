
package controlador;

import dao.PeliculaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Pelicula;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "EditarPeliculaServlet", urlPatterns = {"/admin/editarPelicula"})
public class EditarPeliculaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idTexto = request.getParameter("id");

        try {
            if (idTexto == null || idTexto.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath()
                        + "/admin/peliculas?mensaje=noEncontrada");
                return;
            }

            long id = Long.parseLong(idTexto);

            PeliculaDAO dao = new PeliculaDAO();
            Pelicula pelicula = dao.buscarPorId(id);

            if (pelicula == null) {
                response.sendRedirect(request.getContextPath()
                        + "/admin/peliculas?mensaje=noEncontrada");
                return;
            }

            request.setAttribute("pelicula", pelicula);

            request.getRequestDispatcher(
                    "/admin/editarPelicula.jsp"
            ).forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/admin/peliculas?mensaje=noEncontrada");

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar la película.", e
            );
        }
    }
}
