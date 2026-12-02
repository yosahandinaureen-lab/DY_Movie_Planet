
package controlador;

import dao.DashboardDAO;
import modelo.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    private final DashboardDAO dashboardDAO = new DashboardDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        if (usuario == null || usuario.getIdRol() != 2
                || !"ACTIVO".equals(usuario.getEstado())) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {
            request.setAttribute(
                    "totalPeliculas",
                    dashboardDAO.contarPeliculas()
            );

            request.setAttribute(
                    "totalFunciones",
                    dashboardDAO.contarFunciones()
            );

            request.setAttribute(
                    "totalUsuarios",
                    dashboardDAO.contarUsuarios()
            );

            request.setAttribute(
                    "totalCompras",
                    dashboardDAO.contarCompras()
            );

            request.setAttribute(
                    "ingresos",
                    dashboardDAO.obtenerIngresos()
            );

            request.getRequestDispatcher(
                    "/admin/dashboard.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar las estadísticas del administrador.",
                    e
            );
        }
    }
}
