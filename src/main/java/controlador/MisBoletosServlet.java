
package controlador;

import dao.BoletoDAO;
import modelo.Boleto;
import modelo.Usuario;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/misBoletos")
public class MisBoletosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        // 1. Verificar la sesión.
        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        // 2. Recuperar al usuario.
        Usuario usuario =
                (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        try {

            // 3. Consultar los boletos del cliente.
            BoletoDAO boletoDAO = new BoletoDAO();

            List<Boleto> boletos =
                    boletoDAO.listarPorUsuario(
                            usuario.getIdUsuario()
                    );

            // 4. Enviar los boletos a la página JSP.
            request.setAttribute("boletos", boletos);

            request.setAttribute(
                    "totalBoletos",
                    boletos.size()
            );

            // 5. Mostrar la página.
            request.getRequestDispatcher("/misBoletos.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            getServletContext().log(
                    "Error al consultar los boletos del usuario", e
            );

            request.setAttribute(
                    "error",
                    "No fue posible cargar tus boletos. "
                    + "Intenta nuevamente."
            );

            request.getRequestDispatcher("/misBoletos.jsp")
                    .forward(request, response);
        }
    }
}
