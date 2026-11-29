<%-- 
    Document   : pagoPendiente
    Created on : 28 nov 2026, 19:23:11
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Object compra = session.getAttribute("idCompra");

    if (compra == null) {
        response.sendRedirect(request.getContextPath() + "/carrito.jsp");
        return;
    }

    String idCompra = compra.toString();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Compra pendiente | DY Movie Planet</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f4f5fb;
            padding: 20px;
        }

        .contenedor {
            width: 100%;
            max-width: 520px;
            background: white;
            padding: 40px 30px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.10);
        }

        .icono {
            width: 85px;
            height: 85px;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #fff3cd;
            color: #d69e00;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 42px;
        }

        h1 {
            color: #211c84;
            margin-bottom: 15px;
        }

        p {
            color: #555;
            line-height: 1.6;
            margin-bottom: 15px;
        }

        .compra {
            background: #f4f5fb;
            padding: 15px;
            border-radius: 10px;
            margin: 22px 0;
            color: #211c84;
            font-weight: bold;
        }

        .estado {
            display: inline-block;
            padding: 8px 15px;
            background: #fff3cd;
            color: #856404;
            border-radius: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .boton {
            display: inline-block;
            background: #4d55cc;
            color: white;
            text-decoration: none;
            padding: 13px 25px;
            border-radius: 9px;
            font-weight: bold;
            transition: 0.3s;
        }
        
        button.boton {
            border: none;
            cursor: pointer;
            font-size: 15px;
        }

        .boton:hover {
            background: #211c84;
        }

        .nota {
            font-size: 13px;
            color: #777;
            margin-top: 22px;
        }
    </style>
</head>


<body>

    <div class="contenedor">

        <div class="icono">⌛</div>

        <h1>¡Compra registrada!</h1>

        <div class="estado">Pago pendiente</div>

        <p>
            Tu compra se registró correctamente en DY Movie Planet.
            Estamos esperando la confirmación del pago.
        </p>

        <div class="compra">
            Número de compra: #<%= idCompra %>
        </div>

        <p>
            Una vez confirmado el pago, podrás obtener tus boletos.
        </p>

        <!-- Botón para confirmar el pago -->
        <form action="<%= request.getContextPath() %>/confirmarPago"
              method="POST">

            <button type="submit" class="boton">
                Confirmar pago simulado
            </button>

        </form>

        <br>

        <!-- Botón para regresar al inicio -->
        <a class="boton"
           href="<%= request.getContextPath() %>/inicio.jsp">
            Volver al inicio
        </a>

        <div class="nota">
            DY Movie Planet | Tu experiencia comienza aquí.
        </div>

    </div>

</body>

</html>
