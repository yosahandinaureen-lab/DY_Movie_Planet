
package controlador;

import dao.CompraDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet(name = "AdminComprasServlet", urlPatterns = {"/admin/compras"})
public class AdminComprasServlet extends HttpServlet {

    private final CompraDAO compraDAO = new CompraDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            // =====================================
            // CONSULTAR BOLETOS DE UNA COMPRA
            // =====================================
            if ("detalle".equals(accion)) {

                long idCompra = obtenerIdCompra(request, response);

                if (idCompra == -1) {
                    return;
                }

                List<Map<String, Object>> boletos =
                        compraDAO.listarBoletosPorCompra(idCompra);

                request.setAttribute("boletos", boletos);
                request.setAttribute("idCompra", idCompra);

                request.getRequestDispatcher(
                        "/admin/detalleCompra.jsp"
                ).forward(request, response);

                return;
            }

            // =====================================
            // CONSULTAR PAGOS DE UNA COMPRA
            // =====================================
            if ("pago".equals(accion)) {

                long idCompra = obtenerIdCompra(request, response);

                if (idCompra == -1) {
                    return;
                }

                List<Map<String, Object>> pagos =
                        compraDAO.listarPagosPorCompra(idCompra);

                request.setAttribute("pagos", pagos);
                request.setAttribute("idCompra", idCompra);

                request.getRequestDispatcher(
                        "/admin/detallePago.jsp"
                ).forward(request, response);

                return;
            }

            // =====================================
            // LISTAR TODAS LAS COMPRAS
            // =====================================
            List<Map<String, Object>> compras =
                    compraDAO.listarCompras();

            request.setAttribute("compras", compras);

            request.getRequestDispatcher(
                    "/admin/compras.jsp"
            ).forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "No fue posible consultar la información de las compras.",
                    e
            );
        }
    }

    // =====================================
    // VALIDAR Y OBTENER ID DE COMPRA
    // =====================================
    private long obtenerIdCompra(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String id = request.getParameter("id");

        if (id == null || id.trim().isEmpty()) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "No se proporcionó el número de compra."
            );

            return -1;
        }

        try {

            long idCompra = Long.parseLong(id);

            if (idCompra <= 0) {
                throw new NumberFormatException();
            }

            return idCompra;

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "El número de compra no es válido."
            );

            return -1;
        }
    }
}

