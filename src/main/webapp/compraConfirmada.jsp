<%-- 
    Document   : compraConfirmada
    Created on : 28 nov 2026, 19:42:45
    Author     : yosah
--%>


```jsp
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    Object compra = session.getAttribute("compraConfirmada");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    if (compra == null) {
        response.sendRedirect(request.getContextPath() + "/inicio.jsp");
        return;
    }

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Compra confirmada | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f4f5fb;
            color: #172033;
            display: flex;
            flex-direction: column;
        }

        /* ENCABEZADO */

        header {
            background: #07111f;
            color: white;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.15);
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: white;
            text-decoration: none;
        }

        .logo span {
            color: #777ff0;
        }

        nav {
            display: flex;
            align-items: center;
            gap: 22px;
            flex-wrap: wrap;
        }

        nav a {
            color: #e5e7eb;
            text-decoration: none;
            font-size: 14px;
            transition: 0.3s;
        }

        nav a:hover {
            color: #777ff0;
        }

        /* CONTENIDO PRINCIPAL */

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 55px 20px;
        }

        .contenedor {
            max-width: 580px;
            width: 100%;
            padding: 42px 35px;
            background: white;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(15,23,42,0.08);
        }

        .icono {
            width: 95px;
            height: 95px;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #d9f7e5;
            color: #198754;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 48px;
            font-weight: bold;
        }

        h1 {
            color: #172033;
            font-size: 28px;
            margin-bottom: 15px;
        }

        .descripcion {
            color: #687386;
            line-height: 1.7;
            margin-bottom: 18px;
            font-size: 15px;
        }

        .estado {
            display: inline-block;
            background: #d9f7e5;
            color: #198754;
            padding: 9px 18px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 22px;
        }

        .compra {
            background: #f4f5fb;
            border: 1px solid #e5e7f0;
            padding: 20px;
            border-radius: 12px;
            margin: 22px 0;
        }

        .compra span {
            display: block;
            color: #687386;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .compra strong {
            color: #4d55cc;
            font-size: 24px;
        }

        .mensaje {
            background: #f0f1ff;
            border-left: 4px solid #4d55cc;
            padding: 14px;
            border-radius: 8px;
            color: #4b528f;
            text-align: left;
            font-size: 13px;
            line-height: 1.6;
            margin: 22px 0;
        }

        /* BOTONES */

        .acciones {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .boton {
            display: inline-block;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            padding: 14px 24px;
            border-radius: 9px;
            font-weight: bold;
            font-size: 14px;
            transition: 0.3s;
        }

        .boton:hover {
            background: #373eaa;
            transform: translateY(-2px);
        }

        .boton-secundario {
            display: inline-block;
            color: #4d55cc;
            background: white;
            border: 1px solid #4d55cc;
            text-decoration: none;
            padding: 13px 24px;
            border-radius: 9px;
            font-weight: bold;
            font-size: 14px;
            transition: 0.3s;
        }

        .boton-secundario:hover {
            background: #f0f1ff;
        }

        .nota {
            font-size: 12px;
            color: #9299a8;
            margin-top: 28px;
        }

        /* PIE DE PÁGINA */

        footer {
            background: #07111f;
            color: #aab2c0;
            text-align: center;
            padding: 20px;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            header {
                justify-content: center;
                text-align: center;
            }

            nav {
                justify-content: center;
                gap: 13px;
            }

            .contenedor {
                padding: 32px 22px;
            }

            h1 {
                font-size: 23px;
            }

            .acciones {
                flex-direction: column;
            }

            .boton,
            .boton-secundario {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <!-- ENCABEZADO -->
    <header>
        <a href="<%= contexto %>/inicio.jsp" class="logo">
            DY <span>Movie Planet</span>
        </a>

        <nav>
            <a href="<%= contexto %>/inicio.jsp">Inicio</a>
            <a href="<%= contexto %>/peliculas">Cartelera</a>
            <a href="<%= contexto %>/carrito">Mi carrito</a>
            <a href="<%= contexto %>/misBoletos">Mis boletos</a>
            <a href="<%= contexto %>/historialCompras">Historial</a>
            <a href="<%= contexto %>/cerrarSesion">Cerrar sesión</a>
        </nav>
    </header>

    <!-- CONTENIDO -->
    <main>
        <div class="contenedor">

            <div class="icono">✓</div>

            <h1>¡Compra confirmada!</h1>

            <div class="estado">
                ✓ Pago aprobado
            </div>

            <p class="descripcion">
                Tu compra se confirmó correctamente.
                Tus boletos han sido registrados en
                <strong>DY Movie Planet</strong>.
            </p>

            <div class="compra">
                <span>NÚMERO DE COMPRA</span>
                <strong>#<%= compra %></strong>
            </div>

            <p class="descripcion">
                ¡Gracias por elegirnos! Esperamos que disfrutes
                tu película y tengas una excelente experiencia.
            </p>

            <div class="mensaje">
                <strong>¡Tus boletos ya están disponibles!</strong><br>
                Puedes consultarlos en la sección
                <strong>Mis boletos</strong>, donde encontrarás
                la información de tu función y tus asientos.
            </div>

            <div class="acciones">

                <a class="boton"
                   href="<%= contexto %>/misBoletos">
                    Ver mis boletos
                </a>

                <a class="boton-secundario"
                   href="<%= contexto %>/inicio.jsp">
                    Volver al inicio
                </a>

            </div>

            <div class="nota">
                DY Movie Planet | Tu experiencia comienza aquí.
            </div>

        </div>
    </main>

    <!-- PIE DE PÁGINA -->
    <footer>
        © 2026 DY Movie Planet. Todos los derechos reservados.
    </footer>

</body>
</html>

