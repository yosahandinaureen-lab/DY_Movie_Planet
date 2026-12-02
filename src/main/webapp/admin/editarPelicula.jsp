<%-- 
    Document   : editarPelicula
    Created on : 1 dic 2026, 16:51:09
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%@page import="modelo.Pelicula"%>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null || usuario.getIdRol() != 2
            || !"ACTIVO".equals(usuario.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Pelicula pelicula = (Pelicula) request.getAttribute("pelicula");

    if (pelicula == null) {
        response.sendRedirect(request.getContextPath() + "/admin/peliculas");
        return;
    }

    String contexto = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar película | DY Movie Planet</title>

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
            padding: 35px 15px;
        }

        .contenedor {
            max-width: 850px;
            margin: auto;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,.06);
        }

        h1 {
            color: #172033;
            margin-bottom: 10px;
        }

        .descripcion {
            color: #687386;
            margin-bottom: 28px;
            font-size: 14px;
        }

        .formulario {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .campo {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .campo.completo {
            grid-column: 1 / -1;
        }

        label {
            font-size: 13px;
            font-weight: bold;
            color: #344054;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #dce0eb;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            background: white;
        }

        input:focus, textarea:focus, select:focus {
            border-color: #777ff0;
            box-shadow: 0 0 0 3px rgba(119,127,240,.12);
        }

        textarea {
            min-height: 110px;
            resize: vertical;
        }

        .acciones {
            grid-column: 1 / -1;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 15px;
        }

        .boton {
            border: none;
            padding: 13px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            cursor: pointer;
            font-weight: bold;
        }

        .guardar {
            background: #4d55cc;
            color: white;
        }

        .guardar:hover {
            background: #383fa9;
        }

        .cancelar {
            background: #e9ebf2;
            color: #344054;
        }

        @media(max-width: 600px) {
            .contenedor {
                padding: 22px;
            }

            .formulario {
                grid-template-columns: 1fr;
            }

            .campo.completo,
            .acciones {
                grid-column: 1;
            }

            .acciones {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<div class="contenedor">

    <h1>Editar película</h1>

    <p class="descripcion">
        Modifica la información de la película seleccionada.
    </p>

    <form action="<%= contexto %>/admin/peliculas"
          method="POST"
          class="formulario">

        <input type="hidden" name="accion" value="actualizar">

        <input type="hidden"
               name="idPelicula"
               value="<%= pelicula.getIdPelicula() %>">

        <div class="campo completo">
            <label for="titulo">Título de la película</label>
            <input type="text"
                   id="titulo"
                   name="titulo"
                   value="<%= pelicula.getTitulo() %>"
                   maxlength="150"
                   required>
        </div>

        <div class="campo completo">
            <label for="sinopsis">Sinopsis</label>
            <textarea id="sinopsis"
                      name="sinopsis"><%= pelicula.getSinopsis() != null ? pelicula.getSinopsis() : "" %></textarea>
        </div>

        <div class="campo">
            <label for="duracionMin">Duración (minutos)</label>
            <input type="number"
                   id="duracionMin"
                   name="duracionMin"
                   min="1"
                   value="<%= pelicula.getDuracionMin() %>"
                   required>
        </div>

        <div class="campo">
            <label for="clasificacion">Clasificación</label>
            <select id="clasificacion" name="clasificacion" required>
                <option value="AA" <%= "AA".equals(pelicula.getClasificacion()) ? "selected" : "" %>>AA</option>
                <option value="A" <%= "A".equals(pelicula.getClasificacion()) ? "selected" : "" %>>A</option>
                <option value="B" <%= "B".equals(pelicula.getClasificacion()) ? "selected" : "" %>>B</option>
                <option value="B15" <%= "B15".equals(pelicula.getClasificacion()) ? "selected" : "" %>>B15</option>
                <option value="C" <%= "C".equals(pelicula.getClasificacion()) ? "selected" : "" %>>C</option>
                <option value="D" <%= "D".equals(pelicula.getClasificacion()) ? "selected" : "" %>>D</option>
            </select>
        </div>

        <div class="campo">
            <label for="idiomaOriginal">Idioma original</label>
            <input type="text"
                   id="idiomaOriginal"
                   name="idiomaOriginal"
                   value="<%= pelicula.getIdiomaOriginal() != null ? pelicula.getIdiomaOriginal() : "" %>">
        </div>

        <div class="campo">
            <label for="fechaEstreno">Fecha de estreno</label>
            <input type="date"
                   id="fechaEstreno"
                   name="fechaEstreno"
                   value="<%= pelicula.getFechaEstreno() != null ? pelicula.getFechaEstreno() : "" %>">
        </div>

        <div class="campo completo">
            <label for="posterUrl">URL del póster</label>
            <input type="url"
                   id="posterUrl"
                   name="posterUrl"
                   value="<%= pelicula.getPosterUrl() != null ? pelicula.getPosterUrl() : "" %>">
        </div>

        <div class="campo completo">
            <label for="trailerUrl">URL del tráiler</label>
            <input type="url"
                   id="trailerUrl"
                   name="trailerUrl"
                   value="<%= pelicula.getTrailerUrl() != null ? pelicula.getTrailerUrl() : "" %>">
        </div>

        <div class="campo completo">
            <label for="estado">Estado de la película</label>

            <select id="estado" name="estado" required>
                <option value="EN_CARTELERA"
                    <%= "EN_CARTELERA".equals(pelicula.getEstado()) ? "selected" : "" %>>
                    En cartelera
                </option>

                <option value="PROXIMAMENTE"
                    <%= "PROXIMAMENTE".equals(pelicula.getEstado()) ? "selected" : "" %>>
                    Próximamente
                </option>

                <option value="FINALIZADA"
                    <%= "FINALIZADA".equals(pelicula.getEstado()) ? "selected" : "" %>>
                    Finalizada
                </option>
            </select>
        </div>

        <div class="acciones">

            <a href="<%= contexto %>/admin/peliculas"
               class="boton cancelar">
                Cancelar
            </a>

            <button type="submit" class="boton guardar">
                Guardar cambios
            </button>

        </div>

    </form>

</div>

</body>
</html>

