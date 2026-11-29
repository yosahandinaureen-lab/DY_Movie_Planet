
package controlador;

import dao.AsientoDAO;
import modelo.Asiento;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/asientos")
public class AsientosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        // Verificar que el cliente haya iniciado sesión.
        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        String idFuncionTexto = request.getParameter("idFuncion");

        if (idFuncionTexto == null
                || idFuncionTexto.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/peliculas");
            return;
        }

        try {
            long idFuncion = Long.parseLong(idFuncionTexto);

            if (idFuncion <= 0) {
                response.sendRedirect(
                        request.getContextPath() + "/peliculas");
                return;
            }

            AsientoDAO dao = new AsientoDAO();

            List<Asiento> asientos =
                    dao.listarPorFuncion(idFuncion);

            request.setAttribute("asientos", asientos);
            request.setAttribute("idFuncion", idFuncion);

            request.getRequestDispatcher("/asientos.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath() + "/peliculas");

        } catch (SQLException e) {

            throw new ServletException(
                    "No fue posible consultar los asientos.", e);
        }
    }
}
