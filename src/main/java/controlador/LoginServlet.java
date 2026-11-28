
package controlador;

import dao.UsuarioDAO;
import modelo.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        String rutaLogin = request.getContextPath() + "/login.jsp";

        if (correo == null || clave == null
                || correo.trim().isEmpty()
                || clave.isEmpty()) {

            response.sendRedirect(rutaLogin + "?error=datos");
            return;
        }

        try {

            Usuario usuario = usuarioDAO.buscarPorCorreo(correo.trim());

            if (usuario == null) {
                response.sendRedirect(rutaLogin + "?error=credenciales");
                return;
            }

            if (!"ACTIVO".equals(usuario.getEstado())) {
                response.sendRedirect(rutaLogin + "?error=cuenta");
                return;
            }

            boolean claveCorrecta = BCrypt.checkpw(
                    clave,
                    usuario.getClaveHash()
            );

            if (!claveCorrecta) {
                response.sendRedirect(rutaLogin + "?error=credenciales");
                return;
            }

            HttpSession sesion = request.getSession(true);

            sesion.setAttribute("usuario", usuario);
            sesion.setMaxInactiveInterval(30 * 60);

            response.sendRedirect(
                    request.getContextPath() + "/inicio.jsp"
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al consultar el usuario en la base de datos.", e
            );
        }
    }
}
