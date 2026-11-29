<%-- 
    Document   : inicio
    Created on : 26 nov 2026, 0:26:31
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Inicio | DY Movie Planet</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #333;
        }

        /* NAVEGACIÓN */

        header {
            background: #07111f;
            padding: 18px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 18px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.15);
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .logo span {
            color: #4d55cc;
        }

        nav {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        nav a {
            color: white;
            text-decoration: none;
            padding: 11px 13px;
            border-radius: 7px;
            font-size: 14px;
            transition: 0.3s;
        }

        nav a:hover {
            background: #4d55cc;
        }

        nav .cerrar {
            background: #a92336;
        }

        nav .cerrar:hover {
            background: #801a29;
        }

        /* BIENVENIDA */

        .bienvenida {
            background: linear-gradient(120deg, #07111f, #211c84);
            color: white;
            padding: 65px 8%;
            min-height: 340px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .bienvenida h1 {
            font-size: 38px;
            margin-bottom: 18px;
        }

        .bienvenida h1 span {
            color: #8e94ff;
        }

        .bienvenida p {
            font-size: 17px;
            line-height: 1.7;
            max-width: 650px;
            color: #e0e3f7;
            margin-bottom: 25px;
        }

        .boton-principal {
            display: inline-block;
            width: fit-content;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            padding: 14px 25px;
            border-radius: 8px;
            font-weight: bold;
            transition: 0.3s;
        }

        .boton-principal:hover {
            background: #737bfa;
            transform: translateY(-2px);
        }

        /* CONTENIDO */

        .contenido {
            max-width: 1200px;
            margin: 45px auto;
            padding: 0 25px;
        }

        .titulo-seccion {
            text-align: center;
            margin-bottom: 35px;
        }

        .titulo-seccion h2 {
            color: #211c84;
            font-size: 29px;
            margin-bottom: 10px;
        }

        .titulo-seccion p {
            color: #777;
        }

        /* TARJETAS */

        .opciones {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
        }

        .tarjeta {
            background: white;
            padding: 30px 23px;
            border-radius: 13px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.06);
            transition: 0.3s;
            border-bottom: 4px solid #4d55cc;
        }

        .tarjeta:hover {
            transform: translateY(-6px);
            box-shadow: 0 9px 25px rgba(0,0,0,0.12);
        }

        .icono {
            font-size: 42px;
            margin-bottom: 18px;
        }

        .tarjeta h3 {
            color: #211c84;
            margin-bottom: 12px;
            font-size: 20px;
        }

        .tarjeta p {
            color: #777;
            line-height: 1.6;
            min-height: 50px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .boton-tarjeta {
            display: inline-block;
            background: #4d55cc;
            color: white;
            padding: 11px 20px;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
            font-size: 14px;
            transition: 0.3s;
        }

        .boton-tarjeta:hover {
            background: #211c84;
        }

        /* PIE DE PÁGINA */

        footer {
            background: #07111f;
            color: #ddd;
            text-align: center;
            padding: 25px 15px;
            margin-top: 55px;
            font-size: 13px;
        }

        footer span {
            color: #8e94ff;
        }

        /* RESPONSIVE */

        @media (max-width: 768px) {

            header {
                justify-content: center;
                text-align: center;
            }

            nav {
                justify-content: center;
            }

            .bienvenida {
                padding: 45px 7%;
            }

            .bienvenida h1 {
                font-size: 29px;
            }

        }

    </style>

</head>

<body>

    <!-- MENÚ PRINCIPAL -->

    <header>

        <div class="logo">
            DY <span>MOVIE PLANET</span>
        </div>

        <nav>

            <a href="<%= contexto %>/inicio.jsp">
                Inicio
            </a>

            <a href="<%= contexto %>/peliculas">
                Películas
            </a>

            <a href="<%= contexto %>/carrito">
                🛒 Carrito
            </a>

            <a href="<%= contexto %>/misBoletos">
                🎟️ Mis boletos
            </a>

            <a href="<%= contexto %>/historialCompras">
                📋 Historial
            </a>

            <a class="cerrar"
               href="<%= contexto %>/cerrarSesion">
                Cerrar sesión
            </a>

        </nav>

    </header>

    <!-- SECCIÓN DE BIENVENIDA -->

    <section class="bienvenida">

        <h1>
            ¡Bienvenido,
            <span><%= usuario.getNombre() %></span>!
        </h1>

        <p>
            Vive la experiencia del cine con DY Movie Planet.
            Explora nuestra cartelera, selecciona tus asientos,
            realiza tus compras y disfruta de tus películas favoritas.
        </p>

        <a href="<%= contexto %>/peliculas"
           class="boton-principal">

            Explorar cartelera

        </a>

    </section>

    <!-- OPCIONES DEL CLIENTE -->

    <main class="contenido">

        <div class="titulo-seccion">

            <h2>Tu espacio en DY Movie Planet</h2>

            <p>
                Administra tus compras y disfruta de todos nuestros servicios.
            </p>

        </div>

        <section class="opciones">

            <!-- PELÍCULAS -->

            <div class="tarjeta">

                <div class="icono">🎬</div>

                <h3>Cartelera</h3>

                <p>
                    Descubre las películas disponibles
                    y consulta sus funciones.
                </p>

                <a href="<%= contexto %>/peliculas"
                   class="boton-tarjeta">
                    Ver películas
                </a>

            </div>

            <!-- CARRITO -->

            <div class="tarjeta">

                <div class="icono">🛒</div>

                <h3>Mi carrito</h3>

                <p>
                    Consulta tus asientos seleccionados
                    y continúa con el proceso de compra.
                </p>

                <a href="<%= contexto %>/carrito"
                   class="boton-tarjeta">
                    Ir al carrito
                </a>

            </div>

            <!-- BOLETOS -->

            <div class="tarjeta">

                <div class="icono">🎟️</div>

                <h3>Mis boletos</h3>

                <p>
                    Consulta tus entradas confirmadas,
                    películas, horarios y asientos.
                </p>

                <a href="<%= contexto %>/misBoletos"
                   class="boton-tarjeta">
                    Ver mis boletos
                </a>

            </div>

            <!-- HISTORIAL -->

            <div class="tarjeta">

                <div class="icono">📋</div>

                <h3>Historial de compras</h3>

                <p>
                    Revisa tus compras anteriores,
                    métodos de pago y estados de transacción.
                </p>

                <a href="<%= contexto %>/historialCompras"
                   class="boton-tarjeta">
                    Consultar historial
                </a>

            </div>

        </section>

    </main>

    <!-- PIE DE PÁGINA -->

    <footer>

        <p>
            © 2026 <span>DY Movie Planet</span>.
            Todos los derechos reservados.
        </p>

        <p style="margin-top: 8px;">
            Tu experiencia comienza aquí.
        </p>

    </footer>

</body>

</html>
