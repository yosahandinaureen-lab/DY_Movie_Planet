
package controlador;

import dao.FuncionDAO;
import dao.PeliculaDAO;
import dao.SalaDAO;
import modelo.Funcion;
import modelo.Pelicula;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet("/admin/funciones")
public class AdminFuncionesServlet extends HttpServlet {

    private FuncionDAO funcionDAO;
    private PeliculaDAO peliculaDAO;
    private SalaDAO salaDAO;

    @Override
    public void init() throws ServletException {

        funcionDAO = new FuncionDAO();
        peliculaDAO = new PeliculaDAO();
        salaDAO = new SalaDAO();
    }

    // MOSTRAR FUNCIONES Y FORMULARIOS
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        try {

            // ABRIR FORMULARIO PARA REGISTRAR
            if ("registrar".equals(accion)) {

                cargarCatalogos(request);

                request.getRequestDispatcher(
                        "/admin/registrarFuncion.jsp")
                        .forward(request, response);

                return;
            }

            // ABRIR FORMULARIO PARA EDITAR
            if ("editar".equals(accion)) {

                long idFuncion = Long.parseLong(
                        request.getParameter("id"));

                Funcion funcion = funcionDAO.buscarPorId(idFuncion);

                if (funcion == null) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/funciones?mensaje=noEncontrada");

                    return;
                }

                cargarCatalogos(request);

                request.setAttribute("funcion", funcion);

                request.getRequestDispatcher(
                        "/admin/editarFuncion.jsp")
                        .forward(request, response);

                return;
            }

            // LISTAR TODAS LAS FUNCIONES
            request.setAttribute(
                    "funciones", funcionDAO.listarTodas());

            request.getRequestDispatcher(
                    "/admin/funciones.jsp")
                    .forward(request, response);

        } catch (IllegalArgumentException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/funciones?mensaje=datosInvalidos");

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al consultar las funciones.", e);
        }
    }

    // REGISTRAR, ACTUALIZAR Y CANCELAR
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        try {

            // REGISTRAR
            if ("registrar".equals(accion)) {

                Funcion funcion = obtenerFuncion(request);

                funcion.setEstado("PROGRAMADA");

                // BUSCAR PELICULA
                Pelicula pelicula = peliculaDAO.buscarPorId(
                        funcion.getIdPelicula());

                if (pelicula == null) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/funciones?mensaje=peliculaNoEncontrada");

                    return;
                }

                // VALIDAR CONFLICTO DE HORARIO
                boolean conflicto =
                        funcionDAO.existeConflictoHorario(
                                funcion.getIdSala(),
                                funcion.getFechaFuncion(),
                                funcion.getHoraFuncion(),
                                pelicula.getDuracionMin(),
                                0
                        );

                if (conflicto) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/funciones?mensaje=conflictoHorario");

                    return;
                }

                // GUARDAR FUNCION
                funcionDAO.insertar(funcion);

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/funciones?mensaje=registrada");

            // ACTUALIZAR
            } else if ("actualizar".equals(accion)) {

                Funcion funcion = obtenerFuncion(request);

                funcion.setIdFuncion(
                        Long.parseLong(
                                request.getParameter("idFuncion")));

                // BUSCAR PELICULA
                Pelicula pelicula = peliculaDAO.buscarPorId(
                        funcion.getIdPelicula());

                if (pelicula == null) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/funciones?mensaje=peliculaNoEncontrada");

                    return;
                }

                // VALIDAR CONFLICTO SI LA FUNCION ESTA PROGRAMADA
                if ("PROGRAMADA".equals(funcion.getEstado())) {

                    boolean conflicto =
                            funcionDAO.existeConflictoHorario(
                                    funcion.getIdSala(),
                                    funcion.getFechaFuncion(),
                                    funcion.getHoraFuncion(),
                                    pelicula.getDuracionMin(),
                                    funcion.getIdFuncion()
                            );

                    if (conflicto) {

                        response.sendRedirect(
                                request.getContextPath()
                                + "/admin/funciones?mensaje=conflictoHorario");

                        return;
                    }
                }

                // GUARDAR CAMBIOS
                funcionDAO.actualizar(funcion);

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/funciones?mensaje=actualizada");

            // CANCELAR
            } else if ("cancelar".equals(accion)) {

                long idFuncion = Long.parseLong(
                        request.getParameter("idFuncion"));

                boolean resultado =
                        funcionDAO.cancelar(idFuncion);

                String mensaje = resultado
                        ? "cancelada"
                        : "noCancelada";

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/funciones?mensaje=" + mensaje);

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/funciones?mensaje=accionInvalida");
            }

        } catch (IllegalArgumentException | NullPointerException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/funciones?mensaje=datosInvalidos");

        } catch (SQLException e) {

            throw new ServletException(
                    "Error al guardar la función.", e);
        }
    }

    // OBTENER DATOS DEL FORMULARIO
    private Funcion obtenerFuncion(HttpServletRequest request) {

        Funcion funcion = new Funcion();

        long idPelicula = Long.parseLong(
                request.getParameter("idPelicula"));

        long idSala = Long.parseLong(
                request.getParameter("idSala"));

        LocalDate fecha = LocalDate.parse(
                request.getParameter("fechaFuncion"));

        LocalTime hora = LocalTime.parse(
                request.getParameter("horaFuncion"));

        BigDecimal precio = new BigDecimal(
                request.getParameter("precio"));

        String estado = request.getParameter("estado");

        if (idPelicula <= 0 || idSala <= 0) {
            throw new IllegalArgumentException(
                    "Película o sala inválida");
        }

        if (precio.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException(
                    "El precio debe ser mayor que cero");
        }

        if (!"PROGRAMADA".equals(estado)
                && !"CANCELADA".equals(estado)
                && !"FINALIZADA".equals(estado)) {

            throw new IllegalArgumentException(
                    "Estado inválido");
        }

        funcion.setIdPelicula(idPelicula);
        funcion.setIdSala(idSala);
        funcion.setFechaFuncion(fecha);
        funcion.setHoraFuncion(hora);
        funcion.setPrecio(precio);
        funcion.setEstado(estado);

        return funcion;
    }

    // CARGAR PELICULAS Y SALAS
    private void cargarCatalogos(HttpServletRequest request)
            throws SQLException {

        request.setAttribute(
                "peliculas",
                peliculaDAO.listarParaFunciones());

        request.setAttribute(
                "salas",
                salaDAO.listarSalasActivas());
    }
}

