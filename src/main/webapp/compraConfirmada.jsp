<%-- 
    Document   : compraConfirmada
    Created on : 28 nov 2026, 19:42:45
    Author     : yosah
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    Object compra = session.getAttribute("compraConfirmada");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    if (compra == null) {
        response.sendRedirect(request.getContextPath() + "/inicio.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Compra confirmada | DY Movie Planet</title>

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
            max-width: 520px;
            width: 100%;
            padding: 40px 30px;
            background: white;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.10);
        }

        .icono {
            width: 85px;
            height: 85px;
            margin: 0 auto 22px;
            border-radius: 50%;
            background: #d9f7e5;
            color: #198754;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 45px;
        }

        h1 {
            color: #211c84;
            margin-bottom: 15px;
        }

        p {
            color: #555;
            line-height: 1.6;
            margin-bottom: 18px;
        }

        .compra {
            background: #f4f5fb;
            padding: 16px;
            border-radius: 10px;
            margin: 22px 0;
            color: #211c84;
            font-weight: bold;
        }

        .estado {
            color: #198754;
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
        }

        .boton:hover {
            background: #211c84;
        }
    </style>
</head>

<body>

    <div class="contenedor">

        <div class="icono">✓</div>

        <h1>¡Compra confirmada!</h1>

        <div class="estado">Pago aprobado</div>

        <p>
            Tu compra se confirmó correctamente.
            Tus boletos han sido registrados en DY Movie Planet.
        </p>

        <div class="compra">
            Número de compra: #<%= compra %>
        </div>

        <p>
            ¡Gracias por elegirnos! Esperamos que disfrutes tu película.
        </p>

        <a class="boton"
           href="<%= request.getContextPath() %>/inicio.jsp">
            Volver al inicio
        </a>

    </div>

</body>
</html>

