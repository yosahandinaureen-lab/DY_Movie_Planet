
package controlador;

import dao.UsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/usuarios")
public class AdminUsuariosServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String busqueda = request.getParameter("buscar");

            if (busqueda != null && !busqueda.trim().isEmpty()) {
                request.setAttribute(
                        "usuarios",
                        usuarioDAO.buscar(busqueda)
                );
            } else {
                request.setAttribute(
                        "usuarios",
                        usuarioDAO.listarTodos()
                );
            }

            request.setAttribute("busqueda", busqueda);

            request.getRequestDispatcher(
                    "/admin/usuarios.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar los usuarios.", e);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (!"cambiarEstado".equals(accion)) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios?error=accionInvalida");
            return;
        }

        try {
            long idUsuario = Long.parseLong(
                    request.getParameter("idUsuario")
            );

            String estado = request.getParameter("estado");

            boolean actualizado =
                    usuarioDAO.cambiarEstado(idUsuario, estado);

            String resultado = actualizado
                    ? "estadoActualizado"
                    : "noActualizado";

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios?mensaje=" + resultado);

        } catch (IllegalArgumentException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios?error=datosInvalidos");

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al cambiar el estado del usuario.", e);
        }
    }
}
