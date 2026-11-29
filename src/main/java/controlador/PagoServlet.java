
package controlador;

import dao.CarritoDAO;
import dao.CompraDAO;
import dao.PromocionDAO;
import modelo.Usuario;
import modelo.DetalleCarrito;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet("/pago")
public class PagoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        try {

            CarritoDAO carritoDAO = new CarritoDAO();

            List<DetalleCarrito> detalles =
                    carritoDAO.listarDetalles(usuario.getIdUsuario());

            if (detalles.isEmpty()) {

                sesion.setAttribute(
                        "mensajeCarrito",
                        "Tu carrito no tiene reservaciones vigentes."
                );

                response.sendRedirect(contexto + "/carrito");
                return;
            }

            PromocionDAO promocionDAO = new PromocionDAO();

            List<Map<String, Object>> promociones =
                    promocionDAO.listarActivas();

            request.setAttribute("detallesCarrito", detalles);
            request.setAttribute("promociones", promociones);

            String error = (String) sesion.getAttribute("errorPago");

            if (error != null) {
                request.setAttribute("error", error);
                sesion.removeAttribute("errorPago");
            }

            request.getRequestDispatcher("/pago.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "No fue posible consultar los datos del pago.",
                    e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect(contexto + "/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        String metodoPago = request.getParameter("metodoPago");
        String idPromocionTexto = request.getParameter("idPromocion");

        Long idPromocion = null;

        try {

            if (!"EFECTIVO".equals(metodoPago)
                    && !"TARJETA".equals(metodoPago)
                    && !"TRANSFERENCIA".equals(metodoPago)) {

                throw new IllegalArgumentException(
                        "Selecciona un método de pago válido."
                );
            }

            if (idPromocionTexto != null
                    && !idPromocionTexto.trim().isEmpty()) {

                idPromocion = Long.parseLong(idPromocionTexto);

                if (idPromocion <= 0) {
                    throw new IllegalArgumentException(
                            "La promoción seleccionada no es válida."
                    );
                }
            }

            CompraDAO compraDAO = new CompraDAO();

            long idCompra = compraDAO.crearCompraPendiente(
                    usuario.getIdUsuario(),
                    metodoPago,
                    idPromocion
            );

            sesion.setAttribute("idCompra", idCompra);

            response.sendRedirect(
                    contexto + "/pagoPendiente.jsp"
            );

        } catch (IllegalArgumentException e) {

            sesion.setAttribute("errorPago", e.getMessage());
            response.sendRedirect(contexto + "/pago");

        } catch (SQLException e) {

            e.printStackTrace();

            sesion.setAttribute(
                    "errorPago",
                    "No se pudo registrar la compra: " + e.getMessage()
            );

            response.sendRedirect(contexto + "/pago");
        }
    }
}
