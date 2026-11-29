<%-- 
    Document   : carrito
    Created on : 28 nov 2026, 18:35:22
    Author     : yosah
--%>

 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.DetalleCarrito"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<%
    List<DetalleCarrito> detalles =
            (List<DetalleCarrito>) request.getAttribute("detallesCarrito");

    BigDecimal subtotal = BigDecimal.ZERO;
    int totalAsientos = 0;

    if (detalles != null) {
        for (DetalleCarrito detalle : detalles) {
            subtotal = subtotal.add(detalle.getSubtotal());
            totalAsientos += detalle.getCantidad();
        }
    }

    NumberFormat moneda =
            NumberFormat.getCurrencyInstance(new Locale("es", "MX"));

    DateTimeFormatter formatoFecha =
            DateTimeFormatter.ofPattern("dd/MM/yyyy");

    DateTimeFormatter formatoHora =
            DateTimeFormatter.ofPattern("HH:mm");

    String contextPath = request.getContextPath();

    String mensaje =
            (String) session.getAttribute("mensajeCarrito");

    if (mensaje != null) {
        session.removeAttribute("mensajeCarrito");
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Mi carrito | DY Movie Planet</title>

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
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
            flex: 1;
        }

        .encabezado {
            margin-bottom: 30px;
        }

        .encabezado h1 {
            color: #07111f;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #687386;
            line-height: 1.6;
        }

        /* MENSAJE */
        .mensaje {
            padding: 16px;
            background: #e5f5ec;
            color: #17643b;
            border: 1px solid #b7e5c8;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        /* DISTRIBUCIÓN */
        .contenedor {
            display: grid;
            grid-template-columns: 1fr 320px;
            gap: 25px;
            align-items: start;
        }

        /* LISTADO */
        .productos {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
        }

        .productos h2 {
            color: #07111f;
            margin-bottom: 20px;
            font-size: 21px;
        }

        .producto {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .producto:last-child {
            border-bottom: none;
        }

        .producto h3 {
            color: #07111f;
            margin-bottom: 10px;
            font-size: 17px;
        }

        .producto p {
            font-size: 14px;
            color: #687386;
            margin-top: 8px;
            line-height: 1.5;
        }

        .precio {
            font-weight: bold;
            color: #4d55cc;
            white-space: nowrap;
            font-size: 17px;
        }

        /* RESUMEN */
        .resumen {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
            position: sticky;
            top: 20px;
        }

        .resumen h2 {
            color: #07111f;
            margin-bottom: 22px;
            font-size: 21px;
        }

        .total-linea {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 17px;
            color: #687386;
            font-size: 14px;
        }

        .total-linea strong {
            color: #333d50;
        }

        .total-final {
            border-top: 1px solid #ddd;
            padding-top: 20px;
            margin-top: 20px;
            color: #4d55cc;
            font-size: 21px;
            font-weight: bold;
        }

        .total-final strong {
            color: #4d55cc;
        }

        /* BOTONES */
        .boton {
            display: block;
            width: 100%;
            text-align: center;
            padding: 14px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 15px;
            transition: .3s;
        }

        .boton:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        .nota {
            font-size: 12px;
            color: #778196;
            line-height: 1.6;
            margin-top: 15px;
        }

        /* CARRITO VACÍO */
        .vacio {
            background: white;
            text-align: center;
            padding: 50px 25px;
            border-radius: 15px;
            color: #687386;
            grid-column: 1 / -1;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
        }

        .vacio h2 {
            color: #07111f;
            margin-bottom: 12px;
        }

        .vacio p {
            margin-bottom: 20px;
        }

        .vacio .boton {
            max-width: 250px;
            margin: 20px auto 0;
        }

        /* FOOTER */
        footer {
            background: #07111f;
            color: #aab2c2;
            text-align: center;
            padding: 22px;
            font-size: 13px;
            margin-top: 40px;
        }

        @media(max-width: 750px) {
            header {
                justify-content: center;
                padding: 20px 5%;
            }

            nav {
                justify-content: center;
                gap: 13px;
            }

            .contenedor {
                grid-template-columns: 1fr;
            }

            .producto {
                flex-wrap: wrap;
            }

            .resumen {
                position: static;
            }

            .encabezado h1 {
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

    <section class="encabezado">
        <h1>Mi carrito de compras</h1>
        <p>
            Revisa tus reservaciones antes de continuar con tu compra.
        </p>
    </section>

    <% if (mensaje != null) { %>

        <div class="mensaje">
            <%= mensaje %>
        </div>

    <% } %>

    <section class="contenedor">

        <% if (detalles != null && !detalles.isEmpty()) { %>

            <div class="productos">

                <h2>Mis boletos seleccionados</h2>

                <% for (DetalleCarrito detalle : detalles) { %>

                    <article class="producto">

                        <div>

                            <h3>
                                <%= detalle.getTituloPelicula() %>
                            </h3>

                            <p>
                                <strong>Asiento:</strong>
                                <%= detalle.getNombreAsiento() %>
                            </p>

                            <p>
                                <strong>Fecha:</strong>
                                <%= detalle.getFechaFuncion().format(formatoFecha) %>
                            </p>

                            <p>
                                <strong>Hora:</strong>
                                <%= detalle.getHoraFuncion().format(formatoHora) %>
                            </p>

                            <p>
                                <strong>Cantidad:</strong>
                                <%= detalle.getCantidad() %>
                            </p>

                            <p>
                                <strong>Precio por boleto:</strong>
                                <%= moneda.format(detalle.getPrecioUnitario()) %>
                            </p>

                        </div>

                        <div class="precio">
                            <%= moneda.format(detalle.getSubtotal()) %>
                        </div>

                    </article>

                <% } %>

            </div>

            <aside class="resumen">

                <h2>Resumen de compra</h2>

                <div class="total-linea">
                    <span>Películas / funciones:</span>
                    <strong><%= detalles.size() %></strong>
                </div>

                <div class="total-linea">
                    <span>Total de asientos:</span>
                    <strong><%= totalAsientos %></strong>
                </div>

                <div class="total-linea">
                    <span>Subtotal:</span>
                    <strong><%= moneda.format(subtotal) %></strong>
                </div>

                <div class="total-linea total-final">
                    <span>Total:</span>
                    <strong><%= moneda.format(subtotal) %></strong>
                </div>

                <p class="nota">
                    Recuerda que tus asientos están sujetos al tiempo
                    de vigencia de la reservación.
                </p>

                <a href="<%= contextPath %>/pago" class="boton">
                    Continuar al pago
                </a>

            </aside>

        <% } else { %>

            <div class="vacio">

                <h2>Tu carrito está vacío</h2>

                <p>
                    Todavía no tienes asientos agregados a tu carrito.
                </p>

                <a class="boton"
                   href="<%= contextPath %>/peliculas">

                    Explorar cartelera

                </a>

            </div>

        <% } %>

    </section>

</main>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>
