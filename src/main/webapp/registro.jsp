<%-- 
    Document   : registro
    Created on : 26 nov 2026, 0:41:47
    Author     : yosah
--%>

```jsp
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

        .enlace-header {
            color: #e5e7eb;
            text-decoration: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .enlace-header:hover {
            color: #777ff0;
        }

        /* CONTENIDO */

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 45px 20px;
        }

        .contenedor {
            background: white;
            width: 100%;
            max-width: 480px;
            padding: 38px;
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(15,23,42,0.08);
        }

        .logo-formulario {
            text-align: center;
            color: #172033;
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .logo-formulario span {
            color: #4d55cc;
        }

        h2 {
            text-align: center;
            color: #172033;
            font-size: 24px;
            margin-bottom: 10px;
        }

        .subtitulo {
            text-align: center;
            color: #687386;
            font-size: 14px;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        /* FORMULARIO */

        .grupo {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: bold;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #dce0e9;
            border-radius: 9px;
            font-size: 14px;
            color: #172033;
            background: #fff;
            transition: 0.3s;
        }

        input:focus {
            outline: none;
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px rgba(77,85,204,0.12);
        }

        input::placeholder {
            color: #a0a7b5;
        }

        .ayuda {
            color: #9299a8;
            font-size: 12px;
            margin-top: 6px;
        }

        /* BOTÓN */

        button {
            width: 100%;
            padding: 14px;
            background: #4d55cc;
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 5px;
        }

        button:hover {
            background: #373eaa;
            transform: translateY(-2px);
        }

        /* MENSAJES */

        .mensaje {
            padding: 13px;
            border-radius: 9px;
            margin-bottom: 18px;
            font-size: 14px;
            text-align: center;
            line-height: 1.5;
        }

        .error {
            background: #ffe5e5;
            color: #a00000;
            border: 1px solid #ffcaca;
        }

        .exito {
            background: #e5f8eb;
            color: #176b32;
            border: 1px solid #bce8c9;
        }

        /* ENLACES */

        .enlace {
            text-align: center;
            margin-top: 23px;
            font-size: 14px;
            color: #687386;
        }

        .enlace a {
            color: #4d55cc;
            font-weight: bold;
            text-decoration: none;
        }

        .enlace a:hover {
            text-decoration: underline;
        }

        .regresar {
            text-align: center;
            margin-top: 17px;
        }

        .regresar a {
            color: #687386;
            text-decoration: none;
            font-size: 13px;
        }

        .regresar a:hover {
            color: #4d55cc;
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
            }

            .contenedor {
                padding: 30px 23px;
            }

            h2 {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>

    <!-- ENCABEZADO -->
    <header>
        <a href="<%= request.getContextPath() %>/inicio.jsp" class="logo">
            DY <span>Movie Planet</span>
        </a>

        <a href="<%= request.getContextPath() %>/login.jsp"
           class="enlace-header">
            ¿Ya tienes cuenta? Inicia sesión
        </a>
    </header>

    <!-- FORMULARIO DE REGISTRO -->
    <main>

        <div class="contenedor">

            <div class="logo-formulario">
                DY <span>Movie Planet</span>
            </div>

            <h2>Crear una cuenta</h2>

            <p class="subtitulo">
                Regístrate y disfruta de tus películas favoritas.
            </p>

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
                    ¡Cuenta creada correctamente! Ya puedes iniciar sesión.
                </div>
            <% } %>

            <form action="<%= request.getContextPath() %>/registro"
                  method="post">

                <div class="grupo">
                    <label for="nombre">Nombre completo</label>
                    <input type="text"
                           id="nombre"
                           name="nombre"
                           maxlength="100"
                           placeholder="Ingresa tu nombre completo"
                           required>
                </div>

                <div class="grupo">
                    <label for="correo">Correo electrónico</label>
                    <input type="email"
                           id="correo"
                           name="correo"
                           maxlength="100"
                           placeholder="ejemplo@correo.com"
                           required>
                </div>

                <div class="grupo">
                    <label for="telefono">Teléfono (opcional)</label>
                    <input type="tel"
                           id="telefono"
                           name="telefono"
                           maxlength="20"
                           placeholder="Ingresa tu número telefónico">
                </div>

                <div class="grupo">
                    <label for="clave">Contraseña</label>
                    <input type="password"
                           id="clave"
                           name="clave"
                           minlength="8"
                           placeholder="Mínimo 8 caracteres"
                           required>
                    <div class="ayuda">
                        La contraseña debe contener al menos 8 caracteres.
                    </div>
                </div>

                <div class="grupo">
                    <label for="confirmar">Confirmar contraseña</label>
                    <input type="password"
                           id="confirmar"
                           name="confirmar"
                           minlength="8"
                           placeholder="Escribe nuevamente tu contraseña"
                           required>
                </div>

                <button type="submit">
                    Crear cuenta
                </button>

            </form>

            <div class="enlace">
                ¿Ya tienes una cuenta?
                <a href="<%= request.getContextPath() %>/login.jsp">
                    Inicia sesión
                </a>
            </div>

            <div class="regresar">
                <a href="<%= request.getContextPath() %>/inicio.jsp">
                    ← Regresar al inicio
                </a>
            </div>

        </div>

    </main>

    <!-- PIE DE PÁGINA -->
    <footer>
        © 2026 DY Movie Planet. Todos los derechos reservados.
    </footer>

</body>
</html>

