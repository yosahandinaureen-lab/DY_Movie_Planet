
package controlador;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import modelo.Usuario;

@WebFilter("/admin/*")
public class AdminFilter extends HttpFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig)
            throws ServletException {
        super.init(filterConfig);
    }

    @Override
    protected void doFilter(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        Usuario usuario =
                (Usuario) session.getAttribute("usuario");

        if (usuario == null
                || usuario.getIdRol() != 2
                || !"ACTIVO".equals(usuario.getEstado())) {

            session.invalidate();

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        chain.doFilter(request, response);
    }
}
