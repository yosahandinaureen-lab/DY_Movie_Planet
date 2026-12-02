<%-- 
    Document   : editarFuncion
    Created on : 1 dic 2026, 19:19:27
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Funcion"%>
<%@page import="modelo.Pelicula"%>

<%
    Funcion funcion = (Funcion) request.getAttribute("funcion");

    List<Pelicula> peliculas =
            (List<Pelicula>) request.getAttribute("peliculas");

    List<String[]> salas =
            (List<String[]>) request.getAttribute("salas");

    String contexto = request.getContextPath();

    if (funcion == null) {
        response.sendRedirect(contexto + "/admin/funciones");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar función | DY Movie Planet</title>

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

        header {
            background: #07111f;
            color: white;
            padding: 22px 5%;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .logo span {
            color: #777cff;
        }

        .container {
            width: 90%;
            max-width: 750px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 32px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.06);
        }

        h1 {
            color: #07111f;
            font-size: 26px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #777;
            margin-bottom: 28px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 13px;
            border: 1px solid #dfe1eb;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            background: white;
        }

        input:focus, select:focus {
            border-color: #4d55cc;
        }

        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .buttons {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-top: 30px;
        }

        .btn {
            padding: 13px 20px;
            border-radius: 8px;
            border: none;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            text-align: center;
        }

        .btn-primary {
            background: #4d55cc;
            color: white;
        }

        .btn-secondary {
            background: #e9eaf2;
            color: #34384f;
        }

        .nota {
            background: #f0f1ff;
            padding: 13px;
            border-radius: 8px;
            color: #4d55cc;
            font-size: 13px;
            margin-bottom: 22px;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            .row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .card {
                padding: 22px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">DY <span>Movie Planet</span></div>
</header>

<main class="container">

    <section class="card">

        <h1>Editar función</h1>

        <p class="subtitle">
            Modifica los datos de la proyección seleccionada.
        </p>

        <div class="nota">
            Estás modificando la función número
            <strong><%= funcion.getIdFuncion() %></strong>.
        </div>

        <% if (peliculas != null && salas != null) { %>

        <form action="<%= contexto %>/admin/funciones"
              method="POST">

            <input type="hidden"
                   name="accion"
                   value="actualizar">

            <input type="hidden"
                   name="idFuncion"
                   value="<%= funcion.getIdFuncion() %>">

            <div class="form-group">

                <label for="idPelicula">Película</label>

                <select name="idPelicula" id="idPelicula" required>

                    <% for (Pelicula pelicula : peliculas) { %>

                        <option
                            value="<%= pelicula.getIdPelicula() %>"
                            <%= pelicula.getIdPelicula() == funcion.getIdPelicula()
                                ? "selected" : "" %>>

                            <%= pelicula.getTitulo() %>
                            - <%= pelicula.getDuracionMin() %> min

                        </option>

                    <% } %>

                </select>

            </div>

            <div class="form-group">

                <label for="idSala">Sala</label>

                <select name="idSala" id="idSala" required>

                    <% for (String[] sala : salas) { %>

                        <option
                            value="<%= sala[0] %>"
                            <%= Long.parseLong(sala[0]) == funcion.getIdSala()
                                ? "selected" : "" %>>

                            <%= sala[1] %> -
                            <%= sala[2] %> lugares -
                            <%= sala[3] %>

                        </option>

                    <% } %>

                </select>

            </div>

            <div class="row">

                <div class="form-group">

                    <label for="fechaFuncion">Fecha</label>

                    <input type="date"
                           name="fechaFuncion"
                           id="fechaFuncion"
                           value="<%= funcion.getFechaFuncion() %>"
                           required>

                </div>

                <div class="form-group">

                    <label for="horaFuncion">Hora</label>

                    <input type="time"
                           name="horaFuncion"
                           id="horaFuncion"
                           value="<%= funcion.getHoraFuncion() %>"
                           required>

                </div>

            </div>

            <div class="form-group">

                <label for="precio">Precio del boleto ($)</label>

                <input type="number"
                       name="precio"
                       id="precio"
                       min="0.01"
                       step="0.01"
                       value="<%= funcion.getPrecio() %>"
                       required>

            </div>

            <div class="form-group">

                <label for="estado">Estado</label>

                <select name="estado" id="estado" required>

                    <option value="PROGRAMADA"
                        <%= "PROGRAMADA".equals(funcion.getEstado())
                            ? "selected" : "" %>>
                        PROGRAMADA
                    </option>

                    <option value="CANCELADA"
                        <%= "CANCELADA".equals(funcion.getEstado())
                            ? "selected" : "" %>>
                        CANCELADA
                    </option>

                    <option value="FINALIZADA"
                        <%= "FINALIZADA".equals(funcion.getEstado())
                            ? "selected" : "" %>>
                        FINALIZADA
                    </option>

                </select>

            </div>

            <div class="buttons">

                <a href="<%= contexto %>/admin/funciones"
                   class="btn btn-secondary">
                    Regresar
                </a>

                <button type="submit" class="btn btn-primary">
                    Guardar cambios
                </button>

            </div>

        </form>

        <% } else { %>

            <p>No fue posible cargar las películas y salas.</p>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>

