<%-- 
    Document   : misBoletos
    Created on : 29 nov 2026, 12:51:17
    Author     : yosah
--%>

 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Boleto"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Boleto> boletos = (List<Boleto>) request.getAttribute("boletos");

    if (boletos == null) {
        boletos = new java.util.ArrayList<>();
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis boletos | DY Movie Planet</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #172033;
        }

        header {
            background: #07111f;
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            color: white;
        }

        .logo span {
            color: #777ff0;
        }

        nav {
            display: flex;
            gap: 18px;
            flex-wrap: wrap;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        nav a:hover {
            color: #9298ff;
        }

        .contenedor {
            width: 86%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .encabezado {
            margin-bottom: 30px;
        }

        .encabezado h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #687386;
        }

        .resumen {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .resumen strong {
            color: #4d55cc;
            font-size: 25px;
        }

        .lista-boletos {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(290px, 1fr));
            gap: 22px;
        }

        .boleto {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,.07);
            border: 1px solid #e6e8f0;
        }

        .boleto-cabecera {
            background: #07111f;
            color: white;
            padding: 20px;
        }

        .boleto-cabecera h2 {
            font-size: 19px;
            margin-bottom: 8px;
        }

        .boleto-cabecera span {
            color: #aeb5ff;
            font-size: 13px;
        }

        .boleto-contenido {
            padding: 20px;
        }

        .dato {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #edf0f5;
            font-size: 14px;
        }

        .dato:last-child {
            border-bottom: none;
        }

        .dato span:first-child {
            color: #778196;
        }

        .dato strong {
            text-align: right;
        }

        .precio {
            color: #4d55cc;
            font-size: 20px;
        }

        .estado {
            display: inline-block;
            padding: 7px 12px;
            border-radius: 20px;
            background: #e1f7e9;
            color: #168044;
            font-size: 12px;
            font-weight: bold;
        }

        .codigo {
            background: #f1f2ff;
            padding: 13px;
            text-align: center;
            margin-top: 15px;
            border-radius: 8px;
            color: #4d55cc;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .vacio {
            background: white;
            padding: 50px 20px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .vacio h2 {
            margin-bottom: 12px;
        }

        .vacio p {
            color: #687386;
            margin-bottom: 22px;
        }

        .boton {
            display: inline-block;
            background: #4d55cc;
            color: white;
            padding: 12px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
        }

        .boton:hover {
            background: #383fa8;
        }

        footer {
            background: #07111f;
            color: #aab2c2;
            text-align: center;
            padding: 22px;
            margin-top: 60px;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            header {
                padding: 18px 5%;
            }

            .contenedor {
                width: 92%;
            }

            .encabezado h1 {
                font-size: 26px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">DY <span>Movie Planet</span></div>

    <nav>
        <a href="<%=request.getContextPath()%>/inicio.jsp">Inicio</a>
        <a href="<%=request.getContextPath()%>/peliculas">Películas</a>
        <a href="<%=request.getContextPath()%>/carrito">Carrito</a>
        <a href="<%=request.getContextPath()%>/misBoletos">Mis boletos</a>
        <a href="<%=request.getContextPath()%>/historialCompras">Historial</a>
        <a href="<%=request.getContextPath()%>/cerrarSesion">Cerrar sesión</a>
    </nav>
</header>

<main class="contenedor">

    <section class="encabezado">
        <h1>Mis boletos</h1>
        <p>Consulta los boletos de tus compras realizadas en DY Movie Planet.</p>
    </section>

    <section class="resumen">
        <p>Total de boletos adquiridos</p>
        <strong><%= boletos.size() %></strong>
    </section>

    <% if (boletos.isEmpty()) { %>

        <section class="vacio">
            <h2>Aún no tienes boletos</h2>
            <p>Cuando completes una compra, tus boletos aparecerán aquí.</p>
            <a href="<%=request.getContextPath()%>/peliculas" class="boton">
                Explorar cartelera
            </a>
        </section>

    <% } else { %>

        <section class="lista-boletos">

            <% for (Boleto boleto : boletos) { %>

                <article class="boleto">

                    <div class="boleto-cabecera">
                        <h2><%= boleto.getTituloPelicula() %></h2>
                        <span>DY Movie Planet</span>
                    </div>

                    <div class="boleto-contenido">

                        <div class="dato">
                            <span>Boleto</span>
                            <strong>#<%= boleto.getIdBoleto() %></strong>
                        </div>

                        <div class="dato">
                            <span>Fecha</span>
                            <strong><%= boleto.getFechaFuncion() %></strong>
                        </div>

                        <div class="dato">
                            <span>Hora</span>
                            <strong><%= boleto.getHoraFuncion() %></strong>
                        </div>

                        <div class="dato">
                            <span>Sala</span>
                            <strong><%= boleto.getNombreSala() %></strong>
                        </div>

                        <div class="dato">
                            <span>Asiento</span>
                            <strong><%= boleto.getNombreAsiento() %></strong>
                        </div>

                        <div class="dato">
                            <span>Precio</span>
                            <strong class="precio">
                                $<%= boleto.getPrecioFinal() %>
                            </strong>
                        </div>

                        <div class="dato">
                            <span>Estado</span>
                            <strong><span class="estado"><%= boleto.getEstado() %></span></strong>
                        </div>

                        <div class="codigo">
                            BOLETO #<%= boleto.getIdBoleto() %>
                        </div>

                    </div>
                </article>

            <% } %>

        </section>

    <% } %>

</main>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>