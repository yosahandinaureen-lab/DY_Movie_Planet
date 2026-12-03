<%-- 
    Document   : salas
    Created on : 2 dic 2026, 20:17:45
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

    List<String[]> salas =
            (List<String[]>) request.getAttribute("salas");

    String mensaje = request.getParameter("mensaje");
    String contexto = request.getContextPath();

    int totalSalas = salas != null ? salas.size() : 0;
    int activas = 0;
    int mantenimiento = 0;
    int inactivas = 0;

    if (salas != null) {
        for (String[] sala : salas) {
            if ("ACTIVA".equals(sala[4])) {
                activas++;
            } else if ("MANTENIMIENTO".equals(sala[4])) {
                mantenimiento++;
            } else if ("INACTIVA".equals(sala[4])) {
                inactivas++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Administración de salas | DY Movie Planet</title>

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
            max-width: 1200px;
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
            text-align: center;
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

        /* NUEVO BOTON DE ASIENTOS */
        .boton-asientos {
            background: #e8f2ff;
            color: #2862a5;
        }

        .boton-asientos:hover {
            background: #d5e7ff;
        }

        .boton-activar {
            background: #e4f7ec;
            color: #23834d;
        }

        .boton-activar:hover {
            background: #c9efd9;
        }

        .boton-mantenimiento {
            background: #fff3d9;
            color: #986a12;
        }

        .boton-mantenimiento:hover {
            background: #ffe8b8;
        }

        .boton-inactivo {
            background: #ffe9e9;
            color: #c03939;
        }

        .boton-inactivo:hover {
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

        .tarjeta.activas h2 {
            color: #23834d;
        }

        .tarjeta.mantenimiento h2 {
            color: #986a12;
        }

        .tarjeta.inactivas h2 {
            color: #c03939;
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

        .activa {
            background: #e4f7ec;
            color: #23834d;
        }

        .mantenimiento-estado {
            background: #fff3d9;
            color: #986a12;
        }

        .inactiva-estado {
            background: #ffe5e5;
            color: #c03939;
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
            <h1>Administración de salas</h1>
            <p class="subtitulo">
                Consulta, registra y administra las salas del cine.
            </p>
        </div>

        <a class="boton"
           href="<%= contexto %>/admin/salas?accion=registrar">
            + Registrar sala
        </a>
    </div>

    <% if ("registrada".equals(mensaje)) { %>
        <div class="mensaje">
            La sala se registró correctamente.
        </div>
    <% } else if ("actualizada".equals(mensaje)) { %>
        <div class="mensaje">
            Los datos de la sala se actualizaron correctamente.
        </div>
    <% } else if ("estadoActualizado".equals(mensaje)) { %>
        <div class="mensaje">
            El estado de la sala se actualizó correctamente.
        </div>
    <% } else if ("noRegistrada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se pudo registrar la sala.
        </div>
    <% } else if ("noActualizada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se pudieron actualizar los datos de la sala.
        </div>
    <% } else if ("nombreDuplicado".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            Ya existe una sala con ese nombre en el cine.
        </div>
    <% } else if ("tieneFunciones".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No puedes cambiar el estado de esta sala porque tiene funciones futuras programadas.
        </div>
    <% } else if ("noEncontrada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se encontró la sala solicitada.
        </div>
    <% } else if ("datosInvalidos".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            Los datos proporcionados no son válidos.
        </div>
    <% } else if ("accionInvalida".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            La acción solicitada no es válida.
        </div>
    <% } %>

    <section class="resumen">

        <div class="tarjeta total">
            <p>Total de salas</p>
            <h2><%= totalSalas %></h2>
        </div>

        <div class="tarjeta activas">
            <p>Salas activas</p>
            <h2><%= activas %></h2>
        </div>

        <div class="tarjeta mantenimiento">
            <p>En mantenimiento</p>
            <h2><%= mantenimiento %></h2>
        </div>

        <div class="tarjeta inactivas">
            <p>Salas inactivas</p>
            <h2><%= inactivas %></h2>
        </div>

    </section>

    <section class="tabla-contenedor">

        <h2>Listado de salas</h2>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>NOMBRE</th>
                    <th>CAPACIDAD</th>
                    <th>TIPO DE SALA</th>
                    <th>ESTADO</th>
                    <th>ACCIONES</th>
                </tr>
            </thead>

            <tbody>

            <% if (salas != null && !salas.isEmpty()) { %>

                <% for (String[] sala : salas) { %>

                    <tr>
                        <td><%= sala[0] %></td>

                        <td>
                            <strong><%= sala[1] %></strong>
                        </td>

                        <td>
                            <%= sala[2] %> asientos
                        </td>

                        <td><%= sala[3] %></td>

                        <td>
                            <% if ("ACTIVA".equals(sala[4])) { %>
                                <span class="estado activa">ACTIVA</span>
                            <% } else if ("MANTENIMIENTO".equals(sala[4])) { %>
                                <span class="estado mantenimiento-estado">
                                    MANTENIMIENTO
                                </span>
                            <% } else { %>
                                <span class="estado inactiva-estado">
                                    INACTIVA
                                </span>
                            <% } %>
                        </td>

                        <td>
                            <div class="acciones">

                                <a class="boton boton-asientos"
                                   href="<%= contexto %>/admin/asientos?id=<%= sala[0] %>">
                                    Asientos
                                </a>

                                <a class="boton boton-editar"
                                   href="<%= contexto %>/admin/salas?accion=editar&id=<%= sala[0] %>">
                                    Editar
                                </a>

                                <% if ("ACTIVA".equals(sala[4])) { %>

                                    <form method="POST"
                                          action="<%= contexto %>/admin/salas"
                                          onsubmit="return confirm('¿Deseas cambiar esta sala a mantenimiento?');">

                                        <input type="hidden" name="accion"
                                               value="cambiarEstado">

                                        <input type="hidden" name="idSala"
                                               value="<%= sala[0] %>">

                                        <input type="hidden" name="estado"
                                               value="MANTENIMIENTO">

                                        <button type="submit"
                                                class="boton boton-mantenimiento">
                                            Mantenimiento
                                        </button>
                                    </form>

                                <% } else if ("MANTENIMIENTO".equals(sala[4])) { %>

                                    <form method="POST"
                                          action="<%= contexto %>/admin/salas"
                                          onsubmit="return confirm('¿Deseas activar esta sala?');">

                                        <input type="hidden" name="accion"
                                               value="cambiarEstado">

                                        <input type="hidden" name="idSala"
                                               value="<%= sala[0] %>">

                                        <input type="hidden" name="estado"
                                               value="ACTIVA">

                                        <button type="submit"
                                                class="boton boton-activar">
                                            Activar
                                        </button>
                                    </form>

                                    <form method="POST"
                                          action="<%= contexto %>/admin/salas"
                                          onsubmit="return confirm('¿Deseas desactivar esta sala?');">

                                        <input type="hidden" name="accion"
                                               value="cambiarEstado">

                                        <input type="hidden" name="idSala"
                                               value="<%= sala[0] %>">

                                        <input type="hidden" name="estado"
                                               value="INACTIVA">

                                        <button type="submit"
                                                class="boton boton-inactivo">
                                            Desactivar
                                        </button>
                                    </form>

                                <% } else { %>

                                    <form method="POST"
                                          action="<%= contexto %>/admin/salas"
                                          onsubmit="return confirm('¿Deseas activar esta sala?');">

                                        <input type="hidden" name="accion"
                                               value="cambiarEstado">

                                        <input type="hidden" name="idSala"
                                               value="<%= sala[0] %>">

                                        <input type="hidden" name="estado"
                                               value="ACTIVA">

                                        <button type="submit"
                                                class="boton boton-activar">
                                            Activar
                                        </button>
                                    </form>

                                <% } %>

                            </div>
                        </td>
                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="6" class="vacio">
                        No hay salas registradas.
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



