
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

    private static final long ROL_CLIENTE = 1;
    private static final long ROL_ADMIN = 2;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        String contexto = request.getContextPath();

        if (correo == null || clave == null
                || correo.trim().isEmpty()
                || clave.isEmpty()) {

            response.sendRedirect(contexto + "/login.jsp?error=datos");
            return;
        }

        try {
            Usuario usuario = usuarioDAO.buscarPorCorreo(correo.trim());

            if (usuario == null) {
                response.sendRedirect(contexto + "/login.jsp?error=credenciales");
                return;
            }

            if (!"ACTIVO".equals(usuario.getEstado())) {
                response.sendRedirect(contexto + "/login.jsp?error=cuenta");
                return;
            }

            String hash = usuario.getClaveHash();

            if (hash == null || hash.trim().isEmpty()) {
                response.sendRedirect(contexto + "/login.jsp?error=credenciales");
                return;
            }

            boolean claveCorrecta;

            try {
                claveCorrecta = BCrypt.checkpw(clave, hash);
            } catch (IllegalArgumentException e) {
                claveCorrecta = false;
            }

            if (!claveCorrecta) {
                response.sendRedirect(contexto + "/login.jsp?error=credenciales");
                return;
            }

            long idRol = usuario.getIdRol();

            if (idRol != ROL_CLIENTE && idRol != ROL_ADMIN) {
                response.sendRedirect(contexto + "/login.jsp?error=rol");
                return;
            }

            // Renovar la sesión después de autenticar
            HttpSession anterior = request.getSession(false);

            if (anterior != null) {
                anterior.invalidate();
            }

            HttpSession sesion = request.getSession(true);

            sesion.setAttribute("usuario", usuario);
            sesion.setMaxInactiveInterval(30 * 60);

            // Redirección según el rol
            if (idRol == ROL_ADMIN) {
                response.sendRedirect(contexto + "/admin/dashboard");
            } else {
                response.sendRedirect(contexto + "/inicio.jsp");
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Error al consultar el usuario en la base de datos.", e
            );
        }
    }
}