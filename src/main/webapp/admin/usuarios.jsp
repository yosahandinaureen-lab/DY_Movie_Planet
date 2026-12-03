<%-- 
    Document   : usuarios
    Created on : 2 dic 2026, 20:29:38
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario administrador = (Usuario) session.getAttribute("usuario");

    if (administrador == null || administrador.getIdRol() != 2
            || !"ACTIVO".equals(administrador.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Usuario> usuarios =
            (List<Usuario>) request.getAttribute("usuarios");

    String busqueda = (String) request.getAttribute("busqueda");
    String contexto = request.getContextPath();

    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");

    int total = usuarios != null ? usuarios.size() : 0;
    int activos = 0;
    int bloqueados = 0;
    int inactivos = 0;

    if (usuarios != null) {
        for (Usuario u : usuarios) {
            if ("ACTIVO".equals(u.getEstado())) {
                activos++;
            } else if ("BLOQUEADO".equals(u.getEstado())) {
                bloqueados++;
            } else {
                inactivos++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Usuarios | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #172033;
        }

        header {
            background: #07111f;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
            text-decoration: none;
        }

        .logo span {
            color: #777ff0;
        }

        header a.volver {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        main {
            max-width: 1200px;
            width: 92%;
            margin: 35px auto;
        }

        .encabezado {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        h1 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .subtitulo {
            color: #687386;
            font-size: 14px;
        }

        .resumen {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .tarjeta {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 5px 18px rgba(0,0,0,.05);
        }

        .tarjeta h2 {
            color: #4d55cc;
            font-size: 25px;
            margin-bottom: 7px;
        }

        .tarjeta p {
            color: #687386;
            font-size: 13px;
        }

        .busqueda {
            display: flex;
            gap: 10px;
            margin-bottom: 22px;
            flex-wrap: wrap;
        }

        .busqueda input {
            flex: 1;
            min-width: 200px;
            padding: 12px;
            border: 1px solid #dce0eb;
            border-radius: 8px;
            outline: none;
            font-size: 13px;
        }

        .busqueda input:focus {
            border-color: #4d55cc;
        }

        .boton {
            display: inline-block;
            padding: 12px 18px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            font-size: 13px;
        }

        .boton:hover {
            background: #373eaa;
        }

        .limpiar {
            display: inline-block;
            padding: 12px 17px;
            background: #e9ebf3;
            color: #172033;
            text-decoration: none;
            border-radius: 8px;
            font-size: 13px;
        }

        .limpiar:hover {
            background: #dfe2ec;
        }

        .tabla-contenedor {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 5px 18px rgba(0,0,0,.05);
            overflow-x: auto;
        }

        .tabla-contenedor h2 {
            font-size: 19px;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th {
            background: #f0f1ff;
            color: #343b82;
            text-align: left;
            padding: 14px;
            font-size: 13px;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #edf0f5;
            font-size: 13px;
            vertical-align: middle;
        }

        tr:hover td {
            background: #fafaff;
        }

        .estado {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .activo {
            background: #e5f8eb;
            color: #176b32;
        }

        .bloqueado {
            background: #ffe5e5;
            color: #b42318;
        }

        .inactivo {
            background: #e8eaf2;
            color: #687386;
        }

        .rol {
            color: #4d55cc;
            font-weight: bold;
        }

        .acciones {
            display: flex;
            gap: 7px;
            align-items: center;
            flex-wrap: wrap;
        }

        .acciones form {
            margin: 0;
        }

        .accion {
            border: none;
            padding: 9px 11px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
            font-size: 11px;
        }

        .activar {
            background: #e5f8eb;
            color: #176b32;
        }

        .activar:hover {
            background: #d0f0dc;
        }

        .bloquear {
            background: #ffe5e5;
            color: #b42318;
        }

        .bloquear:hover {
            background: #ffd0d0;
        }

        .inactivar {
            background: #e8eaf2;
            color: #4b5563;
        }

        .inactivar:hover {
            background: #dce0e9;
        }

        .mensaje {
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            background: #e5f5ec;
            color: #17643b;
        }

        .error {
            background: #ffe5e5;
            color: #a00000;
        }

        .vacio {
            text-align: center;
            color: #687386;
            padding: 35px;
        }

        .total {
            color: #687386;
            font-size: 13px;
            margin-bottom: 15px;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media(max-width: 650px) {
            .encabezado {
                align-items: flex-start;
            }

            h1 {
                font-size: 23px;
            }

            .resumen {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<header>

    <a href="<%= contexto %>/admin/dashboard" class="logo">
        DY <span>Movie Planet</span>
    </a>

    <a href="<%= contexto %>/admin/dashboard" class="volver">
        ← Volver al dashboard
    </a>

</header>

<main>

    <section class="encabezado">

        <div>
            <h1>Administración de usuarios</h1>

            <p class="subtitulo">
                Consulta y administra las cuentas registradas en DY Movie Planet.
            </p>
        </div>

    </section>

    <!-- RESUMEN -->

    <section class="resumen">

        <article class="tarjeta">
            <h2><%= total %></h2>
            <p>Usuarios encontrados</p>
        </article>

        <article class="tarjeta">
            <h2><%= activos %></h2>
            <p>Cuentas activas</p>
        </article>

        <article class="tarjeta">
            <h2><%= bloqueados + inactivos %></h2>
            <p>Cuentas bloqueadas o inactivas</p>
        </article>

    </section>

    <!-- LISTADO -->

    <section class="tabla-contenedor">

        <h2>Listado de usuarios</h2>

        <% if ("estadoActualizado".equals(mensaje)) { %>
            <div class="mensaje">
                El estado del usuario se actualizó correctamente.
            </div>
        <% } %>

        <% if ("noActualizado".equals(mensaje)) { %>
            <div class="mensaje error">
                No fue posible actualizar el usuario.
            </div>
        <% } %>

        <% if ("datosInvalidos".equals(error)) { %>
            <div class="mensaje error">
                Los datos proporcionados no son válidos.
            </div>
        <% } %>

        <% if ("accionInvalida".equals(error)) { %>
            <div class="mensaje error">
                La acción solicitada no es válida.
            </div>
        <% } %>

        <form class="busqueda"
              method="GET"
              action="<%= contexto %>/admin/usuarios">

            <input type="text"
                   name="buscar"
                   placeholder="Buscar por nombre o correo..."
                   value="<%= busqueda != null ? busqueda : "" %>">

            <button type="submit" class="boton">
                Buscar
            </button>

            <a href="<%= contexto %>/admin/usuarios"
               class="limpiar">
                Limpiar
            </a>

        </form>

        <p class="total">
            Usuarios encontrados:
            <strong><%= total %></strong>
        </p>

        <table>

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Correo</th>
                    <th>Teléfono</th>
                    <th>Rol</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

            <% if (usuarios != null && !usuarios.isEmpty()) { %>

                <% for (Usuario u : usuarios) { %>

                    <tr>

                        <td><%= u.getIdUsuario() %></td>

                        <td>
                            <strong><%= u.getNombre() %></strong>
                        </td>

                        <td><%= u.getCorreo() %></td>

                        <td>
                            <%= u.getTelefono() != null
                                    ? u.getTelefono() : "No registrado" %>
                        </td>

                        <td class="rol">
                            <%= u.getIdRol() == 2 ? "ADMIN" : "CLIENTE" %>
                        </td>

                        <td>

                            <span class="estado <%= 
                                "ACTIVO".equals(u.getEstado())
                                    ? "activo"
                                    : "BLOQUEADO".equals(u.getEstado())
                                        ? "bloqueado" : "inactivo"
                            %>">
                                <%= u.getEstado() %>
                            </span>

                        </td>

                        <td>

                            <div class="acciones">

                                <%-- Las cuentas ADMIN no se modifican desde aquí --%>
                                <% if (u.getIdRol() != 2) { %>

                                    <% if (!"ACTIVO".equals(u.getEstado())) { %>

                                        <form method="POST"
                                              action="<%= contexto %>/admin/usuarios">

                                            <input type="hidden"
                                                   name="accion"
                                                   value="cambiarEstado">

                                            <input type="hidden"
                                                   name="idUsuario"
                                                   value="<%= u.getIdUsuario() %>">

                                            <input type="hidden"
                                                   name="estado"
                                                   value="ACTIVO">

                                            <button type="submit"
                                                    class="accion activar">
                                                Activar
                                            </button>

                                        </form>

                                    <% } %>

                                    <% if (!"BLOQUEADO".equals(u.getEstado())) { %>

                                        <form method="POST"
                                              action="<%= contexto %>/admin/usuarios">

                                            <input type="hidden"
                                                   name="accion"
                                                   value="cambiarEstado">

                                            <input type="hidden"
                                                   name="idUsuario"
                                                   value="<%= u.getIdUsuario() %>">

                                            <input type="hidden"
                                                   name="estado"
                                                   value="BLOQUEADO">

                                            <button type="submit"
                                                    class="accion bloquear">
                                                Bloquear
                                            </button>

                                        </form>

                                    <% } %>

                                    <% if (!"INACTIVO".equals(u.getEstado())) { %>

                                        <form method="POST"
                                              action="<%= contexto %>/admin/usuarios">

                                            <input type="hidden"
                                                   name="accion"
                                                   value="cambiarEstado">

                                            <input type="hidden"
                                                   name="idUsuario"
                                                   value="<%= u.getIdUsuario() %>">

                                            <input type="hidden"
                                                   name="estado"
                                                   value="INACTIVO">

                                            <button type="submit"
                                                    class="accion inactivar">
                                                Inactivar
                                            </button>

                                        </form>

                                    <% } %>

                                <% } else { %>

                                    <span class="rol">Administrador</span>

                                <% } %>

                            </div>

                        </td>

                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="7" class="vacio">
                        No se encontraron usuarios registrados.
                    </td>
                </tr>

            <% } %>

            </tbody>

        </table>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración de películas
</footer>

</body>
</html>

