
package controlador;

import dao.PeliculaDAO;
import modelo.Pelicula;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/peliculas")
public class PeliculasServlet extends HttpServlet {

    private final PeliculaDAO peliculaDAO = new PeliculaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Pelicula> peliculas =
                    peliculaDAO.listarPeliculas();

            request.setAttribute("peliculas", peliculas);

            request.getRequestDispatcher("/peliculas.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar las películas.", e);
        }
    }
}
