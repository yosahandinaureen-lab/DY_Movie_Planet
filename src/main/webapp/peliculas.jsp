<%-- 
    Document   : peliculas
    Created on : 26 nov 2026, 0:52:26
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Pelicula"%>

<%
    List<Pelicula> peliculas =
            (List<Pelicula>) request.getAttribute("peliculas");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Películas | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f5fb;
            color: #211c84;
        }

        header {
            background: #211c84;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h1 {
            font-size: 25px;
        }

        header a {
            color: white;
            text-decoration: none;
            background: #4d55cc;
            padding: 10px 18px;
            border-radius: 8px;
            transition: 0.3s;
        }

        header a:hover {
            background: #6973ed;
        }

        .encabezado {
            padding: 40px 8% 20px;
        }

        .encabezado h2 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #666;
        }

        .contenedor {
            padding: 25px 8% 50px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .pelicula {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px #00000012;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .pelicula:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px #211c8425;
        }

        .poster {
            width: 100%;
            height: 320px;
            background: #e5e5f5;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .poster img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .sin-poster {
            color: #777;
            font-size: 15px;
        }

        .informacion {
            padding: 20px;
        }

        .informacion h3 {
            font-size: 19px;
            margin-bottom: 12px;
            color: #211c84;
        }

        .datos {
            font-size: 13px;
            color: #666;
            margin-bottom: 12px;
            line-height: 1.8;
        }

        .sinopsis {
            font-size: 14px;
            color: #555;
            line-height: 1.5;
            min-height: 45px;
        }

        .btn-horarios {
            display: block;
            width: 100%;
            margin-top: 20px;
            padding: 12px 15px;
            background: #211c84;
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }

        .btn-horarios:hover {
            background: #4d55cc;
            transform: translateY(-2px);
        }

        .vacio {
            grid-column: 1 / -1;
            text-align: center;
            background: white;
            padding: 40px;
            border-radius: 12px;
            color: #666;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }

        @media (max-width: 600px) {
            .encabezado h2 {
                font-size: 25px;
            }

            header {
                padding: 20px 5%;
            }

            .contenedor {
                padding: 20px 5% 40px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>DY Movie Planet</h1>

    <a href="<%= contextPath %>/inicio.jsp">
        Regresar al inicio
    </a>
</header>

<section class="encabezado">
    <h2>Cartelera de películas</h2>
    <p>Selecciona una película para consultar sus horarios y comprar tus boletos.</p>
</section>

<section class="contenedor">

    <% if (peliculas != null && !peliculas.isEmpty()) { %>

        <% for (Pelicula pelicula : peliculas) { %>

            <article class="pelicula">

                <div class="poster">

                    <% if (pelicula.getPosterUrl() != null
                            && !pelicula.getPosterUrl().trim().isEmpty()) { %>

                        <img
                            src="<%= pelicula.getPosterUrl() %>"
                            alt="Poster de <%= pelicula.getTitulo() %>">

                    <% } else { %>

                        <span class="sin-poster">
                            Poster no disponible
                        </span>

                    <% } %>

                </div>

                <div class="informacion">

                    <h3><%= pelicula.getTitulo() %></h3>

                    <div class="datos">

                        Duración:
                        <%= pelicula.getDuracionMin() %> min
                        <br>

                        Clasificación:
                        <%= pelicula.getClasificacion() != null
                                ? pelicula.getClasificacion()
                                : "No especificada" %>
                        <br>

                        Idioma:
                        <%= pelicula.getIdiomaOriginal() != null
                                ? pelicula.getIdiomaOriginal()
                                : "No especificado" %>

                    </div>

                    <p class="sinopsis">
                        <%= pelicula.getSinopsis() != null
                                ? pelicula.getSinopsis()
                                : "Sinopsis no disponible." %>
                    </p>

                    <a class="btn-horarios"
                       href="<%= contextPath %>/funciones?idPelicula=<%= pelicula.getIdPelicula() %>">

                        Seleccionar película

                    </a>

                </div>

            </article>

        <% } %>

    <% } else { %>

        <div class="vacio">
            <h3>No hay películas disponibles</h3>
            <p>Por el momento no encontramos películas en cartelera.</p>
        </div>

    <% } %>

</section>

<footer>
    DY Movie Planet © 2026
</footer>

</body>
</html>

