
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

        System.out.println("========== CONFIRMAR PAGO ==========");
        System.out.println("SERVLET EJECUTADO");

        HttpSession session = request.getSession(false);

        if (session == null) {
            System.out.println("ERROR: SESION NO ENCONTRADA");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            System.out.println("ERROR: USUARIO NO ENCONTRADO");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Object compraSesion = session.getAttribute("idCompra");

        if (compraSesion == null) {
            System.out.println("ERROR: ID COMPRA NO ENCONTRADO");

            session.setAttribute(
                    "errorConfirmacion",
                    "No se encontró el número de compra."
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");
            return;
        }

        try {

            long idCompra = Long.parseLong(compraSesion.toString());

            System.out.println("ID COMPRA: " + idCompra);
            System.out.println("ID USUARIO: " + usuario.getIdUsuario());
            System.out.println("EJECUTANDO COMPRA DAO...");

            CompraDAO dao = new CompraDAO();

            dao.confirmarCompra(
                    idCompra,
                    usuario.getIdUsuario()
            );

            System.out.println("COMPRA CONFIRMADA");

            session.setAttribute("compraConfirmada", idCompra);
            session.removeAttribute("idCompra");

            response.sendRedirect(
                    request.getContextPath() + "/compraConfirmada.jsp");

        } catch (SQLException | NumberFormatException e) {

            e.printStackTrace();

            session.setAttribute(
                    "errorConfirmacion",
                    "Error al confirmar: " + e.getMessage()
            );

            response.sendRedirect(
                    request.getContextPath() + "/pagoPendiente.jsp");
        }
    }
}


