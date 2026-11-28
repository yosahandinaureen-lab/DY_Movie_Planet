package controlador;

import conexion.Conexion;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/registro")
public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        String clave = request.getParameter("clave");
        String confirmar = request.getParameter("confirmar");

        String rutaRegistro =
                request.getContextPath() + "/registro.jsp";

        if (nombre == null || correo == null
                || clave == null || confirmar == null
                || nombre.trim().isEmpty()
                || correo.trim().isEmpty()
                || clave.isEmpty()
                || confirmar.isEmpty()) {

            response.sendRedirect(rutaRegistro + "?error=datos");
            return;
        }

        nombre = nombre.trim();
        correo = correo.trim().toLowerCase();

        if (!clave.equals(confirmar) || clave.length() < 8) {
            response.sendRedirect(rutaRegistro + "?error=datos");
            return;
        }

        try (Connection conexion = Conexion.getConexion()) {

            // Verificar si el correo ya está registrado
            String consultaCorreo =
                    "select id_usuario from usuario where correo = ?";

            try (PreparedStatement ps =
                    conexion.prepareStatement(consultaCorreo)) {

                ps.setString(1, correo);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        response.sendRedirect(
                                rutaRegistro + "?error=correo");
                        return;
                    }
                }
            }

            // Cifrar la contraseña con BCrypt
            String claveHash = BCrypt.hashpw(
                    clave,
                    BCrypt.gensalt(10)
            );

            // Insertar usuario con el rol CLIENTE
        String sql =
        "insert into usuario ("
        + "id_rol, "
        + "nombre, "
        + "correo, "
        + "clave_hash, "
        + "telefono, "
        + "estado"
        + ") "
        + "select "
        + "id_rol, "
        + "?, "
        + "?, "
        + "?, "
        + "?, "
        + "'ACTIVO' "
        + "from rol "
        + "where nombre = 'CLIENTE'";


            try (PreparedStatement ps =
                    conexion.prepareStatement(sql)) {

                ps.setString(1, nombre);
                ps.setString(2, correo);
                ps.setString(3, claveHash);

                if (telefono == null || telefono.trim().isEmpty()) {
                    ps.setNull(4, java.sql.Types.VARCHAR);
                } else {
                    ps.setString(4, telefono.trim());
                }

                int filas = ps.executeUpdate();

                if (filas == 0) {
                    throw new ServletException(
                            "No existe el rol CLIENTE en la tabla rol.");
                }
            }

            response.sendRedirect(
                    rutaRegistro + "?mensaje=creado");

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                response.sendRedirect(
                        rutaRegistro + "?error=correo");
                return;
            }

            throw new ServletException(
                    "Error al registrar el usuario.", e);
        }
    }
}

