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
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Horarios | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #07111f;
            color: #ffffff;
            min-height: 100vh;
        }

        header {
            background: #0d1b2a;
            padding: 20px 7%;
            border-bottom: 2px solid #1b4965;
        }

        header h1 {
            color: #4cc9f0;
            font-size: 28px;
        }

        main {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        .titulo {
            margin-bottom: 30px;
        }

        .titulo h2 {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .titulo p {
            color: #b8c7d9;
        }

        .funciones {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 20px;
        }

        .tarjeta {
            background: #11243a;
            border: 1px solid #1b4965;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
            transition: 0.3s;
        }

        .tarjeta:hover {
            transform: translateY(-5px);
            border-color: #4cc9f0;
            box-shadow: 0 10px 25px rgba(76, 201, 240, 0.15);
        }

        .tarjeta h3 {
            color: #4cc9f0;
            margin-bottom: 20px;
            font-size: 22px;
        }

        .dato {
            margin: 12px 0;
            color: #dbe7f3;
        }

        .precio {
            font-size: 25px;
            font-weight: bold;
            color: #ffffff;
            margin: 20px 0;
        }

        .estado {
            display: inline-block;
            background: #174c3c;
            color: #9ef0c3;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 13px;
        }

        .btn-asientos {
            display: block;
            width: 100%;
            margin-top: 25px;
            padding: 13px;
            background: #4cc9f0;
            color: #07111f;
            text-decoration: none;
            text-align: center;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }

        .btn-asientos:hover {
            background: #80ddf8;
            transform: translateY(-2px);
        }

        .mensaje {
            background: #11243a;
            padding: 25px;
            border-radius: 12px;
            color: #b8c7d9;
            text-align: center;
        }

        .regresar {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 20px;
            background: #1b4965;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        .regresar:hover {
            background: #26729a;
        }

        @media (max-width: 600px) {
            .titulo h2 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>DY Movie Planet</h1>
</header>

<main>

    <section class="titulo">
        <h2>Horarios disponibles</h2>
        <p>Selecciona el horario de tu preferencia para elegir tus asientos.</p>
    </section>

    <% if (funciones != null && !funciones.isEmpty()) { %>

        <section class="funciones">

            <% for (Funcion funcion : funciones) { %>

                <article class="tarjeta">

                    <h3>Función</h3>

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

                    <!-- Seleccionar horario y pasar a los asientos -->

                    <a class="btn-asientos"
                       href="<%= contextPath %>/asientos?idFuncion=<%= funcion.getIdFuncion() %>">

                        Seleccionar asientos

                    </a>

                </article>

            <% } %>

        </section>

    <% } else { %>

        <div class="mensaje">
            <h3>No hay funciones disponibles</h3>
            <p>Por el momento no existen horarios próximos para esta película.</p>
        </div>

    <% } %>

    <a class="regresar"
       href="<%= contextPath %>/peliculas">
        Regresar a películas
    </a>

</main>

</body>
</html>


