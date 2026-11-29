<%-- 
    Document   : funciones
    Created on : 26 nov 2026, 1:10:17
    Author     : yosah
--%>



 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Funcion"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<%
    List<Funcion> funciones =
            (List<Funcion>) request.getAttribute("funciones");

    String contextPath = request.getContextPath();

    DateTimeFormatter formatoFecha =
            DateTimeFormatter.ofPattern("dd/MM/yyyy");

    DateTimeFormatter formatoHora =
            DateTimeFormatter.ofPattern("HH:mm");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Horarios | DY Movie Planet</title>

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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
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

        /* CONTENIDO */
        main {
            width: 86%;
            max-width: 1200px;
            margin: 40px auto;
            flex: 1;
        }

        .titulo {
            margin-bottom: 30px;
        }

        .titulo h1 {
            color: #07111f;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .titulo p {
            color: #687386;
            font-size: 15px;
            line-height: 1.6;
        }

        /* TARJETAS DE FUNCIONES */
        .funciones {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
        }

        .tarjeta {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            transition: transform .3s, box-shadow .3s;
        }

        .tarjeta:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(77,85,204,.15);
        }

        .tarjeta h2 {
            color: #07111f;
            margin-bottom: 20px;
            font-size: 22px;
        }

        .separador {
            width: 45px;
            height: 4px;
            background: #4d55cc;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .dato {
            margin: 15px 0;
            color: #687386;
            font-size: 14px;
            line-height: 1.5;
        }

        .dato strong {
            color: #333d50;
        }

        .precio {
            font-size: 25px;
            font-weight: bold;
            color: #4d55cc;
            margin: 22px 0 15px;
        }

        .estado {
            display: inline-block;
            background: #e4f8eb;
            color: #168044;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        /* BOTÓN */
        .btn-asientos {
            display: block;
            width: 100%;
            margin-top: 25px;
            padding: 13px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
            border-radius: 8px;
            transition: .3s;
        }

        .btn-asientos:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        /* MENSAJE SIN FUNCIONES */
        .mensaje {
            background: white;
            padding: 40px 25px;
            border-radius: 14px;
            color: #687386;
            text-align: center;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
        }

        .mensaje h2 {
            color: #07111f;
            margin-bottom: 12px;
        }

        /* REGRESAR */
        .regresar {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 22px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: .3s;
        }

        .regresar:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        /* FOOTER */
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

            main {
                width: 92%;
                margin: 30px auto;
            }

            .titulo h1 {
                font-size: 26px;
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

<main>

    <section class="titulo">

        <h1>Horarios disponibles</h1>

        <p>
            Selecciona el horario de tu preferencia para consultar
            los asientos disponibles y reservar tus boletos.
        </p>

    </section>

    <% if (funciones != null && !funciones.isEmpty()) { %>

        <section class="funciones">

            <% for (Funcion funcion : funciones) { %>

                <article class="tarjeta">

                    <h2>Función</h2>

                    <div class="separador"></div>

                    <p class="dato">
                        <strong>Fecha:</strong>
                        <%= funcion.getFechaFuncion().format(formatoFecha) %>
                    </p>

                    <p class="dato">
                        <strong>Hora:</strong>
                        <%= funcion.getHoraFuncion().format(formatoHora) %>
                    </p>

                    <p class="dato">
                        <strong>Sala:</strong>
                        <%= funcion.getIdSala() %>
                    </p>

                    <p class="precio">
                        $<%= funcion.getPrecio() %> MXN
                    </p>

                    <span class="estado">
                        <%= funcion.getEstado() %>
                    </span>

                    <a class="btn-asientos"
                       href="<%= contextPath %>/asientos?idFuncion=<%= funcion.getIdFuncion() %>">

                        Seleccionar asientos

                    </a>

                </article>

            <% } %>

        </section>

    <% } else { %>

        <section class="mensaje">

            <h2>No hay funciones disponibles</h2>

            <p>
                Por el momento no existen horarios próximos
                para esta película.
            </p>

        </section>

    <% } %>

    <a class="regresar" href="<%= contextPath %>/peliculas">
        Regresar a películas
    </a>

</main>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>

