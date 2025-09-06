<%-- 
    Document   : miscompras
    Created on : 19 jul. 2024, 12:05:22
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrito de Compras</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: lightcyan;
        }

        .navbar-brand {
            font-family: 'Pacifico', cursive;
            font-size: 24px;
            color: hotpink;
            text-decoration: none;
        }

        .nav-link {
            color: white;
        }

        .nav-link:hover {
            color: hotpink;
        }

        #bot-container {
        display: none;
        position: fixed;
        top: 0;
        right: 0;
        width: 25%; /* Ancho fijo del contenedor desplegable */
        height: 100%; /* 100% de la altura disponible */
        background-color: rgba(255, 255, 255, 0.9);
        z-index: 9999;
        overflow: hidden; /* Ocultar la barra de desplazamiento vertical */
    }

    #bot-container > div:first-child {
        position: relative;
        height: 5%;
        background-color: hotpink;
    }

    #bot-container > div:first-child > div {
        display: flex;
        justify-content: space-between;
        align-items: center;
        height: 100%;
    }

    #bot-container > div:first-child > div > div:first-child {
        width: 80%;
        height: 100%;
        background-color: hotpink;
    }

    #bot-container > div:first-child > div > div:last-child {
        width: 20%;
        height: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    #bot-container > div:first-child > div > div:last-child button {
        width: 80%;
        height: 80%;
        background-color: hotpink;
        color: white;
        border: 2px solid white;
        border-radius: 50%;
        font-size: 18px;
    }

    #bot-content {
        height: calc(95% - 20px); /* Altura menos el espacio del encabezado */
        overflow: hidden; /* Ocultar cualquier desbordamiento */
    }

    #logo-link {
        display: block;
    }
    .gato {
        max-width: 1200px;
        margin: 20px auto;
    }
    .table-wrapper {
        overflow-x: auto;
        display: flex;
        justify-content: center;
    }
    .table {
        width: 100%;
        max-width: 1000px;
    }
    th, td {
        text-align: center;
        vertical-align: middle;
    }
    img {
        border-radius: 5px;
    }
    h1 {
        text-align: center;
        margin-bottom: 20px;
        font-weight: bold;
        color: hotpink;
    }
    thead th {
        background-color: #f8f9fa;
        color: #495057;
    }
    tbody tr:nth-child(odd) {
        background-color: #f2f2f2;
    }
    tbody tr:hover {
        background-color: #e9ecef;
    }
    </style>
    
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="#" style="font-family: 'Pacifico', cursive; font-size: 24px; color: plum; text-decoration: none;">DULCES DELICIAS</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
                aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="index.jsp">
                        <i class="fas fa-home"></i> Inicio
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="controladorCompra?accion=listarProductos">
                        <i class="fas fa-shopping-cart"></i> Seguir comprando
                    </a>
                </li>
                <li class="nav-item">
                        <a class="nav-link" href="controladorCompra?accion=Carrito">
                            <i class="fa-solid fa-cart-shopping"></i> (<label style="color: #dc3545">${contador}</label>) Carrito
                        </a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item dropdown">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario}">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                                <i class="fa-regular fa-user"></i> ${sessionScope.usuario.nombres}
                            </a>
                            <ul class="dropdown-menu" style="left: 0;">
                                <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=carrito">Cerrar Sesión</a></li>
                            </ul>
                        </c:when>
                        <c:otherwise>
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                                <i class="fa-regular fa-user"></i>
                            </a>
                            <ul class="dropdown-menu" style="left: 0;">
                                <li><a class="dropdown-item" href="login.jsp">Iniciar Sesión</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="#">Registrarse</a></li>
                            </ul>
                        </c:otherwise>
                    </c:choose>
                </li>
            </ul>
        </div>
    </div>
</nav>
<div class="gato">
    <h1>Tus Compras realizadas</h1>
    <div class="table-wrapper">
        <table class="table table-striped table-bordered">
            <thead>
                <tr>
                    <th>ID Compra</th>
                    <th>Producto</th>
                    <th>Nombre del Producto</th>
                    <th>Cantidad</th>
                    <th>Precio Unitario</th>
                    <th>Precio Total</th>
                    <th>Fecha</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="detalle" items="${listaCompras}">
                    <tr>
                        <td>${detalle.idCompra}</td>
                        <td><img src="${pageContext.request.contextPath}/${detalle.fotoProducto}" alt="Foto del Producto" width="100"></td>
                        <td>${detalle.nombreProducto}</td>
                        <td>${detalle.cantidad}</td>
                        <td>S/.${detalle.precioUnitario}</td>
                        <td>S/.${detalle.total}</td>
                        <td>${detalle.fecha}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<a href="#" id="logo-link" onclick="toggleBot()" style="display: block;">
    <img src="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" alt="Logo de la página" id="logo-image" style="width: 100px; height: 100px; border: 4px solid hotpink;">
    </a>
    <div id="bot-container" style="display: none; position: fixed; top: 0; right: 0; width: 25%; height: 100%; background-color: rgba(255, 255, 255, 0.9); z-index: 9999; overflow: hidden;">
        <!-- Encabezado con botón para cerrar -->
        <div style="position: relative; height: 5%; background-color: hotpink;">
            <div style="display: flex; justify-content: space-between; align-items: center; height: 100%;">
                <!-- Rectángulo hotpink -->
                <div style="width: 80%; height: 100%; background-color: hotpink;"></div>
                <!-- Cuadrado con borde blanco y X -->
                <div style="width: 20%; height: 100%; display: flex; justify-content: center; align-items: center;">
                    <button onclick="toggleBot()" style="width: 80%; height: 80%; background-color: hotpink; color: white; border: 2px solid white; border-radius: 50%; font-size: 18px;">X</button>
                </div>
            </div>
        </div>
        <!-- Contenido del bot -->
        <div id="bot-content" style="height: 95%; overflow: hidden;">
            <!-- Aquí va el contenido del bot, por ejemplo, el iframe de la página del bot -->
            <iframe src="https://poe.com/Anna-DulcesDelicias" style="width: 100%; height: 100%; border: none;"></iframe>
        </div>
    </div>
    <style>
    #logo-link {
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 100px;
        height: 100px;
        display: flex;
        justify-content: center;
        align-items: center;
        background-color: hotpink;
        z-index: 9999;
        text-decoration: none;
    }

    #logo-image {
        width: 80px;
        height: 80px;
    }
    
    .py-5{
        background-color: lightcyan;
    }
</style>                
<script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"
        integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
        crossorigin="anonymous"></script>
<script src="js/carro.js" type="text/javascript"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
        <script>
    function toggleBot() {
        event.preventDefault();
        var botContainer = document.getElementById('bot-container');
        var logoLink = document.getElementById('logo-link');
        
        if (botContainer.style.display === 'none') {
            // Abrir el contenedor del bot
            botContainer.style.display = 'block';
            logoLink.style.display = 'none'; // Ocultar la imagen del ícono
        } else {
            // Cerrar el contenedor del bot
            botContainer.style.display = 'none';
            logoLink.style.display = 'block'; // Mostrar la imagen del ícono
        }
    }
</script>
</body>
</html>
