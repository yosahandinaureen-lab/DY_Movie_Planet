<%-- 
    Document   : compras
    Created on : 2 dic 2026, 21:03:25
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

    List<Map<String, Object>> compras =
            (List<Map<String, Object>>) request.getAttribute("compras");

    String contexto = request.getContextPath();
    String mensaje = request.getParameter("mensaje");

    int totalCompras = compras != null ? compras.size() : 0;
    int pagadas = 0;
    int pendientes = 0;
    int canceladas = 0;

    if (compras != null) {
        for (Map<String, Object> compra : compras) {
            String estado = String.valueOf(compra.get("estadoCompra"));

            if ("PAGADA".equalsIgnoreCase(estado)) {
                pagadas++;
            } else if ("PENDIENTE".equalsIgnoreCase(estado)) {
                pendientes++;
            } else if ("CANCELADA".equalsIgnoreCase(estado)) {
                canceladas++;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Administración de compras | DY Movie Planet</title>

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

        .boton {
            display: inline-block;
            padding: 12px 18px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 13px;
            cursor: pointer;
            transition: .2s;
        }

        .boton:hover {
            background: #373eaa;
        }

        .boton-editar {
            background: #e9eaff;
            color: #4149b5;
        }

        .boton-editar:hover {
            background: #d9dcff;
        }

        .boton-eliminar {
            background: #ffe5e5;
            color: #b42318;
        }

        .boton-eliminar:hover {
            background: #ffd0d0;
        }

        .resumen {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 25px;
        }

        .tarjeta {
            background: white;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #e8eaf2;
            box-shadow: 0 4px 15px rgba(0,0,0,.035);
        }

        .tarjeta p {
            color: #687386;
            font-size: 13px;
            margin-bottom: 10px;
        }

        .tarjeta h2 {
            font-size: 27px;
            color: #172033;
        }

        .tarjeta.total h2 {
            color: #4d55cc;
        }

        .tarjeta.pagadas h2 {
            color: #23834d;
        }

        .tarjeta.pendientes h2 {
            color: #986a12;
        }

        .tarjeta.canceladas h2 {
            color: #687386;
        }

        /* FILTROS */
        .filtros {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        .filtros input,
        .filtros select {
            padding: 12px 14px;
            border: 1px solid #dfe3ed;
            border-radius: 8px;
            background: white;
            color: #172033;
            font-size: 13px;
            outline: none;
        }

        .filtros input {
            flex: 1;
            min-width: 230px;
        }

        .filtros select:focus,
        .filtros input:focus {
            border-color: #777ff0;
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
            min-width: 1150px;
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

        .pagada-estado {
            background: #e5f8eb;
            color: #176b32;
        }

        .pendiente-estado {
            background: #fff3cd;
            color: #856404;
        }

        .cancelada-estado {
            background: #ffe5e5;
            color: #b42318;
        }

        .otro-estado {
            background: #e8eaf2;
            color: #687386;
        }

        .acciones {
            display: flex;
            gap: 7px;
            align-items: center;
            flex-wrap: wrap;
        }

        .acciones .boton {
            padding: 9px 12px;
            font-size: 11px;
        }

        .mensaje {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
            background: #e4f7ec;
            color: #23834d;
        }

        .mensaje-error {
            background: #ffe5e5;
            color: #c03939;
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

        @media (max-width: 850px) {
            .resumen {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 650px) {
            .encabezado {
                align-items: flex-start;
            }

            h1 {
                font-size: 23px;
            }

            .resumen {
                grid-template-columns: 1fr 1fr;
                gap: 10px;
            }

            .tarjeta {
                padding: 15px;
            }

            .tarjeta h2 {
                font-size: 23px;
            }

            .tabla-contenedor {
                padding: 15px;
            }

            .filtros {
                flex-direction: column;
            }

            .filtros input,
            .filtros select {
                width: 100%;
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
            <h1>Administración de compras</h1>
            <p class="subtitulo">
                Consulta y administra las compras realizadas en DY Movie Planet.
            </p>
        </div>
    </div>

    <% if ("actualizada".equals(mensaje)) { %>
        <div class="mensaje">
            La información de la compra se actualizó correctamente.
        </div>
    <% } else if ("error".equals(mensaje)) { %>
        <div class="mensaje mensaje-error">
            Ocurrió un problema al procesar la operación.
        </div>
    <% } %>

    <section class="resumen">

        <div class="tarjeta total">
            <p>Total de compras</p>
            <h2><%= totalCompras %></h2>
        </div>

        <div class="tarjeta pagadas">
            <p>Compras pagadas</p>
            <h2><%= pagadas %></h2>
        </div>

        <div class="tarjeta pendientes">
            <p>Compras pendientes</p>
            <h2><%= pendientes %></h2>
        </div>

        <div class="tarjeta canceladas">
            <p>Compras canceladas</p>
            <h2><%= canceladas %></h2>
        </div>

    </section>

    <section class="filtros">

        <input
            type="text"
            id="buscarCompra"
            placeholder="Buscar por ID, cliente o correo..."
            onkeyup="filtrarCompras()">

        <select id="filtroEstado" onchange="filtrarCompras()">
            <option value="">Todos los estados</option>
            <option value="PAGADA">Pagadas</option>
            <option value="PENDIENTE">Pendientes</option>
            <option value="CANCELADA">Canceladas</option>
        </select>

    </section>

    <section class="tabla-contenedor">

        <h2>Compras registradas</h2>

        <% if (compras != null && !compras.isEmpty()) { %>

            <table id="tablaCompras">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>CLIENTE</th>
                        <th>CORREO</th>
                        <th>SUBTOTAL</th>
                        <th>DESCUENTO</th>
                        <th>TOTAL</th>
                        <th>MÉTODO DE PAGO</th>
                        <th>ESTADO COMPRA</th>
                        <th>ESTADO PAGO</th>
                        <th>FECHA</th>
                        <th>ACCIONES</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (Map<String, Object> compra : compras) {

                        long idCompra = ((Number) compra.get("idCompra")).longValue();

                        String cliente = String.valueOf(compra.get("cliente"));
                        String correo = String.valueOf(compra.get("correo"));
                        String estado = String.valueOf(compra.get("estadoCompra"));
                        String estadoPago = String.valueOf(compra.get("estadoPago"));

                        String claseEstado = "otro-estado";

                        if ("PAGADA".equalsIgnoreCase(estado)) {
                            claseEstado = "pagada-estado";
                        } else if ("PENDIENTE".equalsIgnoreCase(estado)) {
                            claseEstado = "pendiente-estado";
                        } else if ("CANCELADA".equalsIgnoreCase(estado)) {
                            claseEstado = "cancelada-estado";
                        }

                        String clasePago = "otro-estado";

                        if ("APROBADO".equalsIgnoreCase(estadoPago)
                                || "APROBADA".equalsIgnoreCase(estadoPago)) {
                            clasePago = "pagada-estado";
                        } else if ("PENDIENTE".equalsIgnoreCase(estadoPago)) {
                            clasePago = "pendiente-estado";
                        } else if ("RECHAZADO".equalsIgnoreCase(estadoPago)
                                || "CANCELADO".equalsIgnoreCase(estadoPago)) {
                            clasePago = "cancelada-estado";
                        }
                    %>

                    <tr class="fila-compra">
                        <td>#<%= idCompra %></td>

                        <td>
                            <strong><%= cliente %></strong>
                        </td>

                        <td><%= correo %></td>

                        <td>$<%= compra.get("subtotal") %></td>

                        <td>$<%= compra.get("descuento") %></td>

                        <td>
                            <strong>$<%= compra.get("total") %></strong>
                        </td>

                        <td><%= compra.get("metodoPago") %></td>

                        <td>
                            <span class="estado <%= claseEstado %>">
                                <%= estado %>
                            </span>
                        </td>

                        <td>
                            <span class="estado <%= clasePago %>">
                                <%= estadoPago %>
                            </span>
                        </td>

                        <td><%= compra.get("fechaCompra") %></td>

                        <td>
                            <div class="acciones">

                                <a class="boton boton-editar"
                                   href="<%= contexto %>/admin/compras?accion=detalle&id=<%= idCompra %>">
                                    Boletos
                                </a>

                                <a class="boton"
                                   href="<%= contexto %>/admin/compras?accion=pago&id=<%= idCompra %>">
                                    Pago
                                </a>

                            </div>
                        </td>
                    </tr>

                    <% } %>

                </tbody>
            </table>

        <% } else { %>

            <div class="vacio">
                No hay compras registradas.
            </div>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

<script>
    function filtrarCompras() {
        const texto = document.getElementById("buscarCompra")
            .value.toLowerCase();

        const estado = document.getElementById("filtroEstado")
            .value.toLowerCase();

        const filas = document.querySelectorAll(".fila-compra");

        filas.forEach(fila => {
            const contenido = fila.innerText.toLowerCase();
            const estadoFila = fila.cells[7].innerText.trim().toLowerCase();

            const coincideTexto = contenido.includes(texto);
            const coincideEstado = estado === "" || estadoFila === estado;

            fila.style.display =
                coincideTexto && coincideEstado ? "" : "none";
        });
    }
</script>

</body>
</html>

