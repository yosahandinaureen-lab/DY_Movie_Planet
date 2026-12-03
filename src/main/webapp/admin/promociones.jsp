<%-- 
    Document   : promociones
    Created on : 2 dic 2026, 20:37:01
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2
            || !"ACTIVO".equals(usuario.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Map<String, Object>> promociones =
            (List<Map<String, Object>>) request.getAttribute("promociones");

    String contexto = request.getContextPath();
    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");

    int total = promociones != null ? promociones.size() : 0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Promociones | DY Movie Planet</title>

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

        .resumen {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .tarjeta {
            background: white;
            padding: 22px;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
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
            min-width: 950px;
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

        .activa {
            background: #e5f8eb;
            color: #176b32;
        }

        .inactiva {
            background: #ffe5e5;
            color: #b42318;
        }

        .acciones {
            display: flex;
            gap: 7px;
            align-items: center;
        }

        .acciones form {
            margin: 0;
        }

        .editar {
            background: #e8eaff;
            color: #343b82;
            border: none;
            padding: 9px 11px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            font-size: 12px;
        }

        .editar:hover {
            background: #d9dcff;
        }

        .eliminar {
            background: #ffe5e5;
            color: #b42318;
            border: none;
            padding: 9px 11px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
        }

        .eliminar:hover {
            background: #ffd0d0;
        }

        .activar {
            background: #e5f8eb;
            color: #176b32;
            border: none;
            padding: 9px 11px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
        }

        .activar:hover {
            background: #d0f0dc;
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
            <h1>Administración de promociones</h1>

            <p class="subtitulo">
                Consulta, registra y administra los descuentos del cine.
            </p>
        </div>

        <a href="<%= contexto %>/admin/promociones?accion=registrar"
           class="boton">
            + Nueva promoción
        </a>

    </section>

    <%
        int activas = 0;
        int inactivas = 0;

        if (promociones != null) {
            for (Map<String, Object> p : promociones) {
                if ("ACTIVA".equals(p.get("estado"))) {
                    activas++;
                } else {
                    inactivas++;
                }
            }
        }
    %>

    <section class="resumen">

        <article class="tarjeta">
            <h2><%= total %></h2>
            <p>Promociones registradas</p>
        </article>

        <article class="tarjeta">
            <h2><%= activas %></h2>
            <p>Promociones activas</p>
        </article>

        <article class="tarjeta">
            <h2><%= inactivas %></h2>
            <p>Promociones inactivas</p>
        </article>

    </section>

    <section class="tabla-contenedor">

        <h2>Listado de promociones</h2>

        <% if ("registrada".equals(mensaje)) { %>
            <div class="mensaje">
                La promoción se registró correctamente.
            </div>
        <% } %>

        <% if ("actualizada".equals(mensaje)) { %>
            <div class="mensaje">
                La promoción se actualizó correctamente.
            </div>
        <% } %>

        <% if ("estadoActualizado".equals(mensaje)) { %>
            <div class="mensaje">
                El estado de la promoción se modificó correctamente.
            </div>
        <% } %>

        <% if ("noRegistrada".equals(mensaje)
                || "noActualizada".equals(mensaje)
                || "noActualizado".equals(mensaje)) { %>
            <div class="mensaje error">
                No fue posible guardar los cambios.
            </div>
        <% } %>

        <% if ("noEncontrada".equals(error)) { %>
            <div class="mensaje error">
                No se encontró la promoción solicitada.
            </div>
        <% } %>

        <% if ("datosInvalidos".equals(error)) { %>
            <div class="mensaje error">
                Verifica los datos y las fechas de la promoción.
            </div>
        <% } %>

        <% if ("accionInvalida".equals(error)) { %>
            <div class="mensaje error">
                La acción solicitada no es válida.
            </div>
        <% } %>

        <table>

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Tipo de descuento</th>
                    <th>Valor</th>
                    <th>Fecha inicio</th>
                    <th>Fecha fin</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

            <% if (promociones != null && !promociones.isEmpty()) { %>

                <% for (Map<String, Object> p : promociones) {

                    long id = ((Number) p.get("id")).longValue();
                    String estado = (String) p.get("estado");
                    String tipo = (String) p.get("tipo");
                    BigDecimal valor = (BigDecimal) p.get("valor");

                %>

                    <tr>

                        <td><%= id %></td>

                        <td><strong><%= p.get("nombre") %></strong></td>

                        <td>
                            <%= p.get("descripcion") != null
                                    ? p.get("descripcion")
                                    : "Sin descripción" %>
                        </td>

                        <td><%= tipo.replace("_", " ") %></td>

                        <td>
                            <%= "PORCENTAJE".equals(tipo)
                                    ? valor.stripTrailingZeros().toPlainString() + "%"
                                    : "$" + valor.toPlainString() %>
                        </td>

                        <td><%= p.get("fechaInicio") %></td>

                        <td><%= p.get("fechaFin") %></td>

                        <td>
                            <span class="estado <%= 
                                "ACTIVA".equals(estado)
                                    ? "activa" : "inactiva"
                            %>">
                                <%= estado %>
                            </span>
                        </td>

                        <td>

                            <div class="acciones">

                                <a class="editar"
                                   href="<%= contexto %>/admin/promociones?accion=editar&id=<%= id %>">
                                    Editar
                                </a>

                                <form method="POST"
                                      action="<%= contexto %>/admin/promociones">

                                    <input type="hidden"
                                           name="accion"
                                           value="cambiarEstado">

                                    <input type="hidden"
                                           name="idPromocion"
                                           value="<%= id %>">

                                    <% if ("ACTIVA".equals(estado)) { %>

                                        <input type="hidden"
                                               name="estado"
                                               value="INACTIVA">

                                        <button type="submit" class="eliminar">
                                            Desactivar
                                        </button>

                                    <% } else { %>

                                        <input type="hidden"
                                               name="estado"
                                               value="ACTIVA">

                                        <button type="submit" class="activar">
                                            Activar
                                        </button>

                                    <% } %>

                                </form>

                            </div>

                        </td>

                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="9" class="vacio">
                        No hay promociones registradas.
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
