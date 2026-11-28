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
    <title>Iniciar sesión | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #211C84, #4D55CC, #7A73D1);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .contenedor {
            background: #ffffff;
            width: 380px;
            max-width: 90%;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
        }

        h1 {
            color: #211C84;
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitulo {
            text-align: center;
            color: #666;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            color: #333;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #4D55CC;
        }

        button {
            width: 100%;
            padding: 13px;
            background: #211C84;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #4D55CC;
        }

        .registro {
            text-align: center;
            margin-top: 20px;
            color: #555;
        }

        .registro a {
            color: #4D55CC;
            font-weight: bold;
            text-decoration: none;
        }
    </style>
</head>

<body>

    <div class="contenedor">

        <h1>DY Movie Planet</h1>

        <p class="subtitulo">Inicia sesión para continuar</p>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <label for="correo">Correo electrónico</label>
            <input type="email"
                   id="correo"
                   name="correo"
                   required
                   autocomplete="email">

            <label for="clave">Contraseña</label>
            <input type="password"
                   id="clave"
                   name="clave"
                   required
                   autocomplete="current-password">

            <button type="submit">Iniciar sesión</button>

        </form>

        <div class="registro">
            ¿No tienes cuenta?
            <a href="${pageContext.request.contextPath}/registro.jsp">
                Crear cuenta
            </a>
        </div>

    </div>

</body>
</html>
