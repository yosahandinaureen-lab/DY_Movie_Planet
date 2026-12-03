<%-- 
    Document   : detallePago
    Created on : 2 dic 2026, 21:20:18
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2
            || !"ACTIVO".equals(usuario.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Map<String, Object>> pagos =
            (List<Map<String, Object>>) request.getAttribute("pagos");

    Object idCompra = request.getAttribute("idCompra");
    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Detalle de pago | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #172033;
        }

        header {
            background: #07111f;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
            text-decoration: none;
        }

        .logo span {
            color: #777ff0;
        }

        header a.volver {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        header a.volver:hover {
            color: #aaaefc;
        }

        main {
            max-width: 1300px;
            width: 92%;
            margin: 35px auto;
            min-height: 450px;
        }

        .encabezado {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        h1 {
            font-size: 28px;
            margin-bottom: 8px;
            color: #172033;
        }

        .subtitulo {
            color: #687386;
            font-size: 14px;
        }

        .tabla-contenedor {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 5px 20px rgba(0,0,0,.04);
            overflow-x: auto;
        }

        .tabla-contenedor h2 {
            font-size: 19px;
            margin-bottom: 20px;
            color: #172033;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }

        th {
            background: #f0f1ff;
            color: #343b82;
            text-align: left;
            padding: 14px;
            font-size: 13px;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #edf0f5;
            font-size: 13px;
            vertical-align: middle;
        }

        tr:hover td {
            background: #fafaff;
        }

        .estado {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: bold;
            white-space: nowrap;
        }

        .aprobado-estado {
            background: #e5f8eb;
            color: #176b32;
        }

        .pendiente-estado {
            background: #fff3cd;
            color: #856404;
        }

        .rechazado-estado {
            background: #ffe5e5;
            color: #b42318;
        }

        .otro-estado {
            background: #e8eaf2;
            color: #687386;
        }

        .vacio {
            text-align: center;
            color: #687386;
            padding: 35px;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media (max-width: 650px) {
            .encabezado {
                align-items: flex-start;
            }

            h1 {
                font-size: 23px;
            }

            .tabla-contenedor {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<header>
    <a href="<%= contexto %>/admin/dashboard" class="logo">
        DY <span>Movie Planet</span>
    </a>

    <a href="<%= contexto %>/admin/dashboard" class="volver">
        ← Volver al dashboard
    </a>
</header>

<main>

    <div class="encabezado">
        <div>
            <h1>Detalle de pago</h1>
            <p class="subtitulo">
                Información de los pagos de la compra #<%= idCompra %>.
            </p>
        </div>
    </div>

    <section class="tabla-contenedor">

        <h2>Pagos registrados</h2>

        <% if (pagos != null && !pagos.isEmpty()) { %>

            <table>
                <thead>
                    <tr>
                        <th>ID PAGO</th>
                        <th>MONTO</th>
                        <th>MÉTODO DE PAGO</th>
                        <th>ESTADO</th>
                        <th>FECHA DE PAGO</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (Map<String, Object> pago : pagos) {

                        String estado = String.valueOf(pago.get("estado"));
                        String claseEstado = "otro-estado";

                        if ("APROBADO".equalsIgnoreCase(estado)
                                || "APROBADA".equalsIgnoreCase(estado)) {
                            claseEstado = "aprobado-estado";
                        } else if ("PENDIENTE".equalsIgnoreCase(estado)) {
                            claseEstado = "pendiente-estado";
                        } else if ("RECHAZADO".equalsIgnoreCase(estado)
                                || "CANCELADO".equalsIgnoreCase(estado)) {
                            claseEstado = "rechazado-estado";
                        }
                    %>

                    <tr>
                        <td><%= pago.get("idPago") %></td>

                        <td>
                            <strong>$<%= pago.get("monto") %></strong>
                        </td>

                        <td><%= pago.get("metodoPago") %></td>

                        <td>
                            <span class="estado <%= claseEstado %>">
                                <%= estado %>
                            </span>
                        </td>

                        <td>
                            <%= pago.get("fechaPago") != null
                                    ? pago.get("fechaPago") : "Sin fecha" %>
                        </td>
                    </tr>

                    <% } %>

                </tbody>
            </table>

        <% } else { %>

            <div class="vacio">
                No hay pagos registrados para esta compra.
            </div>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>

