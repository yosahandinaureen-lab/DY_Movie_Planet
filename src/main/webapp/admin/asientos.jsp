<%-- 
    Document   : asientos
    Created on : 2 dic 2026, 22:31:46
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.LinkedHashMap"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Usuario"%>
<%@page import="modelo.Asiento"%>

<%
    Usuario administrador = (Usuario) session.getAttribute("usuario");

    if (administrador == null || administrador.getIdRol() != 2
            || !"ACTIVO".equals(administrador.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String[] sala = (String[]) request.getAttribute("sala");

    List<Asiento> asientos =
            (List<Asiento>) request.getAttribute("asientos");

    int totalAsientos = request.getAttribute("totalAsientos") != null
            ? (Integer) request.getAttribute("totalAsientos") : 0;

    String contexto = request.getContextPath();
    String mensaje = request.getParameter("mensaje");

    int disponibles = 0;
    int inactivos = 0;
    int normales = 0;
    int preferentes = 0;
    int vip = 0;

    Map<String, List<Asiento>> filas =
            new LinkedHashMap<>();

    if (asientos != null) {
        for (Asiento asiento : asientos) {

            if ("DISPONIBLE".equals(asiento.getDisponibilidad())) {
                disponibles++;
            } else if ("INACTIVO".equals(asiento.getDisponibilidad())) {
                inactivos++;
            }

            if ("NORMAL".equals(asiento.getTipo())) {
                normales++;
            } else if ("PREFERENTE".equals(asiento.getTipo())) {
                preferentes++;
            } else if ("VIP".equals(asiento.getTipo())) {
                vip++;
            }

            if (!filas.containsKey(asiento.getFila())) {
                filas.put(asiento.getFila(), new ArrayList<Asiento>());
            }

            filas.get(asiento.getFila()).add(asiento);
        }
    }

    int capacidad = 0;

    if (sala != null) {
        capacidad = Integer.parseInt(sala[2]);
    }

    int maxFilas = Math.min(26, capacidad);
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Administración de asientos | DY Movie Planet</title>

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
            max-width: 1200px;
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

        .boton-secundario {
            background: #e9eaff;
            color: #4149b5;
        }

        .boton-secundario:hover {
            background: #d9dcff;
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

        .tarjeta.disponibles h2 {
            color: #23834d;
        }

        .tarjeta.inactivos h2 {
            color: #c03939;
        }

        .tarjeta.preferentes h2 {
            color: #986a12;
        }

        .tabla-contenedor {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 5px 20px rgba(0,0,0,.04);
            margin-bottom: 25px;
        }

        .tabla-contenedor h2 {
            font-size: 19px;
            margin-bottom: 20px;
            color: #172033;
        }

        .informacion-sala {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
        }

        .dato {
            background: #f4f5fb;
            padding: 16px;
            border-radius: 9px;
        }

        .dato span {
            display: block;
            color: #687386;
            font-size: 12px;
            margin-bottom: 7px;
        }

        .dato strong {
            color: #172033;
            font-size: 17px;
        }

        .formulario-generar {
            max-width: 550px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #dfe1eb;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        input:focus {
            border-color: #4d55cc;
        }

        .ayuda {
            color: #687386;
            font-size: 12px;
            margin-top: 7px;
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

        .pantalla {
            background: #07111f;
            color: white;
            text-align: center;
            padding: 13px;
            border-radius: 50% 50% 8px 8px;
            max-width: 600px;
            margin: 0 auto 35px;
            font-size: 13px;
            letter-spacing: 3px;
        }

        .distribucion {
            overflow-x: auto;
            padding: 15px 0;
        }

        .fila-asientos {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-bottom: 15px;
            min-width: 350px;
        }

        .nombre-fila {
            width: 25px;
            font-weight: bold;
            color: #687386;
            text-align: center;
        }

        .asiento {
            width: 42px;
            height: 42px;
            border-radius: 9px 9px 5px 5px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 11px;
            font-weight: bold;
            border: 1px solid transparent;
        }

        .asiento.normal {
            background: #e9eaff;
            color: #4149b5;
            border-color: #cdd0ff;
        }

        .asiento.preferente {
            background: #fff3d9;
            color: #986a12;
            border-color: #f4d99d;
        }

        .asiento.vip {
            background: #f1e5ff;
            color: #783ab5;
            border-color: #ddc5fa;
        }

        .asiento.inactivo {
            background: #ffe5e5;
            color: #c03939;
            border-color: #ffcaca;
        }

        .leyenda {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .leyenda-item {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 12px;
            color: #687386;
        }

        .color-leyenda {
            width: 13px;
            height: 13px;
            border-radius: 4px;
        }

        .vacio {
            text-align: center;
            color: #687386;
            padding: 30px;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media(max-width: 850px) {
            .resumen {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 650px) {
            .encabezado {
                align-items: flex-start;
            }

            h1 {
                font-size: 23px;
            }

            .resumen {
                gap: 10px;
            }

            .tarjeta {
                padding: 15px;
            }

            .tarjeta h2 {
                font-size: 23px;
            }

            .informacion-sala {
                grid-template-columns: 1fr;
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

    <a href="<%= contexto %>/admin/salas" class="volver">
        ← Volver a salas
    </a>
</header>

<main>

    <% if (sala == null) { %>

        <div class="mensaje mensaje-error">
            No se encontró la información de la sala.
        </div>

    <% } else { %>

        <div class="encabezado">
            <div>
                <h1>Administración de asientos</h1>
                <p class="subtitulo">
                    Consulta y administra los asientos de la sala seleccionada.
                </p>
            </div>

            <a href="<%= contexto %>/admin/salas"
               class="boton boton-secundario">
                Volver a salas
            </a>
        </div>

        <% if ("generados".equals(mensaje)) { %>
            <div class="mensaje">
                Los asientos se generaron correctamente.
            </div>
        <% } else if ("yaTieneAsientos".equals(mensaje)) { %>
            <div class="mensaje mensaje-error">
                Esta sala ya tiene asientos registrados.
            </div>
        <% } else if ("noGenerados".equals(mensaje)) { %>
            <div class="mensaje mensaje-error">
                No fue posible generar los asientos.
            </div>
        <% } else if ("filasInvalidas".equals(mensaje)) { %>
            <div class="mensaje mensaje-error">
                La cantidad de filas no es válida para esta sala.
            </div>
        <% } %>

        <section class="tabla-contenedor">

            <h2>Información de la sala</h2>

            <div class="informacion-sala">

                <div class="dato">
                    <span>Nombre de la sala</span>
                    <strong><%= sala[1] %></strong>
                </div>

                <div class="dato">
                    <span>Capacidad registrada</span>
                    <strong><%= sala[2] %> asientos</strong>
                </div>

                <div class="dato">
                    <span>Tipo de sala</span>
                    <strong><%= sala[3] %></strong>
                </div>

            </div>

        </section>

        <section class="resumen">

            <div class="tarjeta total">
                <p>Total de asientos</p>
                <h2><%= totalAsientos %></h2>
            </div>

            <div class="tarjeta disponibles">
                <p>Disponibles</p>
                <h2><%= disponibles %></h2>
            </div>

            <div class="tarjeta inactivos">
                <p>Inactivos</p>
                <h2><%= inactivos %></h2>
            </div>

            <div class="tarjeta preferentes">
                <p>Preferentes y VIP</p>
                <h2><%= preferentes + vip %></h2>
            </div>

        </section>

        <% if (totalAsientos == 0) { %>

            <section class="tabla-contenedor">

                <h2>Generar asientos</h2>

                <p class="subtitulo" style="margin-bottom:22px;">
                    Configura la cantidad de filas para distribuir
                    automáticamente los <strong><%= capacidad %></strong>
                    asientos de esta sala.
                </p>

                <form class="formulario-generar"
                      action="<%= contexto %>/admin/asientos"
                      method="POST"
                      onsubmit="return confirm('¿Deseas generar los asientos de esta sala?');">

                    <input type="hidden"
                           name="accion"
                           value="generar">

                    <input type="hidden"
                           name="idSala"
                           value="<%= sala[0] %>">

                    <div class="form-group">

                        <label for="cantidadFilas">
                            Cantidad de filas
                        </label>

                        <input type="number"
                               name="cantidadFilas"
                               id="cantidadFilas"
                               min="1"
                               max="<%= maxFilas %>"
                               required>

                        <p class="ayuda">
                            Puedes utilizar entre 1 y <%= maxFilas %> filas.
                        </p>

                    </div>

                    <button type="submit" class="boton">
                        Generar asientos
                    </button>

                </form>

            </section>

        <% } else { %>

            <section class="tabla-contenedor">

                <h2>Distribución de asientos</h2>

                <div class="pantalla">
                    PANTALLA
                </div>

                <% if (filas.isEmpty()) { %>

                    <div class="vacio">
                        No hay asientos para mostrar.
                    </div>

                <% } else { %>

                    <div class="distribucion">

                        <% for (String nombreFila : filas.keySet()) { %>

                            <div class="fila-asientos">

                                <span class="nombre-fila">
                                    <%= nombreFila %>
                                </span>

                                <% for (Asiento asiento : filas.get(nombreFila)) { %>

                                    <%
                                        String clase = "normal";

                                        if ("PREFERENTE".equals(asiento.getTipo())) {
                                            clase = "preferente";
                                        } else if ("VIP".equals(asiento.getTipo())) {
                                            clase = "vip";
                                        }

                                        if ("INACTIVO".equals(
                                                asiento.getDisponibilidad())) {
                                            clase = "inactivo";
                                        }
                                    %>

                                    <div class="asiento <%= clase %>"
                                         title="Asiento <%= asiento.getNombreAsiento() %> - <%= asiento.getTipo() %> - <%= asiento.getDisponibilidad() %>">

                                        <%= asiento.getNombreAsiento() %>

                                    </div>

                                <% } %>

                            </div>

                        <% } %>

                    </div>

                    <div class="leyenda">

                        <div class="leyenda-item">
                            <span class="color-leyenda"
                                  style="background:#e9eaff;"></span>
                            Normal
                        </div>

                        <div class="leyenda-item">
                            <span class="color-leyenda"
                                  style="background:#fff3d9;"></span>
                            Preferente
                        </div>

                        <div class="leyenda-item">
                            <span class="color-leyenda"
                                  style="background:#f1e5ff;"></span>
                            VIP
                        </div>

                        <div class="leyenda-item">
                            <span class="color-leyenda"
                                  style="background:#ffe5e5;"></span>
                            Inactivo
                        </div>

                    </div>

                <% } %>

            </section>

        <% } %>

    <% } %>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>

