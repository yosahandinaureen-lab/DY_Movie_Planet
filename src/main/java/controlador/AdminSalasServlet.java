
package controlador;

import dao.SalaDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/admin/salas")
public class AdminSalasServlet extends HttpServlet {

    private SalaDAO salaDAO;

    private static final List<String> TIPOS_SALA =
            Arrays.asList("TRADICIONAL", "3D", "VIP", "IMAX");

    private static final List<String> ESTADOS =
            Arrays.asList("ACTIVA", "MANTENIMIENTO", "INACTIVA");

    @Override
    public void init() throws ServletException {
        salaDAO = new SalaDAO();
    }

    // MOSTRAR SALAS Y FORMULARIOS
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            if ("registrar".equals(accion)) {

                request.getRequestDispatcher(
                        "/admin/registrarSala.jsp")
                        .forward(request, response);

                return;
            }

            if ("editar".equals(accion)) {

                long idSala = Long.parseLong(
                        request.getParameter("id"));

                String[] sala = salaDAO.buscarPorId(idSala);

                if (sala == null) {
                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/salas?mensaje=noEncontrada");
                    return;
                }

                request.setAttribute("sala", sala);

                request.getRequestDispatcher(
                        "/admin/editarSala.jsp")
                        .forward(request, response);

                return;
            }

            List<String[]> salas = salaDAO.listarTodas();

            request.setAttribute("salas", salas);

            request.getRequestDispatcher(
                    "/admin/salas.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/salas?mensaje=datosInvalidos");

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al consultar las salas.", e);
        }
    }

    // REGISTRAR, ACTUALIZAR Y CAMBIAR ESTADO
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        try {

            if ("registrar".equals(accion)) {

                String nombre = obtenerNombre(request);
                int capacidad = obtenerCapacidad(request);
                String tipoSala = request.getParameter("tipoSala");

                validarTipo(tipoSala);

                boolean resultado = salaDAO.insertar(
                        nombre, capacidad, tipoSala);

                redirigir(response, request,
                        resultado ? "registrada" : "noRegistrada");

            } else if ("actualizar".equals(accion)) {

                long idSala = obtenerIdSala(request);
                String nombre = obtenerNombre(request);
                int capacidad = obtenerCapacidad(request);
                String tipoSala = request.getParameter("tipoSala");

                validarTipo(tipoSala);

                boolean resultado = salaDAO.actualizar(
                        idSala, nombre, capacidad, tipoSala);

                redirigir(response, request,
                        resultado ? "actualizada" : "noActualizada");

            } else if ("cambiarEstado".equals(accion)) {

                long idSala = obtenerIdSala(request);
                String estado = request.getParameter("estado");

                if (!ESTADOS.contains(estado)) {
                    throw new IllegalArgumentException(
                            "Estado inválido");
                }

                // No desactivar una sala con funciones futuras
                if (!"ACTIVA".equals(estado)
                        && salaDAO.tieneFuncionesFuturas(idSala)) {

                    redirigir(response, request,
                            "tieneFunciones");
                    return;
                }

                boolean resultado = salaDAO.cambiarEstado(
                        idSala, estado);

                redirigir(response, request,
                        resultado ? "estadoActualizado"
                                  : "noActualizado");

            } else {

                redirigir(response, request, "accionInvalida");
            }

        }  catch (IllegalArgumentException e) {

            redirigir(response, request, "datosInvalidos");

        } catch (SQLIntegrityConstraintViolationException e) {

            redirigir(response, request, "nombreDuplicado");

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al procesar la sala.", e);
        }
    }

    private String obtenerNombre(HttpServletRequest request) {

        String nombre = request.getParameter("nombre");

        if (nombre == null) {
            throw new IllegalArgumentException("Nombre obligatorio");
        }

        nombre = nombre.trim();

        if (nombre.isEmpty() || nombre.length() > 50) {
            throw new IllegalArgumentException("Nombre inválido");
        }

        return nombre;
    }

    private int obtenerCapacidad(HttpServletRequest request) {

        int capacidad = Integer.parseInt(
                request.getParameter("capacidad"));

        if (capacidad <= 0 || capacidad > 65535) {
            throw new IllegalArgumentException(
                    "Capacidad inválida");
        }

        return capacidad;
    }

    private long obtenerIdSala(HttpServletRequest request) {

        long id = Long.parseLong(
                request.getParameter("idSala"));

        if (id <= 0) {
            throw new IllegalArgumentException("ID inválido");
        }

        return id;
    }

    private void validarTipo(String tipoSala) {

        if (!TIPOS_SALA.contains(tipoSala)) {
            throw new IllegalArgumentException(
                    "Tipo de sala inválido");
        }
    }

    private void redirigir(HttpServletResponse response,
            HttpServletRequest request, String mensaje)
            throws IOException {

        response.sendRedirect(
                request.getContextPath()
                + "/admin/salas?mensaje=" + mensaje);
    }
}

