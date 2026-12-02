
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
import java.time.LocalDate;
import java.util.List;

@WebServlet("/admin/peliculas")
public class AdminPeliculasServlet extends HttpServlet {

    private final PeliculaDAO peliculaDAO = new PeliculaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Pelicula> peliculas = peliculaDAO.listarTodas();

            request.setAttribute("peliculas", peliculas);

            request.getRequestDispatcher(
                    "/admin/peliculas.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar las películas.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String contexto = request.getContextPath();
        String accion = request.getParameter("accion");

        try {
            if ("registrar".equals(accion)) {

                Pelicula pelicula = obtenerDatosFormulario(request);

                peliculaDAO.insertar(pelicula);

                response.sendRedirect(
                        contexto + "/admin/peliculas?mensaje=registrada"
                );

            } else if ("actualizar".equals(accion)) {

                long id = Long.parseLong(
                        request.getParameter("idPelicula")
                );

                Pelicula pelicula = obtenerDatosFormulario(request);
                pelicula.setIdPelicula(id);

                boolean actualizado = peliculaDAO.actualizar(pelicula);

                response.sendRedirect(
                        contexto + "/admin/peliculas?mensaje="
                        + (actualizado ? "actualizada" : "noEncontrada")
                );

            } else if ("eliminar".equals(accion)) {

                long id = Long.parseLong(
                        request.getParameter("idPelicula")
                );

                boolean eliminado = peliculaDAO.eliminar(id);

                response.sendRedirect(
                        contexto + "/admin/peliculas?mensaje="
                        + (eliminado ? "eliminada" : "tieneFunciones")
                );

            } else {

                response.sendRedirect(
                        contexto + "/admin/peliculas?mensaje=accionInvalida"
                );
            }

        } catch (NumberFormatException | NullPointerException e) {

            response.sendRedirect(
                    contexto + "/admin/peliculas?mensaje=datosInvalidos"
            );

        } catch (IllegalArgumentException e) {

            response.sendRedirect(
                    contexto + "/admin/peliculas?mensaje=datosInvalidos"
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al realizar la operación de películas.", e
            );
        }
    }

    private Pelicula obtenerDatosFormulario(HttpServletRequest request) {

        Pelicula pelicula = new Pelicula();

        String titulo = request.getParameter("titulo");
        String sinopsis = request.getParameter("sinopsis");
        String duracion = request.getParameter("duracionMin");
        String clasificacion = request.getParameter("clasificacion");
        String idioma = request.getParameter("idiomaOriginal");
        String poster = request.getParameter("posterUrl");
        String trailer = request.getParameter("trailerUrl");
        String fecha = request.getParameter("fechaEstreno");
        String estado = request.getParameter("estado");

        if (titulo == null || titulo.trim().isEmpty()
                || duracion == null || duracion.trim().isEmpty()
                || clasificacion == null || clasificacion.trim().isEmpty()
                || estado == null || estado.trim().isEmpty()) {

            throw new IllegalArgumentException("Faltan datos obligatorios.");
        }

        int minutos = Integer.parseInt(duracion);

        if (minutos <= 0) {
            throw new IllegalArgumentException("Duración inválida.");
        }

        if (!estado.equals("EN_CARTELERA")
                && !estado.equals("PROXIMAMENTE")
                && !estado.equals("FINALIZADA")) {
            throw new IllegalArgumentException("Estado inválido.");
        }

        pelicula.setTitulo(titulo.trim());
        pelicula.setSinopsis(sinopsis);
        pelicula.setDuracionMin(minutos);
        pelicula.setClasificacion(clasificacion);
        pelicula.setIdiomaOriginal(idioma);
        pelicula.setPosterUrl(poster);
        pelicula.setTrailerUrl(trailer);
        pelicula.setEstado(estado);

        if (fecha != null && !fecha.trim().isEmpty()) {
            pelicula.setFechaEstreno(LocalDate.parse(fecha));
        }

        return pelicula;
    }
}
