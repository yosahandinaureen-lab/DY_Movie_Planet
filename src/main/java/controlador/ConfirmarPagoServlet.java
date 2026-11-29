
package controlador;

import dao.CompraDAO;
import modelo.Usuario;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/confirmarPago")
public class ConfirmarPagoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        Object compraSesion = session.getAttribute("idCompra");

        if (compraSesion == null) {
            session.setAttribute(
                    "errorConfirmacion",
                    "No se encontró el número de compra en la sesión."
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");
            return;
        }

        try {

            long idCompra = Long.parseLong(compraSesion.toString());

            CompraDAO compraDAO = new CompraDAO();

            compraDAO.confirmarCompra(
                    idCompra,
                    usuario.getIdUsuario()
            );

            session.setAttribute("compraConfirmada", idCompra);
            session.removeAttribute("idCompra");
            session.removeAttribute("errorConfirmacion");

            response.sendRedirect(
                    request.getContextPath() + "/compraConfirmada.jsp");

        } catch (NumberFormatException e) {

            session.setAttribute(
                    "errorConfirmacion",
                    "El número de compra no es válido."
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");

        } catch (SQLException e) {

            getServletContext().log(
                    "ERROR AL CONFIRMAR COMPRA", e);

            session.setAttribute(
                    "errorConfirmacion",
                    "No se pudo confirmar la compra: " + e.getMessage()
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");

        } catch (Exception e) {

            getServletContext().log(
                    "ERROR INESPERADO AL CONFIRMAR COMPRA", e);

            session.setAttribute(
                    "errorConfirmacion",
                    "Ocurrió un error inesperado al procesar el pago."
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");
        }
    }
}

