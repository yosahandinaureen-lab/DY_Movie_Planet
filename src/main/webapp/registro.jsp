<%-- 
    Document   : registro
    Created on : 26 nov 2026, 0:41:47
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear cuenta | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #211c84, #4d55cc, #7a73d1);
            padding: 20px;
        }

        .contenedor {
            background: white;
            width: 100%;
            max-width: 430px;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 15px 40px #00000030;
        }

        .logo {
            text-align: center;
            color: #211c84;
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            color: #444;
            font-weight: bold;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px #4d55cc20;
        }

        button {
            width: 100%;
            padding: 13px;
            background: #211c84;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #4d55cc;
        }

        .mensaje {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 14px;
            text-align: center;
        }

        .error {
            background: #ffe5e5;
            color: #a00000;
        }

        .exito {
            background: #e5f8eb;
            color: #176b32;
        }

        .enlace {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }

        .enlace a {
            color: #4d55cc;
            font-weight: bold;
            text-decoration: none;
        }

        .enlace a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="contenedor">

    <div class="logo">DY Movie Planet</div>
    <h2>Crear una cuenta</h2>

    <%
        String error = request.getParameter("error");
        String mensaje = request.getParameter("mensaje");
    %>

    <% if ("datos".equals(error)) { %>
        <div class="mensaje error">
            Completa todos los campos correctamente.
        </div>
    <% } else if ("correo".equals(error)) { %>
        <div class="mensaje error">
            Este correo ya está registrado.
        </div>
    <% } else if ("registro".equals(error)) { %>
        <div class="mensaje error">
            No fue posible crear tu cuenta. Intenta nuevamente.
        </div>
    <% } %>

    <% if ("creado".equals(mensaje)) { %>
        <div class="mensaje exito">
            ¡Cuenta creada! Ya puedes iniciar sesión.
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/registro" method="post">

        <label for="nombre">Nombre completo</label>
        <input type="text"
               id="nombre"
               name="nombre"
               maxlength="100"
               required>

        <label for="correo">Correo electrónico</label>
        <input type="email"
               id="correo"
               name="correo"
               maxlength="100"
               required>

        <label for="telefono">Teléfono (opcional)</label>
        <input type="tel"
               id="telefono"
               name="telefono"
               maxlength="20">

        <label for="clave">Contraseña</label>
        <input type="password"
               id="clave"
               name="clave"
               minlength="8"
               required>

        <label for="confirmar">Confirmar contraseña</label>
        <input type="password"
               id="confirmar"
               name="confirmar"
               minlength="8"
               required>

        <button type="submit">Crear cuenta</button>

    </form>

    <div class="enlace">
        ¿Ya tienes una cuenta?
        <a href="<%= request.getContextPath() %>/login.jsp">
            Inicia sesión
        </a>
    </div>

</div>

</body>
</html>

