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
            max-width: 1100px;
            width: 90%;
            margin: 40px auto;
            flex: 1;
        }

        .encabezado {
            text-align: center;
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

        /* MENSAJES */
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

        /* SALA */
        .contenedor-sala {
            background: white;
            padding: 40px 20px;
            border-radius: 16px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
        }

        .pantalla {
            width: 80%;
            max-width: 550px;
            margin: 0 auto 60px;
            padding: 15px;
            text-align: center;
            color: white;
            font-weight: bold;
            letter-spacing: 2px;
            background: linear-gradient(135deg, #211c84, #4d55cc);
            border-radius: 50% 50% 10px 10px;
            box-shadow: 0 8px 15px rgba(77,85,204,.2);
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

        /* ASIENTOS */
        .asiento {
            width: 52px;
            height: 48px;
            border: none;
            border-radius: 10px 10px 6px 6px;
            color: white;
            background: #239b63;
            font-weight: bold;
            cursor: pointer;
            transition: .2s;
        }

        .asiento:hover:not(:disabled) {
            transform: scale(1.08);
            box-shadow: 0 4px 10px rgba(35,155,99,.25);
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
            opacity: .75;
        }

        .asiento.preferente {
            border: 2px solid #e0a000;
        }

        .asiento.vip {
            border: 2px solid #a34bc2;
        }

        /* LEYENDA */
        .leyenda {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 22px;
            margin-top: 40px;
        }

        .leyenda-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #687386;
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

        /* RESUMEN */
        .resumen {
            margin-top: 25px;
            background: white;
            padding: 28px;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,.07);
            border: 1px solid #e8eaf2;
        }

        .resumen h2 {
            color: #07111f;
            margin-bottom: 18px;
            font-size: 22px;
        }

        .resumen p {
            color: #687386;
            margin-bottom: 12px;
        }

        #listaSeleccionados {
            color: #4d55cc;
            font-weight: bold;
            min-height: 20px;
        }

        /* BOTÓN */
        .boton-continuar {
            display: block;
            width: 100%;
            padding: 14px;
            margin-top: 20px;
            background: #4d55cc;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: .3s;
        }

        .boton-continuar:hover:not(:disabled) {
            background: #383fa8;
            transform: translateY(-2px);
        }

        .boton-continuar:disabled {
            background: #aaa;
            cursor: not-allowed;
        }

        /* SIN ASIENTOS */
        .mensaje-vacio {
            text-align: center;
            padding: 40px 20px;
            color: #687386;
        }

        .mensaje-vacio h2 {
            color: #07111f;
            margin-bottom: 12px;
        }

        .regresar {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 22px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: .3s;
        }

        .regresar:hover {
            background: #383fa8;
        }

        /* FOOTER */
        footer {
            background: #07111f;
            color: #aab2c2;
            text-align: center;
            padding: 22px;
            font-size: 13px;
        }

        @media(max-width: 650px) {
            header {
                padding: 20px 5%;
                justify-content: center;
            }

            nav {
                justify-content: center;
                gap: 13px;
            }

            main {
                width: 94%;
                margin: 30px auto;
            }

            .asiento {
                width: 40px;
                height: 42px;
                font-size: 12px;
            }

            .fila {
                gap: 7px;
            }

            .contenedor-sala {
                padding: 30px 8px;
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
        <h1>Selecciona tus asientos</h1>

        <p>
            Elige los lugares que deseas ocupar durante la función.
            Puedes seleccionar uno o varios asientos.
        </p>
    </section>

    <% if (mensajeReserva != null) { %>

        <div class="mensaje <%= mensajeReserva.startsWith("¡Reservación")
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
                <h2>No hay asientos disponibles</h2>
                <p>No encontramos asientos para esta función.</p>
            </div>

        <% } %>

    </section>

    <section class="resumen">

        <h2>Resumen de selección</h2>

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

    <a class="regresar" href="<%= contextPath %>/peliculas">
        Regresar a películas
    </a>

</main>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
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

