<%-- 
    Document   : inicio
    Created on : 26 nov 2026, 0:26:31
    Author     : yosah
--%>

<%@page import="modelo.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DY Movie Planet</title>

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

        .usuario {
            font-size: 14px;
        }

        main {
            padding: 50px 8%;
        }

        .bienvenida {
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 20px #00000010;
            margin-bottom: 30px;
        }

        .bienvenida h2 {
            font-size: 30px;
            margin-bottom: 12px;
        }

        .bienvenida p {
            color: #666;
            line-height: 1.6;
        }

        .opciones {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .opcion {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 15px #00000010;
        }

        .opcion h3 {
            margin-bottom: 12px;
            color: #4d55cc;
        }

        .opcion p {
            color: #666;
            line-height: 1.5;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #777;
        }
    </style>
</head>

<body>

    <header>
        <h1>DY Movie Planet</h1>

        <div class="usuario">
            Bienvenido/a, <strong><%= usuario.getNombre() %></strong>
        </div>
    </header>

    <main>
        <section class="bienvenida">
            <h2>¡Bienvenido a DY Movie Planet!</h2>
            <p>
                Disfruta de la mejor experiencia cinematográfica.
                Consulta nuestras películas y próximamente podrás
                reservar tus asientos y comprar tus boletos.
            </p>
        </section>

        <section class="opciones">
            <article class="opcion">
                <h3>Películas</h3>
                <p>Consulta las películas disponibles en cartelera.</p>
                <a href="<%= request.getContextPath() %>/peliculas" style="color: #4d55cc; font-weight: bold; text-decoration: none;"> Ver cartelera</a>
            </article>

            <article class="opcion">
                <h3>Funciones</h3>
                <p>Consulta los horarios de las próximas funciones.</p>
            </article>

            <article class="opcion">
                <h3>Mis boletos</h3>
                <p>Próximamente podrás consultar tus compras y reservaciones.</p>
            </article>
        </section>
    </main>

    <footer>
        DY Movie Planet © 2026
    </footer>

</body>
</html>
