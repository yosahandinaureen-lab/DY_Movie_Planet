<%-- 
    Document   : funciones
    Created on : 1 dic 2026, 19:05:07
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Funcion"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario administrador = (Usuario) session.getAttribute("usuario");

    if (administrador == null || administrador.getIdRol() != 2
            || !"ACTIVO".equals(administrador.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Funcion> funciones =
            (List<Funcion>) request.getAttribute("funciones");

    String mensaje = request.getParameter("mensaje");
    String contexto = request.getContextPath();

    int totalFunciones = funciones != null ? funciones.size() : 0;
    int programadas = 0;
    int canceladas = 0;
    int finalizadas = 0;

    if (funciones != null) {
        for (Funcion f : funciones) {
            if ("PROGRAMADA".equals(f.getEstado())) {
                programadas++;
            } else if ("CANCELADA".equals(f.getEstado())) {
                canceladas++;
            } else if ("FINALIZADA".equals(f.getEstado())) {
                finalizadas++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Administración de funciones | DY Movie Planet</title>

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

        header a.volver:hover {
            color: #aaaefc;
        }

        main {
            max-width: 1400px;
            width: 92%;
            margin: 35px auto;
            min-height: 450px;
        }

        .encabezado {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        h1 {
            font-size: 28px;
            margin-bottom: 8px;
            color: #172033;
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
            font-size: 13px;
            cursor: pointer;
            transition: .2s;
        }

        .boton:hover {
            background: #373eaa;
        }

        .boton-editar {
            background: #e9eaff;
            color: #4149b5;
        }

        .boton-editar:hover {
            background: #d9dcff;
        }

        .boton-cancelar {
            background: #ffe9e9;
            color: #c03939;
        }

        .boton-cancelar:hover {
            background: #ffd4d4;
        }

        .resumen {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .tarjeta {
            background: white;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #e8eaf2;
            box-shadow: 0 4px 15px rgba(0,0,0,.035);
        }

        .tarjeta p {
            color: #687386;
            font-size: 13px;
            margin-bottom: 10px;
        }

        .tarjeta h2 {
            font-size: 27px;
            color: #172033;
        }

        .tarjeta.total h2 {
            color: #4d55cc;
        }

        .tarjeta.programadas h2 {
            color: #23834d;
        }

        .tarjeta.canceladas h2 {
            color: #c03939;
        }

        .tarjeta.finalizadas h2 {
            color: #687386;
        }

        .tabla-contenedor {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 5px 20px rgba(0,0,0,.04);
            overflow-x: auto;
        }

        .tabla-contenedor h2 {
            font-size: 19px;
            margin-bottom: 20px;
            color: #172033;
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
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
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
            flex-wrap: wrap;
        }

        .acciones form {
            margin: 0;
        }

        .acciones .boton {
            padding: 9px 12px;
            font-size: 11px;
        }

        .mensaje {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
            background: #e4f7ec;
            color: #23834d;
        }

        .mensaje-error {
            background: #ffe5e5;
            color: #c03939;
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

        @media (max-width: 850px) {
            .resumen {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 650px) {
            .encabezado {
                align-items: flex-start;
            }

            h1 {
                font-size: 23px;
            }

            .resumen {
                grid-template-columns: 1fr 1fr;
                gap: 10px;
            }

            .tarjeta {
                padding: 15px;
            }

            .tarjeta h2 {
                font-size: 23px;
            }

            .tabla-contenedor {
                padding: 15px;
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

    <div class="encabezado">
        <div>
            <h1>Administración de funciones</h1>
            <p class="subtitulo">
                Consulta y administra los horarios de las películas.
            </p>
        </div>

        <a class="boton"
           href="<%= contexto %>/admin/funciones?accion=registrar">
            + Registrar función
        </a>
    </div>

    <% if ("registrada".equals(mensaje)) { %>
        <div class="mensaje">
            La función se registró correctamente.
        </div>
    <% } else if ("actualizada".equals(mensaje)) { %>
        <div class="mensaje">
            La función se actualizó correctamente.
        </div>
    <% } else if ("cancelada".equals(mensaje)) { %>
        <div class="mensaje">
            La función fue cancelada.
        </div>
    <% } else if ("noCancelada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se pudo cancelar la función. Verifica su estado.
        </div>
    <% } else if ("noEncontrada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se encontró la función solicitada.
        </div>
    <% } else if ("datosInvalidos".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            Los datos proporcionados no son válidos.
        </div>
    <% } else if ("conflictoHorario".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se puede registrar la función porque existe otra
            proyección en ese horario y sala.
        </div>
    <% } else if ("peliculaNoEncontrada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se encontró la película seleccionada.
        </div>
    <% } %>

    <section class="resumen">

        <div class="tarjeta total">
            <p>Total de funciones</p>
            <h2><%= totalFunciones %></h2>
        </div>

        <div class="tarjeta programadas">
            <p>Funciones programadas</p>
            <h2><%= programadas %></h2>
        </div>

        <div class="tarjeta canceladas">
            <p>Funciones canceladas</p>
            <h2><%= canceladas %></h2>
        </div>

        <div class="tarjeta finalizadas">
            <p>Funciones finalizadas</p>
            <h2><%= finalizadas %></h2>
        </div>

    </section>

    <section class="tabla-contenedor">

        <h2>Listado de funciones</h2>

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
                            <strong><%= f.getTituloPelicula() %></strong>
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

                                <a class="boton boton-editar"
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
                                                class="boton boton-cancelar">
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
