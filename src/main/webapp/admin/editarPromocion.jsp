<%-- 
    Document   : editarPromocion
    Created on : 2 dic 2026, 20:51:49
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<%@page import="modelo.Usuario"%>

<%
    Usuario administrador = (Usuario) session.getAttribute("usuario");

    if (administrador == null || administrador.getIdRol() != 2
            || !"ACTIVO".equals(administrador.getEstado())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Map<String, Object> promocion =
            (Map<String, Object>) request.getAttribute("promocion");

    if (promocion == null) {
        response.sendRedirect(request.getContextPath()
                + "/admin/promociones?mensaje=noEncontrada");
        return;
    }

    String contexto = request.getContextPath();

    String nombre = promocion.get("nombre") != null
            ? promocion.get("nombre").toString() : "";

    String descripcion = promocion.get("descripcion") != null
            ? promocion.get("descripcion").toString() : "";

    String tipo = promocion.get("tipo") != null
            ? promocion.get("tipo").toString() : "";

    String valor = promocion.get("valor") != null
            ? promocion.get("valor").toString() : "";

    String fechaInicio = promocion.get("fechaInicio") != null
            ? promocion.get("fechaInicio").toString() : "";

    String fechaFin = promocion.get("fechaFin") != null
            ? promocion.get("fechaFin").toString() : "";

    String estado = promocion.get("estado") != null
            ? promocion.get("estado").toString() : "";
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar promoción | DY Movie Planet</title>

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
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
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

        header a.volver {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        header a.volver:hover {
            color: #aaaefc;
        }

        main {
            max-width: 900px;
            width: 92%;
            margin: 35px auto;
            min-height: 450px;
        }

        .encabezado {
            margin-bottom: 25px;
        }

        h1 {
            font-size: 28px;
            margin-bottom: 8px;
            color: #172033;
        }

        .subtitulo {
            color: #687386;
            font-size: 14px;
        }

        .formulario-contenedor {
            background: white;
            border: 1px solid #e8eaf2;
            border-radius: 14px;
            padding: 28px;
            box-shadow: 0 5px 20px rgba(0,0,0,.04);
        }

        .formulario-contenedor h2 {
            font-size: 19px;
            margin-bottom: 22px;
            color: #172033;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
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
            color: #343b52;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px 13px;
            border: 1px solid #dfe3ed;
            border-radius: 8px;
            background: white;
            color: #172033;
            font-size: 13px;
            outline: none;
            transition: .2s;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #4d55cc;
            box-shadow: 0 0 0 3px rgba(77,85,204,.10);
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        .ayuda {
            color: #8790a1;
            font-size: 11px;
        }

        .estado-actual {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            background: <%= "ACTIVA".equals(estado) ? "#e4f7ec" : "#ffe5e5" %>;
            color: <%= "ACTIVA".equals(estado) ? "#23834d" : "#c03939" %>;
        }

        .acciones {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .boton {
            display: inline-block;
            padding: 12px 18px;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 13px;
            cursor: pointer;
            transition: .2s;
        }

        .boton:hover {
            background: #373eaa;
        }

        .boton-secundario {
            background: #e9eaf0;
            color: #424b60;
        }

        .boton-secundario:hover {
            background: #dcdfe8;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #07111f;
            color: #bbb;
            margin-top: 50px;
            font-size: 13px;
        }

        @media (max-width: 650px) {
            h1 {
                font-size: 23px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .campo.completo {
                grid-column: auto;
            }

            .formulario-contenedor {
                padding: 20px;
            }

            .acciones {
                flex-direction: column-reverse;
            }

            .acciones .boton {
                width: 100%;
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

    <a href="<%= contexto %>/admin/promociones" class="volver">
        ← Volver a promociones
    </a>
</header>

<main>

    <div class="encabezado">
        <h1>Editar promoción</h1>
        <p class="subtitulo">
            Modifica la información de la promoción seleccionada.
        </p>
    </div>

    <section class="formulario-contenedor">

        <h2>Información de la promoción</h2>

        <form action="<%= contexto %>/admin/promociones"
              method="POST">

            <input type="hidden" name="accion" value="actualizar">

            <input type="hidden"
                   name="idPromocion"
                   value="<%= promocion.get("id") %>">

            <div class="form-grid">

                <div class="campo completo">
                    <label for="nombre">Nombre de la promoción *</label>

                    <input type="text"
                           id="nombre"
                           name="nombre"
                           maxlength="100"
                           value="<%= nombre %>"
                           required>
                </div>

                <div class="campo completo">
                    <label for="descripcion">Descripción</label>

                    <textarea id="descripcion"
                              name="descripcion"><%= descripcion %></textarea>
                </div>

                <div class="campo">
                    <label for="tipoDescuento">Tipo de descuento *</label>

                    <select id="tipoDescuento"
                            name="tipoDescuento"
                            required>

                        <option value="PORCENTAJE"
                            <%= "PORCENTAJE".equals(tipo) ? "selected" : "" %>>
                            Porcentaje (%)
                        </option>

                        <option value="MONTO_FIJO"
                            <%= "MONTO_FIJO".equals(tipo) ? "selected" : "" %>>
                            Monto fijo ($)
                        </option>

                    </select>
                </div>

                <div class="campo">
                    <label for="valorDescuento">Valor del descuento *</label>

                    <input type="number"
                           id="valorDescuento"
                           name="valorDescuento"
                           min="0.01"
                           step="0.01"
                           value="<%= valor %>"
                           required>

                    <span class="ayuda">
                        Para porcentaje, el valor máximo es 100.
                    </span>
                </div>

                <div class="campo">
                    <label for="fechaInicio">Fecha de inicio *</label>

                    <input type="date"
                           id="fechaInicio"
                           name="fechaInicio"
                           value="<%= fechaInicio %>"
                           required>
                </div>

                <div class="campo">
                    <label for="fechaFin">Fecha de finalización *</label>

                    <input type="date"
                           id="fechaFin"
                           name="fechaFin"
                           value="<%= fechaFin %>"
                           required>
                </div>

                <div class="campo completo">
                    <label>Estado actual</label>
                    <div>
                        <span class="estado-actual">
                            <%= estado %>
                        </span>
                    </div>
                    <span class="ayuda">
                        Puedes modificar el estado desde el listado de promociones.
                    </span>
                </div>

            </div>

            <div class="acciones">

                <a href="<%= contexto %>/admin/promociones"
                   class="boton boton-secundario">
                    Cancelar
                </a>

                <button type="submit" class="boton">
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

