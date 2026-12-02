<%-- 
    Document   : dashboard
    Created on : 1 dic 2026, 16:20:15
    Author     : yosah
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2
            || !"ACTIVO".equals(usuario.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    long peliculas = request.getAttribute("totalPeliculas") != null
            ? (Long) request.getAttribute("totalPeliculas") : 0L;

    long funciones = request.getAttribute("totalFunciones") != null
            ? (Long) request.getAttribute("totalFunciones") : 0L;

    long usuarios = request.getAttribute("totalUsuarios") != null
            ? (Long) request.getAttribute("totalUsuarios") : 0L;

    long compras = request.getAttribute("totalCompras") != null
            ? (Long) request.getAttribute("totalCompras") : 0L;

    BigDecimal ingresos = request.getAttribute("ingresos") != null
            ? (BigDecimal) request.getAttribute("ingresos") : BigDecimal.ZERO;

    NumberFormat moneda =
            NumberFormat.getCurrencyInstance(new Locale("es", "MX"));

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Administración | DY Movie Planet</title>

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
            min-height: 100vh;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* MENU LATERAL */

        .sidebar {
            width: 255px;
            background: #07111f;
            color: white;
            padding: 25px 16px;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
        }

        .logo {
            font-size: 22px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 10px;
        }

        .logo span {
            color: #777ff0;
        }

        .admin-label {
            text-align: center;
            color: #aab2c0;
            font-size: 12px;
            margin-bottom: 35px;
        }

        .menu-titulo {
            color: #8993a5;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin: 12px 12px;
        }

        .menu a {
            display: block;
            padding: 13px 14px;
            color: #dce2ed;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            margin-bottom: 6px;
            transition: .3s;
        }

        .menu a:hover,
        .menu a.activo {
            background: #252d50;
            color: white;
        }

        .menu a.activo {
            border-left: 4px solid #777ff0;
        }

        .salir {
            margin-top: auto;
            padding-top: 25px;
            border-top: 1px solid #273246;
        }

        .salir a {
            display: block;
            text-decoration: none;
            color: #ffb4b4;
            padding: 13px;
            border-radius: 8px;
        }

        .salir a:hover {
            background: #33202a;
        }

        /* CONTENIDO */

        .contenido {
            flex: 1;
            min-width: 0;
        }

        .topbar {
            background: white;
            padding: 20px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,.04);
            gap: 15px;
        }

        .topbar h2 {
            font-size: 21px;
            color: #172033;
        }

        .perfil {
            color: #687386;
            font-size: 14px;
        }

        .perfil strong {
            color: #4d55cc;
        }

        main {
            padding: 35px;
        }

        .bienvenida {
            margin-bottom: 30px;
        }

        .bienvenida h1 {
            font-size: 28px;
            margin-bottom: 9px;
            color: #172033;
        }

        .bienvenida p {
            color: #687386;
            font-size: 14px;
            line-height: 1.5;
        }

        /* ESTADISTICAS */

        .estadisticas {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
            margin-bottom: 35px;
        }

        .tarjeta {
            background: white;
            padding: 23px;
            border-radius: 13px;
            border: 1px solid #e8eaf2;
            box-shadow: 0 4px 15px rgba(0,0,0,.04);
        }

        .tarjeta .icono {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f0f1ff;
            color: #4d55cc;
            border-radius: 11px;
            font-size: 22px;
            margin-bottom: 17px;
        }

        .tarjeta h3 {
            font-size: 26px;
            color: #172033;
            margin-bottom: 6px;
        }

        .tarjeta p {
            color: #687386;
            font-size: 13px;
        }

        /* MODULOS */

        .seccion-titulo {
            margin-bottom: 18px;
            font-size: 20px;
            color: #172033;
        }

        .modulos {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
        }

        .modulo {
            background: white;
            padding: 23px;
            border-radius: 13px;
            border: 1px solid #e8eaf2;
            text-decoration: none;
            color: #172033;
            transition: .3s;
            box-shadow: 0 4px 15px rgba(0,0,0,.04);
        }

        .modulo:hover {
            transform: translateY(-4px);
            border-color: #777ff0;
            box-shadow: 0 8px 22px rgba(77,85,204,.10);
        }

        .modulo .icono {
            font-size: 25px;
            margin-bottom: 14px;
            color: #4d55cc;
        }

        .modulo h3 {
            font-size: 16px;
            margin-bottom: 8px;
        }

        .modulo p {
            color: #687386;
            font-size: 13px;
            line-height: 1.5;
        }

        footer {
            padding: 20px;
            text-align: center;
            color: #9299a8;
            font-size: 12px;
        }
        
        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media(max-width: 1050px) {
            .estadisticas {
                grid-template-columns: repeat(2, 1fr);
            }

            .modulos {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 700px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
            }

            .menu {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 5px;
            }

            .menu-titulo {
                margin-top: 15px;
            }

            .salir {
                margin-top: 15px;
            }

            .topbar {
                padding: 18px;
                flex-wrap: wrap;
            }

            main {
                padding: 22px 16px;
            }

            .estadisticas,
            .modulos {
                grid-template-columns: 1fr;
            }

            .bienvenida h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- MENU LATERAL -->
    <aside class="sidebar">

        <div class="logo">
            DY <span>Movie Planet</span>
        </div>

        <div class="admin-label">
            PANEL DE ADMINISTRACIÓN
        </div>

        <div class="menu-titulo">Principal</div>

        <nav class="menu">

            <a href="<%= contexto %>/admin/dashboard" class="activo">
                ▦ Dashboard
            </a>

            <a href="<%= contexto %>/admin/peliculas">
                🎬 Películas
            </a>

            <a href="<%= contexto %>/admin/funciones">
                📅 Funciones
            </a>

            <a href="<%= contexto %>/admin/salas">
                💺 Salas y asientos
            </a>

            <a href="<%= contexto %>/admin/usuarios">
                👥 Usuarios
            </a>

            <a href="<%= contexto %>/admin/promociones">
                🏷 Promociones
            </a>

            <a href="<%= contexto %>/admin/compras">
                🎟 Compras y boletos
            </a>

            <a href="<%= contexto %>/admin/reportes">
                📊 Reportes
            </a>

        </nav>

        <div class="salir">
            <a href="<%= contexto %>/inicio.jsp">
                ← Ir a la página del cine
            </a>

            <a href="<%= contexto %>/cerrarSesion">
                ↪ Cerrar sesión
            </a>
        </div>

    </aside>

    <!-- CONTENIDO -->
    <div class="contenido">

        <header class="topbar">

            <h2>Dashboard</h2>

            <div class="perfil">
                Bienvenido, <strong><%= usuario.getNombre() %></strong>
                | Administrador
            </div>

        </header>

        <main>

            <section class="bienvenida">
                <h1>¡Hola, <%= usuario.getNombre() %>!</h1>

                <p>
                    Desde aquí puedes administrar las operaciones
                    de DY Movie Planet y consultar el estado general del cine.
                </p>
            </section>

            <!-- ESTADISTICAS -->
            <section class="estadisticas">

                <article class="tarjeta">
                    <div class="icono">🎬</div>
                    <h3><%= peliculas %></h3>
                    <p>Películas registradas</p>
                </article>

                <article class="tarjeta">
                    <div class="icono">📅</div>
                    <h3><%= funciones %></h3>
                    <p>Funciones programadas</p>
                </article>

                <article class="tarjeta">
                    <div class="icono">👥</div>
                    <h3><%= usuarios %></h3>
                    <p>Clientes registrados</p>
                </article>

                <article class="tarjeta">
                    <div class="icono">🎟</div>
                    <h3><%= compras %></h3>
                    <p>Compras pagadas</p>
                </article>

                <article class="tarjeta">
                    <div class="icono">💰</div>
                    <h3><%= moneda.format(ingresos) %></h3>
                    <p>Ingresos acumulados</p>
                </article>

            </section>

            <!-- MODULOS -->
            <h2 class="seccion-titulo">
                Módulos de administración
            </h2>

            <section class="modulos">

                <a href="<%= contexto %>/admin/peliculas"
                   class="modulo">
                    <div class="icono">🎬</div>
                    <h3>Administrar películas</h3>
                    <p>Registrar, consultar, modificar y eliminar películas.</p>
                </a>

                <a href="<%= contexto %>/admin/funciones"
                   class="modulo">
                    <div class="icono">📅</div>
                    <h3>Administrar funciones</h3>
                    <p>Programar horarios, asignar salas y establecer precios.</p>
                </a>

                <a href="<%= contexto %>/admin/salas"
                   class="modulo">
                    <div class="icono">💺</div>
                    <h3>Salas y asientos</h3>
                    <p>Consultar y administrar las salas del cine.</p>
                </a>

                <a href="<%= contexto %>/admin/usuarios"
                   class="modulo">
                    <div class="icono">👥</div>
                    <h3>Usuarios</h3>
                    <p>Consultar clientes y cuentas registradas.</p>
                </a>

                <a href="<%= contexto %>/admin/promociones"
                   class="modulo">
                    <div class="icono">🏷</div>
                    <h3>Promociones</h3>
                    <p>Crear y administrar descuentos y promociones.</p>
                </a>

                <a href="<%= contexto %>/admin/compras"
                   class="modulo">
                    <div class="icono">🎟</div>
                    <h3>Compras y boletos</h3>
                    <p>Consultar las compras y los boletos emitidos.</p>
                </a>

                <a href="<%= contexto %>/admin/reportes"
                   class="modulo">
                    <div class="icono">📊</div>
                    <h3>Reportes</h3>
                    <p>Consultar ingresos y estadísticas del cine.</p>
                </a>

            </section>

        </main>

        <footer>
            © 2026 DY Movie Planet | Panel de administración
        </footer>

    </div>

</div>

</body>
</html>
