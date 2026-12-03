<%-- 
    Document   : peliculas
    Created on : 1 dic 2026, 16:31:41
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Usuario"%>
<%@page import="modelo.Pelicula"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2
            || !"ACTIVO".equals(usuario.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Pelicula> peliculas =
            (List<Pelicula>) request.getAttribute("peliculas");

    String contexto = request.getContextPath();
    String mensaje = request.getParameter("mensaje");

    int totalPeliculas = peliculas != null ? peliculas.size() : 0;
    int enCartelera = 0;
    int proximamente = 0;
    int finalizadas = 0;

    if (peliculas != null) {
        for (Pelicula p : peliculas) {
            if ("EN_CARTELERA".equals(p.getEstado())) {
                enCartelera++;
            } else if ("PROXIMAMENTE".equals(p.getEstado())) {
                proximamente++;
            } else if ("FINALIZADA".equals(p.getEstado())) {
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

    <title>Administración de películas | DY Movie Planet</title>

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
            max-width: 1300px;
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

        .boton-eliminar {
            background: #ffe5e5;
            color: #b42318;
        }

        .boton-eliminar:hover {
            background: #ffd0d0;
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

        .tarjeta.cartelera h2 {
            color: #23834d;
        }

        .tarjeta.proximamente h2 {
            color: #986a12;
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

        .poster {
            width: 55px;
            height: 75px;
            object-fit: cover;
            border-radius: 6px;
            background: #e8eaf2;
            display: block;
        }

        .estado {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: bold;
        }

        .cartelera-estado {
            background: #e5f8eb;
            color: #176b32;
        }

        .proximamente-estado {
            background: #fff3cd;
            color: #856404;
        }

        .finalizada-estado {
            background: #e8eaf2;
            color: #687386;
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
            <h1>Administración de películas</h1>
            <p class="subtitulo">
                Consulta, registra y administra las películas de DY Movie Planet.
            </p>
        </div>

        <a href="<%= contexto %>/admin/registrarPelicula.jsp"
           class="boton">
            + Registrar película
        </a>
    </div>

    <% if ("registrada".equals(mensaje)) { %>
        <div class="mensaje">
            La película se registró correctamente.
        </div>
    <% } else if ("actualizada".equals(mensaje)) { %>
        <div class="mensaje">
            La película se actualizó correctamente.
        </div>
    <% } else if ("eliminada".equals(mensaje)) { %>
        <div class="mensaje">
            La película se eliminó correctamente.
        </div>
    <% } else if ("tieneFunciones".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se puede eliminar esta película porque tiene funciones asociadas.
            Puedes cambiar su estado a FINALIZADA.
        </div>
    <% } else if ("datosInvalidos".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            Los datos enviados no son válidos. Revisa el formulario.
        </div>
    <% } else if ("noEncontrada".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            No se encontró la película que deseas actualizar.
        </div>
    <% } else if ("accionInvalida".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            La operación solicitada no es válida.
        </div>
    <% } %>

    <section class="resumen">

        <div class="tarjeta total">
            <p>Total de películas</p>
            <h2><%= totalPeliculas %></h2>
        </div>

        <div class="tarjeta cartelera">
            <p>En cartelera</p>
            <h2><%= enCartelera %></h2>
        </div>

        <div class="tarjeta proximamente">
            <p>Próximamente</p>
            <h2><%= proximamente %></h2>
        </div>

        <div class="tarjeta finalizadas">
            <p>Finalizadas</p>
            <h2><%= finalizadas %></h2>
        </div>

    </section>

    <section class="tabla-contenedor">

        <h2>Películas registradas</h2>

        <% if (peliculas != null && !peliculas.isEmpty()) { %>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>POSTER</th>
                        <th>TÍTULO</th>
                        <th>DURACIÓN</th>
                        <th>CLASIFICACIÓN</th>
                        <th>ESTRENO</th>
                        <th>ESTADO</th>
                        <th>ACCIONES</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (Pelicula p : peliculas) { %>

                        <tr>
                            <td><%= p.getIdPelicula() %></td>

                            <td>
                                <% if (p.getPosterUrl() != null
                                        && !p.getPosterUrl().trim().isEmpty()) { %>

                                    <img class="poster"
                                         src="<%= p.getPosterUrl() %>"
                                         alt="Poster de <%= p.getTitulo() %>">

                                <% } else { %>

                                    <div class="poster"></div>

                                <% } %>
                            </td>

                            <td>
                                <strong><%= p.getTitulo() %></strong>
                            </td>

                            <td>
                                <%= p.getDuracionMin() %> min
                            </td>

                            <td>
                                <%= p.getClasificacion() %>
                            </td>

                            <td>
                                <%= p.getFechaEstreno() != null
                                        ? p.getFechaEstreno() : "Sin fecha" %>
                            </td>

                            <td>
                                <% if ("EN_CARTELERA".equals(p.getEstado())) { %>

                                    <span class="estado cartelera-estado">
                                        En cartelera
                                    </span>

                                <% } else if ("PROXIMAMENTE".equals(p.getEstado())) { %>

                                    <span class="estado proximamente-estado">
                                        Próximamente
                                    </span>

                                <% } else { %>

                                    <span class="estado finalizada-estado">
                                        Finalizada
                                    </span>

                                <% } %>
                            </td>

                            <td>
                                <div class="acciones">

                                    <a class="boton boton-editar"
                                       href="<%= contexto %>/admin/editarPelicula?id=<%= p.getIdPelicula() %>">
                                        Editar
                                    </a>

                                    <form action="<%= contexto %>/admin/peliculas"
                                          method="post"
                                          onsubmit="return confirm('¿Estás seguro de eliminar esta película?');">

                                        <input type="hidden"
                                               name="accion"
                                               value="eliminar">

                                        <input type="hidden"
                                               name="idPelicula"
                                               value="<%= p.getIdPelicula() %>">

                                        <button type="submit"
                                                class="boton boton-eliminar">
                                            Eliminar
                                        </button>
                                    </form>

                                </div>
                            </td>
                        </tr>

                    <% } %>

                </tbody>
            </table>

        <% } else { %>

            <div class="vacio">
                No hay películas registradas.
            </div>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración de películas
</footer>

</body>
</html>
