<%-- 
    Document   : asientos
    Created on : 28 nov 2026, 18:10:58
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Asiento"%>

<%
    List<Asiento> asientos =
            (List<Asiento>) request.getAttribute("asientos");

    Long idFuncion =
            (Long) request.getAttribute("idFuncion");

    String contextPath = request.getContextPath();

    String mensajeReserva =
            (String) session.getAttribute("mensajeReserva");

    if (mensajeReserva != null) {
        session.removeAttribute("mensajeReserva");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Seleccionar asientos | DY Movie Planet</title>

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
        }

        header a:hover {
            background: #6973ed;
        }

        main {
            max-width: 1000px;
            width: 90%;
            margin: 40px auto;
        }

        .encabezado {
            text-align: center;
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
            padding: 15px 20px;
            margin-bottom: 25px;
            border-radius: 10px;
            font-size: 14px;
            line-height: 1.5;
        }

        .mensaje.exito {
            background: #e1f5e9;
            color: #176b3a;
            border: 1px solid #a6dfba;
        }

        .mensaje.error {
            background: #fde8e8;
            color: #a12626;
            border: 1px solid #efb4b4;
        }

        .contenedor-sala {
            background: white;
            padding: 35px 20px;
            border-radius: 18px;
            box-shadow: 0 5px 20px #00000012;
        }

        .pantalla {
            width: 80%;
            max-width: 550px;
            margin: 0 auto 55px;
            padding: 15px;
            text-align: center;
            color: white;
            font-weight: bold;
            background: #211c84;
            border-radius: 50% 50% 10px 10px;
            box-shadow: 0 8px 15px #211c8433;
        }

        .filas {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 22px;
        }

        .fila {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .nombre-fila {
            width: 25px;
            font-weight: bold;
            color: #211c84;
        }

        .asiento {
            width: 52px;
            height: 48px;
            border: none;
            border-radius: 10px 10px 6px 6px;
            color: white;
            background: #239b63;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .asiento:hover:not(:disabled) {
            transform: scale(1.08);
        }

        .asiento.seleccionado {
            background: #4d55cc;
            outline: 3px solid #a5a9ff;
        }

        .asiento.reservado,
        .asiento.ocupado,
        .asiento.inactivo {
            background: #888;
            cursor: not-allowed;
            opacity: 0.75;
        }

        .asiento.preferente {
            border: 2px solid #e0a000;
        }

        .asiento.vip {
            border: 2px solid #a34bc2;
        }

        .leyenda {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 22px;
            margin-top: 35px;
        }

        .leyenda-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #555;
        }

        .color {
            width: 17px;
            height: 17px;
            border-radius: 5px;
        }

        .disponible-color {
            background: #239b63;
        }

        .seleccionado-color {
            background: #4d55cc;
        }

        .ocupado-color {
            background: #888;
        }

        .resumen {
            margin-top: 25px;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000012;
        }

        .resumen h3 {
            margin-bottom: 15px;
        }

        .resumen p {
            color: #555;
            margin-bottom: 10px;
        }

        #listaSeleccionados {
            color: #211c84;
            font-weight: bold;
            min-height: 20px;
        }

        .boton-continuar {
            display: block;
            width: 100%;
            padding: 14px;
            margin-top: 20px;
            background: #211c84;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .boton-continuar:hover:not(:disabled) {
            background: #4d55cc;
        }

        .boton-continuar:disabled {
            background: #aaa;
            cursor: not-allowed;
        }

        .mensaje-vacio {
            text-align: center;
            padding: 35px;
            color: #777;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }

        @media (max-width: 500px) {
            .asiento {
                width: 40px;
                height: 42px;
                font-size: 12px;
            }

            .fila {
                gap: 7px;
            }

            .contenedor-sala {
                padding: 25px 8px;
            }

            .encabezado h2 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>DY Movie Planet</h1>

    <a href="<%= contextPath %>/peliculas">
        Regresar
    </a>
</header>

<main>

    <section class="encabezado">
        <h2>Selecciona tus asientos</h2>
        <p>Elige los lugares que deseas ocupar durante la función.</p>
    </section>

    <% if (mensajeReserva != null) { %>

        <div class="mensaje
            <%= mensajeReserva.startsWith("¡Reservación")
                    ? "exito" : "error" %>">

            <%= mensajeReserva %>

        </div>

    <% } %>

    <section class="contenedor-sala">

        <div class="pantalla">
            PANTALLA
        </div>

        <% if (asientos != null && !asientos.isEmpty()) { %>

            <div class="filas">

                <%
                    String filaActual = "";

                    for (Asiento asiento : asientos) {

                        String disponibilidad =
                                asiento.getDisponibilidad();

                        String clase = "";

                        boolean bloqueado =
                                !"DISPONIBLE".equals(disponibilidad);

                        if ("OCUPADO".equals(disponibilidad)) {
                            clase = "ocupado";
                        } else if ("RESERVADO".equals(disponibilidad)) {
                            clase = "reservado";
                        }

                        String tipo = asiento.getTipo();

                        if ("PREFERENTE".equals(tipo)) {
                            clase += " preferente";
                        } else if ("VIP".equals(tipo)) {
                            clase += " vip";
                        }

                        if (!filaActual.equals(asiento.getFila())) {

                            if (!filaActual.isEmpty()) {
                %>
                                </div>
                <%
                            }

                            filaActual = asiento.getFila();
                %>

                            <div class="fila">
                                <span class="nombre-fila">
                                    <%= filaActual %>
                                </span>

                <%
                        }
                %>

                        <button
                            type="button"
                            class="asiento <%= clase %>"
                            data-id="<%= asiento.getIdAsiento() %>"
                            data-nombre="<%= asiento.getNombreAsiento() %>"
                            <%= bloqueado ? "disabled" : "" %>
                            title="<%= disponibilidad %>">

                            <%= asiento.getNumero() %>

                        </button>

                <%
                    }

                    if (!filaActual.isEmpty()) {
                %>
                        </div>
                <% } %>

            </div>

            <div class="leyenda">

                <div class="leyenda-item">
                    <span class="color disponible-color"></span>
                    Disponible
                </div>

                <div class="leyenda-item">
                    <span class="color seleccionado-color"></span>
                    Seleccionado
                </div>

                <div class="leyenda-item">
                    <span class="color ocupado-color"></span>
                    Ocupado o reservado
                </div>

            </div>

        <% } else { %>

            <div class="mensaje-vacio">
                <h3>No hay asientos disponibles</h3>
                <p>No encontramos asientos para esta función.</p>
            </div>

        <% } %>

    </section>

    <section class="resumen">

        <h3>Resumen de selección</h3>

        <p>Asientos seleccionados:</p>

        <p id="listaSeleccionados">Ninguno</p>

        <p>
            Cantidad de asientos:
            <strong id="cantidad">0</strong>
        </p>

        <% if (idFuncion != null
                && asientos != null
                && !asientos.isEmpty()) { %>

            <form
                action="<%= contextPath %>/reservar"
                method="POST"
                id="formReservacion">

                <input
                    type="hidden"
                    name="idFuncion"
                    value="<%= idFuncion %>">

                <div id="asientosFormulario"></div>

                <button
                    type="submit"
                    class="boton-continuar"
                    id="btnContinuar"
                    disabled>

                    Continuar

                </button>

            </form>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026
</footer>

<script>
    const asientosSeleccionados = new Map();

    const botones = document.querySelectorAll(
        ".asiento:not(:disabled)"
    );

    const lista = document.getElementById(
        "listaSeleccionados"
    );

    const cantidad = document.getElementById(
        "cantidad"
    );

    const btnContinuar = document.getElementById(
        "btnContinuar"
    );

    const formulario = document.getElementById(
        "formReservacion"
    );

    const contenedor = document.getElementById(
        "asientosFormulario"
    );

    function actualizarResumen() {

        const nombres = Array.from(
            asientosSeleccionados.values()
        );

        lista.textContent = nombres.length > 0
            ? nombres.join(", ")
            : "Ninguno";

        cantidad.textContent = nombres.length;

        if (btnContinuar) {
            btnContinuar.disabled = nombres.length === 0;
        }
    }

    botones.forEach(function(boton) {

        boton.addEventListener("click", function() {

            const id = boton.dataset.id;
            const nombre = boton.dataset.nombre;

            if (asientosSeleccionados.has(id)) {

                asientosSeleccionados.delete(id);
                boton.classList.remove("seleccionado");

            } else {

                asientosSeleccionados.set(id, nombre);
                boton.classList.add("seleccionado");

            }

            actualizarResumen();
        });

    });

    if (formulario) {

        formulario.addEventListener("submit", function(event) {

            contenedor.innerHTML = "";

            if (asientosSeleccionados.size === 0) {

                event.preventDefault();

                alert("Selecciona al menos un asiento.");

                return;
            }

            asientosSeleccionados.forEach(function(nombre, id) {

                const input = document.createElement("input");

                input.type = "hidden";
                input.name = "asientos";
                input.value = id;

                contenedor.appendChild(input);

            });

            btnContinuar.disabled = true;
            btnContinuar.textContent = "Procesando reservación...";

        });
    }

    actualizarResumen();
</script>

</body>
</html>


