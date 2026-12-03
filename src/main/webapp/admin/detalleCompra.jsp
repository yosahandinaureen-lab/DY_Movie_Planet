<%-- 
    Document   : detalleCompra
    Created on : 2 dic 2026, 21:17:24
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

    List<Map<String, Object>> boletos =
            (List<Map<String, Object>>) request.getAttribute("boletos");

    Long idCompra = (Long) request.getAttribute("idCompra");
    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Detalle de compra | DY Movie Planet</title>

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
            min-width: 950px;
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
        }

        .pagado-estado {
            background: #e5f8eb;
            color: #176b32;
        }

        .otro-estado {
            background: #fff3cd;
            color: #856404;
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
            <h1>Detalle de compra #<%= idCompra %></h1>
            <p class="subtitulo">
                Consulta los boletos asociados a esta compra.
            </p>
        </div>
    </div>

    <section class="tabla-contenedor">

        <h2>Boletos registrados</h2>

        <% if (boletos != null && !boletos.isEmpty()) { %>

            <table>
                <thead>
                    <tr>
                        <th>ID BOLETO</th>
                        <th>ID FUNCIÓN</th>
                        <th>ID ASIENTO</th>
                        <th>PRECIO</th>
                        <th>DESCUENTO</th>
                        <th>PRECIO FINAL</th>
                        <th>ESTADO</th>
                        <th>FECHA DE REGISTRO</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Map<String, Object> boleto : boletos) {
                        String estado = String.valueOf(boleto.get("estado"));
                        String claseEstado = "otro-estado";

                        if ("PAGADO".equalsIgnoreCase(estado)) {
                            claseEstado = "pagado-estado";
                        }
                    %>

                    <tr>
                        <td><%= boleto.get("idBoleto") %></td>
                        <td><%= boleto.get("idFuncion") %></td>
                        <td><%= boleto.get("idAsiento") %></td>
                        <td>$<%= boleto.get("precio") %></td>
                        <td>$<%= boleto.get("descuento") %></td>
                        <td><strong>$<%= boleto.get("precioFinal") %></strong></td>

                        <td>
                            <span class="estado <%= claseEstado %>">
                                <%= estado %>
                            </span>
                        </td>

                        <td><%= boleto.get("fechaRegistro") %></td>
                    </tr>

                    <% } %>
                </tbody>
            </table>

        <% } else { %>

            <div class="vacio">
                No hay boletos registrados para esta compra.
            </div>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>

