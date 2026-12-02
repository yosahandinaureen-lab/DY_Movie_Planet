<%-- 
    Document   : registrarPelicula
    Created on : 1 dic 2026, 16:38:02
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registrar película | DY Movie Planet</title>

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
        }

        header {
            background: #07111f;
            padding: 20px 7%;
        }

        .logo {
            color: white;
            font-size: 23px;
            font-weight: bold;
            text-decoration: none;
        }

        .logo span {
            color: #777ff0;
        }

        main {
            max-width: 800px;
            width: 92%;
            margin: 35px auto;
        }

        .formulario {
            background: white;
            padding: 30px;
            border-radius: 15px;
            border: 1px solid #e8eaf2;
            box-shadow: 0 5px 18px rgba(0,0,0,.05);
        }

        h1 {
            margin-bottom: 10px;
            font-size: 27px;
        }

        .subtitulo {
            color: #687386;
            margin-bottom: 25px;
            font-size: 14px;
        }

        .grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .grupo {
            margin-bottom: 18px;
        }

        .completo {
            grid-column: 1 / -1;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-size: 14px;
            font-weight: bold;
            color: #374151;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #dce0e9;
            border-radius: 8px;
            font-size: 14px;
            background: white;
        }

        textarea {
            resize: vertical;
            min-height: 110px;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px rgba(77,85,204,.12);
        }

        .acciones {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .boton {
            padding: 13px 20px;
            background: #4d55cc;
            color: white;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            cursor: pointer;
            font-size: 14px;
        }

        .boton:hover {
            background: #373eaa;
        }

        .secundario {
            background: #eef0f5;
            color: #374151;
        }

        .secundario:hover {
            background: #dfe3eb;
        }

        @media(max-width: 600px) {
            .grid {
                grid-template-columns: 1fr;
            }

            .completo {
                grid-column: auto;
            }

            .formulario {
                padding: 22px;
            }

            .acciones {
                flex-direction: column;
            }

            .boton {
                text-align: center;
            }
        }
    </style>
</head>

<body>

<header>
    <a href="<%= contexto %>/admin/dashboard" class="logo">
        DY <span>Movie Planet</span>
    </a>
</header>

<main>

    <section class="formulario">

        <h1>Registrar película</h1>

        <p class="subtitulo">
            Completa la información para agregar una película al catálogo.
        </p>

        <form action="<%= contexto %>/admin/peliculas" method="post">

            <input type="hidden" name="accion" value="registrar">

            <div class="grid">

                <div class="grupo completo">
                    <label for="titulo">Título de la película *</label>
                    <input type="text" id="titulo" name="titulo"
                           maxlength="200" required>
                </div>

                <div class="grupo completo">
                    <label for="sinopsis">Sinopsis</label>
                    <textarea id="sinopsis" name="sinopsis"
                              placeholder="Describe brevemente la película"></textarea>
                </div>

                <div class="grupo">
                    <label for="duracionMin">Duración en minutos *</label>
                    <input type="number" id="duracionMin"
                           name="duracionMin" min="1" required>
                </div>

                <div class="grupo">
                    <label for="clasificacion">Clasificación *</label>
                    <select id="clasificacion" name="clasificacion" required>
                        <option value="">Selecciona una clasificación</option>
                        <option value="AA">AA</option>
                        <option value="A">A</option>
                        <option value="B">B</option>
                        <option value="B15">B15</option>
                        <option value="C">C</option>
                        <option value="D">D</option>
                    </select>
                </div>

                <div class="grupo">
                    <label for="idiomaOriginal">Idioma original</label>
                    <input type="text" id="idiomaOriginal"
                           name="idiomaOriginal" maxlength="50"
                           placeholder="Ej. Inglés">
                </div>

                <div class="grupo">
                    <label for="fechaEstreno">Fecha de estreno</label>
                    <input type="date" id="fechaEstreno"
                           name="fechaEstreno">
                </div>

                <div class="grupo completo">
                    <label for="posterUrl">URL del póster</label>
                    <input type="url" id="posterUrl" name="posterUrl"
                           placeholder="https://...">
                </div>

                <div class="grupo completo">
                    <label for="trailerUrl">URL del tráiler</label>
                    <input type="url" id="trailerUrl" name="trailerUrl"
                           placeholder="https://...">
                </div>

                <div class="grupo completo">
                    <label for="estado">Estado de la película *</label>
                    <select id="estado" name="estado" required>
                        <option value="EN_CARTELERA">En cartelera</option>
                        <option value="PROXIMAMENTE">Próximamente</option>
                        <option value="FINALIZADA">Finalizada</option>
                    </select>
                </div>

            </div>

            <div class="acciones">
                <button type="submit" class="boton">
                    Guardar película
                </button>

                <a href="<%= contexto %>/admin/peliculas"
                   class="boton secundario">
                    Cancelar
                </a>
            </div>

        </form>

    </section>

</main>

</body>
</html>
