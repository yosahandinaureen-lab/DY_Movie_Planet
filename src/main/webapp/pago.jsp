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

        /* DISTRIBUCIÓN */
        .contenedor {
            display: grid;
            grid-template-columns: 1fr 350px;
            gap: 25px;
            align-items: start;
        }

        /* PANELES */
        .panel {
            background: white;
            padding: 28px;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
        }

        .panel h2 {
            color: #07111f;
            margin-bottom: 20px;
            font-size: 21px;
        }

        /* BOLETOS */
        .boleto {
            padding: 18px 0;
            border-bottom: 1px solid #eee;
        }

        .boleto:last-of-type {
            border-bottom: none;
        }

        .boleto h3 {
            color: #07111f;
            margin-bottom: 10px;
            font-size: 17px;
        }

        .boleto p {
            color: #687386;
            font-size: 14px;
            margin-top: 8px;
            line-height: 1.5;
        }

        .boleto strong {
            color: #333d50;
        }

        /* MÉTODOS DE PAGO */
        .titulo-seccion {
            color: #07111f;
            margin-top: 30px;
            margin-bottom: 15px;
            font-size: 19px;
        }

        .metodo {
            display: block;
            padding: 17px;
            margin: 12px 0;
            border: 1px solid #dce0e9;
            border-radius: 10px;
            cursor: pointer;
            transition: .2s;
            background: #fafbfe;
        }

        .metodo:hover {
            border-color: #4d55cc;
            background: #f4f5ff;
        }

        .metodo input {
            margin-right: 10px;
            accent-color: #4d55cc;
        }

        .metodo strong {
            color: #07111f;
        }

        .metodo p {
            color: #687386;
            font-size: 13px;
            margin: 8px 0 0 25px;
        }

        /* PROMOCIONES */
        .select-promocion {
            width: 100%;
            padding: 13px;
            border: 1px solid #dce0e9;
            border-radius: 8px;
            margin-top: 10px;
            color: #333;
            background: #fafbfe;
            font-size: 14px;
        }

        .select-promocion:focus {
            outline: none;
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px rgba(77,85,204,.1);
        }

        /* RESUMEN */
        .total-linea {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin: 17px 0;
            color: #687386;
            font-size: 14px;
        }

        .total-linea strong {
            color: #333d50;
        }

        .total {
            border-top: 1px solid #ddd;
            padding-top: 20px;
            margin-top: 20px;
            color: #4d55cc;
            font-size: 21px;
            font-weight: bold;
        }

        .total strong {
            color: #4d55cc;
        }

        /* BOTONES */
        .boton {
            display: block;
            width: 100%;
            padding: 15px;
            background: #4d55cc;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            margin-top: 25px;
            transition: .3s;
        }

        .boton:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        .regresar {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #4d55cc;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .regresar:hover {
            text-decoration: underline;
        }

        /* MENSAJES */
        .error {
            background: #fde8e8;
            color: #a12626;
            border: 1px solid #efb4b4;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .nota {
            font-size: 12px;
            color: #778196;
            line-height: 1.6;
            margin-top: 18px;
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

        @media(max-width: 800px) {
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

            .encabezado h1 {
                font-size: 26px;
            }
        }

        @media(max-width: 480px) {
            main {
                width: 94%;
                margin: 30px auto;
            }

            .panel {
                padding: 20px;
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
        <a href="<%= contexto %>/inicio.jsp">Inicio</a>
        <a href="<%= contexto %>/peliculas">Películas</a>
        <a href="<%= contexto %>/carrito">Carrito</a>
        <a href="<%= contexto %>/misBoletos">Mis boletos</a>
        <a href="<%= contexto %>/historialCompras">Historial</a>
        <a href="<%= contexto %>/cerrarSesion">Cerrar sesión</a>
    </nav>

</header>

<main>

    <section class="encabezado">

        <h1>Finalizar compra</h1>

        <p>
            Revisa tus boletos y selecciona tu método de pago
            para completar tu compra.
        </p>

    </section>

    <% if (error != null) { %>

        <div class="error">
            <%= error %>
        </div>

    <% } %>

    <section class="contenedor">

        <div class="panel">

            <h2>Resumen de tus boletos</h2>

            <% if (detalles != null) {
                for (DetalleCarrito d : detalles) { %>

                <article class="boleto">

                    <h3><%= d.getTituloPelicula() %></h3>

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

            <h3 class="titulo-seccion">Método de pago</h3>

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

                <h3 class="titulo-seccion">
                    Promociones disponibles
                </h3>

                <select class="select-promocion" name="idPromocion">

                    <option value="">
                        Sin promoción
                    </option>

                    <% if (promociones != null) {
                        for (Map<String, Object> p : promociones) { %>

                        <option value="<%= p.get("id") %>">

                            <%= p.get("nombre") %> -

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

            <h2>Resumen de pago</h2>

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
                <strong><%= moneda.format(subtotal) %></strong>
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
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>

