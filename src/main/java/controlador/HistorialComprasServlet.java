
package controlador;

import dao.HistorialCompraDAO;
import modelo.Usuario;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/historialCompras")
public class HistorialComprasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario =
                (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        try {

            HistorialCompraDAO dao = new HistorialCompraDAO();

            List<Map<String, Object>> historial =
                    dao.listarPorUsuario(usuario.getIdUsuario());

            request.setAttribute("historial", historial);
            request.setAttribute("totalCompras", historial.size());

            request.getRequestDispatcher("/historialCompras.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            getServletContext().log(
                    "Error al consultar el historial de compras", e);

            request.setAttribute(
                    "error",
                    "No fue posible cargar tu historial de compras."
            );

            request.getRequestDispatcher("/historialCompras.jsp")
                    .forward(request, response);
        }
    }
}
