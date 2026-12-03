<%-- 
    Document   : editarSala
    Created on : 2 dic 2026, 20:20:03
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String[] sala = (String[]) request.getAttribute("sala");
    String contexto = request.getContextPath();

    if (sala == null) {
        response.sendRedirect(contexto + "/admin/salas?mensaje=noEncontrada");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar sala | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f5fb;
            color: #202438;
        }

        .header {
            background: #07111f;
            color: white;
            padding: 22px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .logo span {
            color: #777cff;
        }

        .header a {
            color: white;
            text-decoration: none;
        }

        .container {
            width: 92%;
            max-width: 650px;
            margin: 45px auto;
        }

        .card {
            background: white;
            padding: 32px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.05);
        }

        h1 {
            color: #07111f;
            font-size: 26px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: bold;
            font-size: 13px;
            margin-bottom: 8px;
            color: #424766;
        }

        input, select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: white;
        }

        input:focus, select:focus {
            border-color: #4d55cc;
        }

        .info {
            padding: 13px;
            background: #eef0ff;
            color: #4149b5;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 22px;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 28px;
        }

        .btn {
            flex: 1;
            padding: 13px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            font-size: 13px;
        }

        .btn-primary {
            background: #4d55cc;
            color: white;
        }

        .btn-secondary {
            background: #eeeef5;
            color: #424766;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }
    </style>
</head>

<body>

<header class="header">
    <div class="logo">DY <span>Movie Planet</span></div>

    <a href="<%= contexto %>/admin/salas">
        ← Volver a salas
    </a>
</header>

<main class="container">

    <section class="card">

        <h1>Editar sala</h1>

        <p class="subtitle">
            Modifica los datos de la sala seleccionada.
        </p>

        <div class="info">
            Estás modificando la sala con identificador #<%= sala[0] %>.
            El estado de la sala se administra desde el listado principal.
        </div>

        <form method="POST"
              action="<%= contexto %>/admin/salas">

            <input type="hidden"
                   name="accion"
                   value="actualizar">

            <input type="hidden"
                   name="idSala"
                   value="<%= sala[0] %>">

            <div class="form-group">
                <label for="nombre">Nombre de la sala</label>

                <input type="text"
                       id="nombre"
                       name="nombre"
                       maxlength="50"
                       value="<%= sala[1] %>"
                       required>
            </div>

            <div class="form-group">
                <label for="capacidad">Capacidad de asientos</label>

                <input type="number"
                       id="capacidad"
                       name="capacidad"
                       min="1"
                       max="65535"
                       value="<%= sala[2] %>"
                       required>
            </div>

            <div class="form-group">
                <label for="tipoSala">Tipo de sala</label>

                <select id="tipoSala"
                        name="tipoSala"
                        required>

                    <option value="TRADICIONAL"
                        <%= "TRADICIONAL".equals(sala[3]) ? "selected" : "" %>>
                        Tradicional
                    </option>

                    <option value="3D"
                        <%= "3D".equals(sala[3]) ? "selected" : "" %>>
                        3D
                    </option>

                    <option value="VIP"
                        <%= "VIP".equals(sala[3]) ? "selected" : "" %>>
                        VIP
                    </option>

                    <option value="IMAX"
                        <%= "IMAX".equals(sala[3]) ? "selected" : "" %>>
                        IMAX
                    </option>

                </select>
            </div>

            <div class="buttons">

                <a href="<%= contexto %>/admin/salas"
                   class="btn btn-secondary">
                    Cancelar
                </a>

                <button type="submit"
                        class="btn btn-primary">
                    Guardar cambios
                </button>

            </div>

        </form>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>

