
package controlador;

import dao.PromocionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.Map;

@WebServlet("/admin/promociones")
public class AdminPromocionesServlet extends HttpServlet {

    private final PromocionDAO promocionDAO = new PromocionDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            if ("registrar".equals(accion)) {

                request.getRequestDispatcher(
                        "/admin/registrarPromocion.jsp"
                ).forward(request, response);

                return;
            }

            if ("editar".equals(accion)) {

                long id = Long.parseLong(
                        request.getParameter("id")
                );

                Map<String, Object> promocion =
                        promocionDAO.buscarPorId(id);

                if (promocion == null) {
                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/promociones?error=noEncontrada"
                    );
                    return;
                }

                request.setAttribute("promocion", promocion);

                request.getRequestDispatcher(
                        "/admin/editarPromocion.jsp"
                ).forward(request, response);

                return;
            }

            request.setAttribute(
                    "promociones",
                    promocionDAO.listarTodas()
            );

            request.getRequestDispatcher(
                    "/admin/promociones.jsp"
            ).forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/promociones?error=datosInvalidos"
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al consultar las promociones.", e
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        try {

            if ("registrar".equals(accion)) {

                String nombre = request.getParameter("nombre");
                String descripcion = request.getParameter("descripcion");
                String tipo = request.getParameter("tipoDescuento");

                BigDecimal valor = new BigDecimal(
                        request.getParameter("valorDescuento")
                );

                Date fechaInicio = convertirFecha(
                        request.getParameter("fechaInicio")
                );

                Date fechaFin = convertirFecha(
                        request.getParameter("fechaFin")
                );

                boolean registrado = promocionDAO.insertar(
                        nombre,
                        descripcion,
                        tipo,
                        valor,
                        fechaInicio,
                        fechaFin
                );

                redirigir(response, request,
                        registrado ? "registrada" : "noRegistrada");

                return;
            }

            if ("actualizar".equals(accion)) {

                long id = Long.parseLong(
                        request.getParameter("idPromocion")
                );

                String nombre = request.getParameter("nombre");
                String descripcion = request.getParameter("descripcion");
                String tipo = request.getParameter("tipoDescuento");

                BigDecimal valor = new BigDecimal(
                        request.getParameter("valorDescuento")
                );

                Date fechaInicio = convertirFecha(
                        request.getParameter("fechaInicio")
                );

                Date fechaFin = convertirFecha(
                        request.getParameter("fechaFin")
                );

                boolean actualizado = promocionDAO.actualizar(
                        id,
                        nombre,
                        descripcion,
                        tipo,
                        valor,
                        fechaInicio,
                        fechaFin
                );

                redirigir(response, request,
                        actualizado ? "actualizada" : "noActualizada");

                return;
            }

            if ("cambiarEstado".equals(accion)) {

                long id = Long.parseLong(
                        request.getParameter("idPromocion")
                );

                String estado = request.getParameter("estado");

                boolean actualizado =
                        promocionDAO.cambiarEstado(id, estado);

                redirigir(response, request,
                        actualizado ? "estadoActualizado" : "noActualizado");

                return;
            }

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/promociones?error=accionInvalida"
            );

        } catch (NumberFormatException
                | DateTimeParseException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/promociones?error=datosInvalidos"
            );

        } catch (IllegalArgumentException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/promociones?error=datosInvalidos"
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al procesar la promoción.", e
            );
        }
    }

    private Date convertirFecha(String fecha) {

        if (fecha == null || fecha.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "La fecha es obligatoria");
        }

        return Date.valueOf(LocalDate.parse(fecha));
    }

    private void redirigir(
            HttpServletResponse response,
            HttpServletRequest request,
            String mensaje) throws IOException {

        response.sendRedirect(
                request.getContextPath()
                + "/admin/promociones?mensaje=" + mensaje
        );
    }
}
