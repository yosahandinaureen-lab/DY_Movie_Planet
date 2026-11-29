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
            color: #172033;
        }

        /* ENCABEZADO */
        header {
            background: #07111f;
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .logo span {
            color: #777ff0;
        }

        nav {
            display: flex;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            transition: .3s;
        }

        nav a:hover {
            color: #9298ff;
        }

        /* ENCABEZADO DE CARTELERA */
        .encabezado {
            padding: 45px 7% 20px;
        }

        .encabezado h1 {
            color: #07111f;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #687386;
            font-size: 15px;
            line-height: 1.6;
        }

        /* CONTENEDOR DE PELÍCULAS */
        .contenedor {
            padding: 25px 7% 55px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 28px;
        }

        /* TARJETAS */
        .pelicula {
            background: white;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            transition: transform .3s, box-shadow .3s;
        }

        .pelicula:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 25px rgba(77,85,204,.16);
        }

        .poster {
            width: 100%;
            height: 320px;
            background: #e9eaf5;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .poster img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform .4s;
        }

        .pelicula:hover .poster img {
            transform: scale(1.04);
        }

        .sin-poster {
            color: #778196;
            font-size: 14px;
        }

        /* INFORMACIÓN */
        .informacion {
            padding: 20px;
        }

        .informacion h2 {
            font-size: 19px;
            margin-bottom: 14px;
            color: #07111f;
        }

        .datos {
            font-size: 13px;
            color: #687386;
            margin-bottom: 15px;
            line-height: 1.9;
        }

        .datos strong {
            color: #333d50;
        }

        .sinopsis {
            font-size: 14px;
            color: #687386;
            line-height: 1.6;
            min-height: 65px;
        }

        /* BOTÓN */
        .btn-horarios {
            display: block;
            width: 100%;
            margin-top: 20px;
            padding: 13px 15px;
            background: #4d55cc;
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            border-radius: 8px;
            transition: .3s;
        }

        .btn-horarios:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        /* SIN PELÍCULAS */
        .vacio {
            grid-column: 1 / -1;
            background: white;
            padding: 45px 25px;
            text-align: center;
            border-radius: 14px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
        }

        .vacio h2 {
            color: #07111f;
            margin-bottom: 12px;
        }

        .vacio p {
            color: #687386;
            margin-bottom: 20px;
        }

        .btn-regresar {
            display: inline-block;
            padding: 12px 22px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: .3s;
        }

        .btn-regresar:hover {
            background: #383fa8;
        }

        /* PIE DE PÁGINA */
        footer {
            background: #07111f;
            color: #aab2c2;
            text-align: center;
            padding: 22px;
            font-size: 13px;
        }

        @media(max-width: 650px) {
            header {
                padding: 20px 5%;
                justify-content: center;
            }

            nav {
                justify-content: center;
                gap: 13px;
            }

            .encabezado {
                padding: 35px 5% 15px;
            }

            .encabezado h1 {
                font-size: 26px;
            }

            .contenedor {
                padding: 20px 5% 40px;
            }
        }
    </style>
</head>

<body>

<header>

    <div class="logo">
        DY <span>Movie Planet</span>
    </div>

    <nav>
        <a href="<%= contextPath %>/inicio.jsp">Inicio</a>
        <a href="<%= contextPath %>/peliculas">Películas</a>
        <a href="<%= contextPath %>/carrito">Carrito</a>
        <a href="<%= contextPath %>/misBoletos">Mis boletos</a>
        <a href="<%= contextPath %>/historialCompras">Historial</a>
        <a href="<%= contextPath %>/cerrarSesion">Cerrar sesión</a>
    </nav>

</header>

<section class="encabezado">

    <h1>Cartelera de películas</h1>

    <p>
        Descubre nuestras películas disponibles y selecciona la que
        deseas disfrutar. Consulta sus horarios y compra tus boletos.
    </p>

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

                    <h2><%= pelicula.getTitulo() %></h2>

                    <div class="datos">

                        <strong>Duración:</strong>
                        <%= pelicula.getDuracionMin() %> min
                        <br>

                        <strong>Clasificación:</strong>
                        <%= pelicula.getClasificacion() != null
                                ? pelicula.getClasificacion()
                                : "No especificada" %>
                        <br>

                        <strong>Idioma:</strong>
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

            <h2>No hay películas disponibles</h2>

            <p>
                Por el momento no encontramos películas en cartelera.
                Vuelve a consultar próximamente.
            </p>

            <a href="<%= contextPath %>/inicio.jsp" class="btn-regresar">
                Regresar al inicio
            </a>

        </div>

    <% } %>

</section>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>

