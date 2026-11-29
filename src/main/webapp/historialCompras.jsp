<%-- 
    Document   : historialCompras
    Created on : 29 nov 2026, 12:38:15
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.math.BigDecimal"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Map<String, Object>> historial =
            (List<Map<String, Object>>) request.getAttribute("historial");

    String error = (String) request.getAttribute("error");

    SimpleDateFormat formatoFecha =
            new SimpleDateFormat("dd/MM/yyyy HH:mm");

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Historial de compras | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #333;
        }

        header {
            background: #07111f;
            padding: 20px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
        }

        nav {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        nav a {
            color: white;
            text-decoration: none;
            padding: 10px 13px;
            border-radius: 7px;
            font-size: 14px;
        }

        nav a:hover {
            background: #4d55cc;
        }

        .principal {
            max-width: 1150px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .encabezado {
            margin-bottom: 28px;
        }

        .encabezado h1 {
            color: #211c84;
            margin-bottom: 10px;
        }

        .encabezado p {
            color: #666;
        }

        .resumen {
            background: white;
            padding: 22px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .resumen h2 {
            color: #211c84;
            font-size: 25px;
        }

        .tarjeta {
            background: white;
            padding: 23px;
            border-radius: 13px;
            margin-bottom: 18px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            border-left: 5px solid #4d55cc;
        }

        .tarjeta-superior {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 18px;
        }

        .tarjeta h3 {
            color: #211c84;
            font-size: 20px;
        }

        .estado {
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .PAGADA {
            background: #d9f7e5;
            color: #198754;
        }

        .PENDIENTE {
            background: #fff3cd;
            color: #856404;
        }

        .CANCELADA {
            background: #ffe0e0;
            color: #c62828;
        }

        .detalles {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 17px;
        }

        .dato small {
            display: block;
            color: #888;
            margin-bottom: 6px;
        }

        .dato strong {
            color: #333;
        }

        .total {
            color: #211c84 !important;
            font-size: 21px;
        }

        .sin-compras {
            background: white;
            text-align: center;
            padding: 55px 20px;
            border-radius: 13px;
        }

        .sin-compras h2 {
            color: #211c84;
            margin-bottom: 12px;
        }

        .boton {
            display: inline-block;
            margin-top: 20px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            padding: 12px 22px;
            border-radius: 8px;
            font-weight: bold;
        }

        .boton:hover {
            background: #211c84;
        }

        .error {
            background: #ffe5e5;
            color: #c62828;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<header>

    <div class="logo">DY MOVIE PLANET</div>

    <nav>
        <a href="<%= contexto %>/inicio.jsp">Inicio</a>
        <a href="<%= contexto %>/peliculas">Películas</a>
        <a href="<%= contexto %>/carrito">Carrito</a>
        <a href="<%= contexto %>/misBoletos">Mis boletos</a>
        <a href="<%= contexto %>/historialCompras">Historial</a>
        <a href="<%= contexto %>/cerrarSesion">Cerrar sesión</a>
    </nav>

</header>

<main class="principal">

    <div class="encabezado">
        <h1>Historial de compras</h1>
        <p>Consulta todas las compras que has realizado en DY Movie Planet.</p>
    </div>

    <% if (error != null) { %>

        <div class="error">
            <%= error %>
        </div>

    <% } else if (historial != null) { %>

        <div class="resumen">
            <p>Total de compras registradas</p>
            <h2><%= historial.size() %></h2>
        </div>

        <% if (historial.isEmpty()) { %>

            <div class="sin-compras">
                <h2>¡Todavía no tienes compras!</h2>

                <p>
                    Cuando realices una compra, aparecerá aquí
                    tu historial de transacciones.
                </p>

                <a href="<%= contexto %>/peliculas" class="boton">
                    Explorar películas
                </a>
            </div>

        <% } else { %>

            <% for (Map<String, Object> compra : historial) {

                String estado = String.valueOf(compra.get("estado"));

                BigDecimal subtotal =
                        (BigDecimal) compra.get("subtotal");

                BigDecimal descuento =
                        (BigDecimal) compra.get("descuento");

                BigDecimal total =
                        (BigDecimal) compra.get("total");

                Object fecha = compra.get("fecha");
            %>

                <div class="tarjeta">

                    <div class="tarjeta-superior">

                        <h3>
                            Compra #<%= compra.get("idCompra") %>
                        </h3>

                        <span class="estado <%= estado %>">
                            <%= estado %>
                        </span>

                    </div>

                    <div class="detalles">

                        <div class="dato">
                            <small>Fecha de compra</small>
                            <strong>
                                <%= fecha != null
                                    ? formatoFecha.format(fecha)
                                    : "No disponible" %>
                            </strong>
                        </div>

                        <div class="dato">
                            <small>Método de pago</small>
                            <strong><%= compra.get("metodoPago") %></strong>
                        </div>

                        <div class="dato">
                            <small>Cantidad de boletos</small>
                            <strong><%= compra.get("cantidadBoletos") %></strong>
                        </div>

                        <div class="dato">
                            <small>Subtotal</small>
                            <strong>$<%= subtotal %></strong>
                        </div>

                        <div class="dato">
                            <small>Descuento</small>
                            <strong>$<%= descuento %></strong>
                        </div>

                        <div class="dato">
                            <small>Total</small>
                            <strong class="total">$<%= total %></strong>
                        </div>

                    </div>

                    <% if ("PAGADA".equals(estado)) { %>
                        <p style="margin-top:20px;color:#198754;">
                            ✓ Compra pagada correctamente.
                        </p>
                    <% } else if ("PENDIENTE".equals(estado)) { %>
                        <p style="margin-top:20px;color:#856404;">
                            Tu compra está pendiente de confirmación.
                        </p>
                    <% } else if ("CANCELADA".equals(estado)) { %>
                        <p style="margin-top:20px;color:#c62828;">
                            Esta compra fue cancelada.
                        </p>
                    <% } %>

                </div>

            <% } %>

        <% } %>

    <% } %>

    <a href="<%= contexto %>/inicio.jsp" class="boton">
        Regresar al inicio
    </a>

</main>

</body>
</html>

