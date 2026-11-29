<%-- 
    Document   : pagoPendiente
    Created on : 28 nov 2026, 19:23:11
    Author     : yosah
--%>


```jsp
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Object compra = session.getAttribute("idCompra");

    if (compra == null) {
        response.sendRedirect(request.getContextPath() + "/carrito.jsp");
        return;
    }

    String idCompra = compra.toString();

    String errorConfirmacion =
            (String) session.getAttribute("errorConfirmacion");

    session.removeAttribute("errorConfirmacion");

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Pago pendiente | DY Movie Planet</title>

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

        /* CONTENIDO */

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 55px 20px;
        }

        .contenedor {
            width: 100%;
            max-width: 580px;
            background: white;
            padding: 42px 35px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(15,23,42,0.08);
        }

        .icono {
            width: 90px;
            height: 90px;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #fff3cd;
            color: #d69e00;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 43px;
        }

        h1 {
            color: #172033;
            font-size: 27px;
            margin-bottom: 15px;
        }

        .descripcion {
            color: #687386;
            line-height: 1.7;
            margin-bottom: 20px;
            font-size: 15px;
        }

        .estado {
            display: inline-block;
            padding: 9px 18px;
            background: #fff3cd;
            color: #856404;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 22px;
        }

        .compra {
            background: #f4f5fb;
            border: 1px solid #e5e7f0;
            padding: 19px;
            border-radius: 12px;
            margin: 22px 0;
        }

        .compra span {
            display: block;
            color: #687386;
            font-size: 13px;
            margin-bottom: 7px;
        }

        .compra strong {
            color: #4d55cc;
            font-size: 23px;
        }

        .error {
            color: #c62828;
            background: #ffe5e5;
            border: 1px solid #ffcaca;
            padding: 13px;
            border-radius: 9px;
            margin: 18px 0;
            line-height: 1.5;
            font-size: 14px;
        }

        .nota-info {
            background: #f0f1ff;
            border-left: 4px solid #4d55cc;
            padding: 14px;
            border-radius: 8px;
            color: #4b528f;
            text-align: left;
            font-size: 13px;
            line-height: 1.6;
            margin-top: 20px;
        }

        /* BOTONES */

        .formulario {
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
            border: none;
            cursor: pointer;
            font-size: 15px;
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
            transition: 0.3s;
        }

        .boton-secundario:hover {
            background: #f0f1ff;
        }

        .regresar {
            margin-top: 15px;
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

    <!-- CONTENIDO PRINCIPAL -->
    <main>
        <div class="contenedor">

            <div class="icono">⌛</div>

            <h1>¡Compra registrada!</h1>

            <% if (errorConfirmacion != null) { %>
                <div class="error">
                    <strong>No fue posible confirmar el pago.</strong><br>
                    <%= errorConfirmacion %>
                </div>
            <% } %>

            <div class="estado">
                Pago pendiente
            </div>

            <p class="descripcion">
                Tu compra se registró correctamente en
                <strong>DY Movie Planet</strong>.
                Estamos esperando la confirmación del pago.
            </p>

            <div class="compra">
                <span>NÚMERO DE COMPRA</span>
                <strong>#<%= idCompra %></strong>
            </div>

            <p class="descripcion">
                Una vez confirmado el pago, podrás consultar y obtener
                tus boletos desde la sección <strong>Mis boletos</strong>.
            </p>

            <div class="nota-info">
                <strong>Importante:</strong>
                Esta operación utiliza un pago simulado con fines de prueba.
                No se realizará ningún cargo bancario real.
            </div>

            <!-- FORMULARIO DE CONFIRMACIÓN -->
            <form class="formulario"
                  action="<%= contexto %>/confirmarPago"
                  method="post">

                <button type="submit" class="boton">
                    Confirmar pago simulado
                </button>

            </form>

            <!-- REGRESAR AL INICIO -->
            <div class="regresar">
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
