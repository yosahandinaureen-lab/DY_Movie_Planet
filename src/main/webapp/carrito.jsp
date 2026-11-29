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
            color: #211c84;
            min-height: 100vh;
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

        main {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        .encabezado {
            margin-bottom: 30px;
        }

        .encabezado h2 {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #666;
        }

        .mensaje {
            padding: 16px;
            background: #e5f5ec;
            color: #17643b;
            border: 1px solid #b7e5c8;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .contenedor {
            display: grid;
            grid-template-columns: 1fr 320px;
            gap: 25px;
            align-items: start;
        }

        .productos {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000012;
        }

        .productos h3 {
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

        .producto h4 {
            color: #211c84;
            margin-bottom: 10px;
            font-size: 17px;
        }

        .producto p {
            font-size: 14px;
            color: #666;
            margin-top: 7px;
        }

        .precio {
            font-weight: bold;
            color: #211c84;
            white-space: nowrap;
            font-size: 17px;
        }

        .resumen {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000012;
            position: sticky;
            top: 20px;
        }

        .resumen h3 {
            margin-bottom: 22px;
            font-size: 21px;
        }

        .total-linea {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 17px;
            color: #666;
            font-size: 14px;
        }

        .total-final {
            border-top: 1px solid #ddd;
            padding-top: 20px;
            margin-top: 20px;
            color: #211c84;
            font-size: 21px;
            font-weight: bold;
        }

        .boton {
            display: block;
            width: 100%;
            text-align: center;
            padding: 14px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            background: #211c84;
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 15px;
        }

        .boton-deshabilitado {
            background: #a5a5b8;
            cursor: not-allowed;
            opacity: 0.7;
        }

        .nota {
            font-size: 12px;
            color: #777;
            line-height: 1.5;
            margin-top: 15px;
        }

        .vacio {
            background: white;
            text-align: center;
            padding: 45px 20px;
            border-radius: 15px;
            color: #666;
            grid-column: 1 / -1;
            box-shadow: 0 5px 20px #00000012;
        }

        .vacio h3 {
            color: #211c84;
            margin-bottom: 10px;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }

        @media (max-width: 750px) {
            .contenedor {
                grid-template-columns: 1fr;
            }

            .producto {
                flex-wrap: wrap;
            }

            .resumen {
                position: static;
            }

            .encabezado h2 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>DY Movie Planet</h1>

    <a href="<%= contextPath %>/peliculas">
        Seguir viendo películas
    </a>
</header>

<main>

    <section class="encabezado">
        <h2>Mi carrito de compras</h2>
        <p>Revisa tus reservaciones antes de continuar con tu compra.</p>
    </section>

    <% if (mensaje != null) { %>

        <div class="mensaje">
            <%= mensaje %>
        </div>

    <% } %>

    <section class="contenedor">

        <% if (detalles != null && !detalles.isEmpty()) { %>

            <div class="productos">

                <h3>Mis boletos seleccionados</h3>

                <% for (DetalleCarrito detalle : detalles) { %>

                    <article class="producto">

                        <div>

                            <h4>
                                <%= detalle.getTituloPelicula() %>
                            </h4>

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

                <h3>Resumen de compra</h3>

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
                    <span><%= moneda.format(subtotal) %></span>
                </div>

                <p class="nota">
                    Recuerda que tus asientos están sujetos
                    al tiempo de vigencia de la reservación.
                </p>

                
                    <a href="<%= contextPath %>/pago" class="boton">Continuar al pago</a>
                

            </aside>

        <% } else { %>

            <div class="vacio">

                <h3>Tu carrito está vacío</h3>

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
    DY Movie Planet © 2026
</footer>

</body>
</html>
