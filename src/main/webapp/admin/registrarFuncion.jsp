<%-- 
    Document   : registrarFuncion
    Created on : 1 dic 2026, 19:07:25
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Pelicula"%>

<%
    List<Pelicula> peliculas =
            (List<Pelicula>) request.getAttribute("peliculas");

    List<String[]> salas =
            (List<String[]>) request.getAttribute("salas");

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registrar función | DY Movie Planet</title>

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

        <h1>Registrar función</h1>

        <p class="subtitle">
            Programa una nueva proyección en el cine.
        </p>

        <div class="nota">
            Completa los datos para agregar una nueva función a la cartelera.
        </div>

        <% if (peliculas == null || peliculas.isEmpty()) { %>

            <p>No hay películas disponibles para programar.</p>

        <% } else if (salas == null || salas.isEmpty()) { %>

            <p>No hay salas activas disponibles.</p>

        <% } else { %>

        <form action="<%= contexto %>/admin/funciones"
              method="POST">

            <input type="hidden" name="accion" value="registrar">
            <input type="hidden" name="estado" value="PROGRAMADA">

            <div class="form-group">
                <label for="idPelicula">Película</label>

                <select name="idPelicula" id="idPelicula" required>

                    <option value="">Selecciona una película</option>

                    <% for (Pelicula pelicula : peliculas) { %>

                        <option value="<%= pelicula.getIdPelicula() %>">
                            <%= pelicula.getTitulo() %>
                            - <%= pelicula.getDuracionMin() %> min
                        </option>

                    <% } %>

                </select>
            </div>

            <div class="form-group">
                <label for="idSala">Sala</label>

                <select name="idSala" id="idSala" required>

                    <option value="">Selecciona una sala</option>

                    <% for (String[] sala : salas) { %>

                        <option value="<%= sala[0] %>">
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
                           required>
                </div>

                <div class="form-group">
                    <label for="horaFuncion">Hora</label>

                    <input type="time"
                           name="horaFuncion"
                           id="horaFuncion"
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
                       placeholder="Ejemplo: 85.00"
                       required>
            </div>

            <div class="buttons">

                <a href="<%= contexto %>/admin/funciones"
                   class="btn btn-secondary">
                    Regresar
                </a>

                <button type="submit" class="btn btn-primary">
                    Registrar función
                </button>

            </div>

        </form>

        <% } %>

    </section>

</main>

<footer>
    DY Movie Planet © 2026 | Administración del cine
</footer>

</body>
</html>
