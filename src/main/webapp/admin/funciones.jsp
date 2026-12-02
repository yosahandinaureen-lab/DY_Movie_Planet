<%-- 
    Document   : funciones
    Created on : 1 dic 2026, 19:05:07
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Funcion"%>

<%
    List<Funcion> funciones =
            (List<Funcion>) request.getAttribute("funciones");

    String mensaje = request.getParameter("mensaje");
    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Administrar funciones | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #202438;
        }

        .header {
            background: #07111f;
            color: white;
            padding: 22px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .logo span {
            color: #777cff;
        }

        .header a {
            color: white;
            text-decoration: none;
        }

        .container {
            width: 92%;
            max-width: 1400px;
            margin: 35px auto;
        }

        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        h1 {
            font-size: 27px;
            color: #07111f;
        }

        .subtitle {
            color: #777;
            margin-top: 7px;
        }

        .btn {
            display: inline-block;
            padding: 12px 18px;
            border-radius: 8px;
            border: none;
            text-decoration: none;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
        }

        .btn-primary {
            background: #4d55cc;
            color: white;
        }

        .btn-edit {
            background: #e9eaff;
            color: #4149b5;
        }

        .btn-cancel {
            background: #ffe9e9;
            color: #c03939;
        }

        .table-card {
            background: white;
            padding: 22px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,.05);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th {
            background: #f0f1fa;
            color: #424766;
            text-align: left;
            padding: 15px 12px;
            font-size: 13px;
        }

        td {
            padding: 15px 12px;
            border-bottom: 1px solid #eee;
            font-size: 13px;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .estado {
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            display: inline-block;
        }

        .programada {
            background: #e4f7ec;
            color: #23834d;
        }

        .cancelada {
            background: #ffe5e5;
            color: #c03939;
        }

        .finalizada {
            background: #e8e9f2;
            color: #555;
        }

        .acciones {
            display: flex;
            gap: 7px;
            align-items: center;
        }

        .acciones form {
            margin: 0;
        }

        .mensaje {
            padding: 13px;
            background: #e4f7ec;
            color: #23834d;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .vacio {
            text-align: center;
            padding: 35px;
            color: #777;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }
    </style>
</head>

<body>

<header class="header">
    <div class="logo">DY <span>Movie Planet</span></div>
    <a href="<%= contexto %>/admin/dashboard">
        ← Volver al dashboard
    </a>
</header>

<main class="container">

    <div class="top">
        <div>
            <h1>Administración de funciones</h1>
            <p class="subtitle">
                Consulta y administra los horarios de las películas.
            </p>
        </div>

        <a class="btn btn-primary"
           href="<%= contexto %>/admin/funciones?accion=registrar">
            + Registrar función
        </a>
    </div>

    <% if ("registrada".equals(mensaje)) { %>
    <div class="mensaje">La función se registró correctamente.</div>
    <% } else if ("actualizada".equals(mensaje)) { %>
    <div class="mensaje">La función se actualizó correctamente.</div>
    <% } else if ("cancelada".equals(mensaje)) { %>
    <div class="mensaje">La función fue cancelada.</div>
    <% } else if ("noCancelada".equals(mensaje)) { %>
    <div class="mensaje">
        No se pudo cancelar la función. Verifica su estado.
    </div>
    <% } else if ("noEncontrada".equals(mensaje)) { %>
    <div class="mensaje">No se encontró la función solicitada.</div>
    <% } else if ("datosInvalidos".equals(mensaje)) { %>
    <div class="mensaje">Los datos proporcionados no son válidos.</div>
    <% } else if ("conflictoHorario".equals(mensaje)) { %>
    <div class="mensaje">
        No se puede registrar la función porque existe otra
        proyección en ese horario y sala.
    </div>
    <% } else if ("peliculaNoEncontrada".equals(mensaje)) { %>
    <div class="mensaje">
        No se encontró la película seleccionada.
    </div>
    <% } %>
    <section class="table-card">

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>PELÍCULA</th>
                    <th>SALA</th>
                    <th>FECHA</th>
                    <th>HORA</th>
                    <th>PRECIO</th>
                    <th>ESTADO</th>
                    <th>ACCIONES</th>
                </tr>
            </thead>

            <tbody>

            <% if (funciones != null && !funciones.isEmpty()) { %>

                <% for (Funcion f : funciones) { %>

                    <tr>
                        <td><%= f.getIdFuncion() %></td>

                        <td>
                            Película #<%= f.getIdPelicula() %>
                        </td>

                        <td>
                            Sala #<%= f.getIdSala() %>
                        </td>

                        <td><%= f.getFechaFuncion() %></td>

                        <td><%= f.getHoraFuncion() %></td>

                        <td>
                            $<%= f.getPrecio() %>
                        </td>

                        <td>
                            <% if ("PROGRAMADA".equals(f.getEstado())) { %>
                                <span class="estado programada">
                                    PROGRAMADA
                                </span>
                            <% } else if ("CANCELADA".equals(f.getEstado())) { %>
                                <span class="estado cancelada">
                                    CANCELADA
                                </span>
                            <% } else { %>
                                <span class="estado finalizada">
                                    FINALIZADA
                                </span>
                            <% } %>
                        </td>

                        <td>
                            <div class="acciones">

                                <a class="btn btn-edit"
                                   href="<%= contexto %>/admin/funciones?accion=editar&id=<%= f.getIdFuncion() %>">
                                    Editar
                                </a>

                                <% if ("PROGRAMADA".equals(f.getEstado())) { %>

                                    <form method="POST"
                                          action="<%= contexto %>/admin/funciones"
                                          onsubmit="return confirm('¿Deseas cancelar esta función?');">

                                        <input type="hidden"
                                               name="accion"
                                               value="cancelar">

                                        <input type="hidden"
                                               name="idFuncion"
                                               value="<%= f.getIdFuncion() %>">

                                        <button type="submit"
                                                class="btn btn-cancel">
                                            Cancelar
                                        </button>
                                    </form>

                                <% } %>

                            </div>
                        </td>
                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="8" class="vacio">
                        No hay funciones registradas.
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>
