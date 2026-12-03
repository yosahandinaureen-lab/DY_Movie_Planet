
package controlador;

import dao.AsientoDAO;
import dao.SalaDAO;
import modelo.Asiento;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/asientos")
public class AdminAsientosServlet extends HttpServlet {

    private AsientoDAO asientoDAO;
    private SalaDAO salaDAO;

    @Override
    public void init() throws ServletException {
        asientoDAO = new AsientoDAO();
        salaDAO = new SalaDAO();
    }

    // ==========================================
    // MOSTRAR ASIENTOS DE UNA SALA
    // ==========================================

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String parametroId = request.getParameter("id");

            if (parametroId == null || parametroId.trim().isEmpty()) {
                response.sendRedirect(
                        request.getContextPath() + "/admin/salas");
                return;
            }

            long idSala = Long.parseLong(parametroId);

            if (idSala <= 0) {
                response.sendRedirect(
                        request.getContextPath() + "/admin/salas");
                return;
            }

            // Buscar información de la sala
            String[] sala = salaDAO.buscarPorId(idSala);

            if (sala == null) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/salas?mensaje=noEncontrada");
                return;
            }

            // Consultar asientos
            List<Asiento> asientos =
                    asientoDAO.listarPorSala(idSala);

            // Contar asientos
            int totalAsientos = asientoDAO.contarPorSala(idSala);

            request.setAttribute("sala", sala);
            request.setAttribute("asientos", asientos);
            request.setAttribute("totalAsientos", totalAsientos);

            request.getRequestDispatcher(
                    "/admin/asientos.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/salas?mensaje=datosInvalidos");

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al consultar los asientos.", e);
        }
    }

    // ==========================================
    // GENERAR ASIENTOS
    // ==========================================

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {

            String accion = request.getParameter("accion");

            if (!"generar".equals(accion)) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/salas?mensaje=accionInvalida");
                return;
            }

            long idSala = Long.parseLong(
                    request.getParameter("idSala"));

            int cantidadFilas = Integer.parseInt(
                    request.getParameter("cantidadFilas"));

            if (idSala <= 0 || cantidadFilas <= 0) {
                throw new IllegalArgumentException(
                        "Datos inválidos.");
            }

            // Verificar que la sala exista
            String[] sala = salaDAO.buscarPorId(idSala);

            if (sala == null) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/salas?mensaje=noEncontrada");
                return;
            }

            // Obtener capacidad registrada
            int capacidad = Integer.parseInt(sala[2]);

            // Comprobar si ya existen asientos
            int existentes = asientoDAO.contarPorSala(idSala);

            if (existentes > 0) {
                redirigir(request, response, idSala, "yaTieneAsientos");
                return;
            }

            if (cantidadFilas > capacidad || cantidadFilas > 26) {
                redirigir(request, response, idSala, "filasInvalidas");
                return;
            }

            // Generar asientos
            boolean resultado = asientoDAO.generarAsientos(
                    idSala, capacidad, cantidadFilas);

            redirigir(
                    request,
                    response,
                    idSala,
                    resultado ? "generados" : "noGenerados");

        } catch (IllegalArgumentException e) {

    response.sendRedirect(
            request.getContextPath()
            + "/admin/salas?mensaje=datosInvalidos");

} catch (SQLException e) {

    throw new ServletException(
            "Error al generar los asientos.", e);
}
    }

    // ==========================================
    // REDIRECCIONAR A LA SALA
    // ==========================================

    private void redirigir(
            HttpServletRequest request,
            HttpServletResponse response,
            long idSala,
            String mensaje) throws IOException {

        response.sendRedirect(
                request.getContextPath()
                + "/admin/asientos?id="
                + idSala
                + "&mensaje="
                + mensaje);
    }
}
