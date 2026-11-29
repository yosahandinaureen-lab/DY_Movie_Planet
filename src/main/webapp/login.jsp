<%-- 
    Document   : login
    Created on : 26 nov 2026, 0:22:18
    Author     : yosah
--%>


 
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar sesión | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f5fb;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: #172033;
        }

        header {
            background: #07111f;
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .logo span {
            color: #777ff0;
        }

        .contenido {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .contenedor {
            background: #ffffff;
            width: 420px;
            max-width: 100%;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.09);
        }

        .icono {
            width: 65px;
            height: 65px;
            margin: 0 auto 20px;
            background: #eeeeff;
            color: #4d55cc;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
        }

        h1 {
            color: #07111f;
            text-align: center;
            margin: 0 0 10px;
            font-size: 27px;
        }

        .subtitulo {
            text-align: center;
            color: #778196;
            margin-bottom: 30px;
            font-size: 14px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333d50;
            font-weight: bold;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 20px;
            border: 1px solid #dce0e9;
            border-radius: 8px;
            font-size: 15px;
            background: #fafbfe;
            transition: .3s;
        }

        input:focus {
            outline: none;
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px rgba(77, 85, 204, .12);
        }

        button {
            width: 100%;
            padding: 14px;
            background: #4d55cc;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: .3s;
        }

        button:hover {
            background: #383fa8;
            transform: translateY(-2px);
        }

        .registro {
            text-align: center;
            margin-top: 25px;
            color: #687386;
            font-size: 14px;
        }

        .registro a {
            color: #4d55cc;
            font-weight: bold;
            text-decoration: none;
        }

        .registro a:hover {
            text-decoration: underline;
        }

        footer {
            background: #07111f;
            color: #aab2c2;
            text-align: center;
            padding: 18px;
            font-size: 13px;
        }

        @media(max-width: 480px) {
            header {
                justify-content: center;
            }

            .contenedor {
                padding: 30px 22px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">DY <span>Movie Planet</span></div>
</header>

<main class="contenido">

    <div class="contenedor">

        <div class="icono">▶</div>

        <h1>¡Bienvenido!</h1>

        <p class="subtitulo">
            Inicia sesión para disfrutar de DY Movie Planet
        </p>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <label for="correo">Correo electrónico</label>

            <input type="email"
                   id="correo"
                   name="correo"
                   placeholder="ejemplo@correo.com"
                   required
                   autocomplete="email">

            <label for="clave">Contraseña</label>

            <input type="password"
                   id="clave"
                   name="clave"
                   placeholder="Ingresa tu contraseña"
                   required
                   autocomplete="current-password">

            <button type="submit">
                Iniciar sesión
            </button>

        </form>

        <div class="registro">
            ¿No tienes cuenta?
            <a href="${pageContext.request.contextPath}/registro.jsp">
                Crear cuenta
            </a>
        </div>

    </div>

</main>

<footer>
    © 2026 DY Movie Planet | Todos los derechos reservados.
</footer>

</body>
</html>
