<%-- 
    Document   : pago
    Created on : 28 nov 2026, 19:04:45
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="modelo.DetalleCarrito"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<%
    List<DetalleCarrito> detalles =
            (List<DetalleCarrito>) request.getAttribute("detallesCarrito");

    List<Map<String, Object>> promociones =
            (List<Map<String, Object>>) request.getAttribute("promociones");

    BigDecimal subtotal = BigDecimal.ZERO;

    if (detalles != null) {
        for (DetalleCarrito d : detalles) {
            subtotal = subtotal.add(d.getSubtotal());
        }
    }

    NumberFormat moneda =
            NumberFormat.getCurrencyInstance(new Locale("es", "MX"));

    DateTimeFormatter fechaFormato =
            DateTimeFormatter.ofPattern("dd/MM/yyyy");

    DateTimeFormatter horaFormato =
            DateTimeFormatter.ofPattern("HH:mm");

    String contexto = request.getContextPath();

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Pago | DY Movie Planet</title>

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
        }

        header h1 {
            font-size: 26px;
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

        .contenedor {
            display: grid;
            grid-template-columns: 1fr 350px;
            gap: 25px;
            align-items: start;
        }

        .panel {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000012;
        }

        .panel h3 {
            margin-bottom: 20px;
        }

        .boleto {
            padding: 17px 0;
            border-bottom: 1px solid #eee;
        }

        .boleto h4 {
            margin-bottom: 10px;
        }

        .boleto p {
            color: #666;
            font-size: 14px;
            margin-top: 6px;
        }

        .metodo {
            display: block;
            padding: 15px;
            margin: 12px 0;
            border: 1px solid #ddd;
            border-radius: 9px;
            cursor: pointer;
            transition: 0.2s;
        }

        .metodo:hover {
            border-color: #4d55cc;
            background: #f4f5ff;
        }

        .metodo input {
            margin-right: 10px;
            accent-color: #211c84;
        }

        .select-promocion {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-top: 10px;
            color: #333;
            background: white;
        }

        .total-linea {
            display: flex;
            justify-content: space-between;
            margin: 15px 0;
            color: #666;
        }

        .total {
            border-top: 1px solid #ddd;
            padding-top: 20px;
            margin-top: 20px;
            color: #211c84;
            font-size: 22px;
            font-weight: bold;
        }

        .boton {
            width: 100%;
            padding: 15px;
            background: #211c84;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            margin-top: 20px;
        }

        .boton:hover {
            background: #4d55cc;
        }

        .regresar {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #4d55cc;
            text-decoration: none;
        }

        .error {
            background: #fde8e8;
            color: #a12626;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .nota {
            font-size: 12px;
            color: #777;
            line-height: 1.5;
            margin-top: 15px;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }

        @media(max-width: 800px) {
            .contenedor {
                grid-template-columns: 1fr;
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
</header>

<main>

    <section class="encabezado">
        <h2>Finalizar compra</h2>
        <p>Revisa tus boletos y selecciona tu método de pago.</p>
    </section>

    <% if (error != null) { %>
        <div class="error">
            <%= error %>
        </div>
    <% } %>

    <section class="contenedor">

        <div class="panel">

            <h3>Resumen de tus boletos</h3>

            <% if (detalles != null) {
                for (DetalleCarrito d : detalles) { %>

                <article class="boleto">

                    <h4><%= d.getTituloPelicula() %></h4>

                    <p>
                        <strong>Asiento:</strong>
                        <%= d.getNombreAsiento() %>
                    </p>

                    <p>
                        <strong>Fecha:</strong>
                        <%= d.getFechaFuncion().format(fechaFormato) %>
                    </p>

                    <p>
                        <strong>Hora:</strong>
                        <%= d.getHoraFuncion().format(horaFormato) %>
                    </p>

                    <p>
                        <strong>Precio:</strong>
                        <%= moneda.format(d.getSubtotal()) %>
                    </p>

                </article>

            <%  }
            } %>

            <h3 style="margin-top: 30px;">Método de pago</h3>

            <form action="<%= contexto %>/pago" method="post">

                <label class="metodo">
                    <input type="radio"
                           name="metodoPago"
                           value="EFECTIVO"
                           required>
                    <strong>Efectivo</strong>
                    <p>Pago en taquilla del cine.</p>
                </label>

                <label class="metodo">
                    <input type="radio"
                           name="metodoPago"
                           value="TARJETA"
                           required>
                    <strong>Tarjeta</strong>
                    <p>Opción de pago con tarjeta (modo de prueba).</p>
                </label>

                <label class="metodo">
                    <input type="radio"
                           name="metodoPago"
                           value="TRANSFERENCIA"
                           required>
                    <strong>Transferencia</strong>
                    <p>Opción de transferencia (modo de prueba).</p>
                </label>

                <h3 style="margin-top: 30px;">
                    Promociones disponibles
                </h3>

                <select class="select-promocion"
                        name="idPromocion">

                    <option value="">
                        Sin promoción
                    </option>

                    <% if (promociones != null) {
                        for (Map<String, Object> p : promociones) { %>

                        <option value="<%= p.get("id") %>">
                            <%= p.get("nombre") %>
                            -
                            <% if ("PORCENTAJE".equals(p.get("tipo"))) { %>
                                <%= p.get("valor") %>%
                            <% } else { %>
                                <%= moneda.format((BigDecimal) p.get("valor")) %>
                            <% } %>
                        </option>

                    <%  }
                    } %>

                </select>

                <button type="submit" class="boton">
                    Registrar compra
                </button>

            </form>

            <a class="regresar" href="<%= contexto %>/carrito">
                Regresar al carrito
            </a>

        </div>

        <aside class="panel">

            <h3>Resumen de pago</h3>

            <div class="total-linea">
                <span>Boletos:</span>
                <strong><%= detalles != null ? detalles.size() : 0 %></strong>
            </div>

            <div class="total-linea">
                <span>Subtotal:</span>
                <strong><%= moneda.format(subtotal) %></strong>
            </div>

            <div class="total-linea total">
                <span>Total inicial:</span>
                <span><%= moneda.format(subtotal) %></span>
            </div>

            <p class="nota">
                El descuento definitivo se calculará al registrar
                la compra. La promoción debe estar vigente y activa.
            </p>

            <p class="nota">
                Esta versión registra pagos pendientes de prueba.
                No realiza cargos reales a tarjetas ni transferencias.
            </p>

        </aside>

    </section>

</main>

<footer>
    DY Movie Planet © 2026
</footer>

</body>
</html>

