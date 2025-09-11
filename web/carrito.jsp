<%-- 
    Document   : carrito
    Created on : 5 jul. 2024, 18:39:50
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

        .form-control:focus {
            border-color: hotpink;
            box-shadow: none;
        }

        .btn-info {
            background-color: hotpink !important;
            border-color: hotpink !important;
        }

        .btn-info:hover {
            background-color: plum !important;
            border-color: plum !important;
        }

        .btn-danger {
            background-color: #dc3545 !important;
            border-color: #dc3545 !important;
        }

        .btn-danger:hover {
            background-color: #c82333 !important;
            border-color: #bd2130 !important;
        }

        .text-primary {
            color: hotpink !important;
            font-size: 50px;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th,
        .table td {
            padding: 10px;
            text-align: center;
            border: 1px solid #e0e0e0;
        }

        .table th {
            background-color: #f5f5f5;
            color: #333;
        }

        .table tbody tr:nth-child(even) {
            background-color: #fafafa;
        }

        .table img {
            display: block;
            margin: 0 auto;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            max-width: 100px;
            max-height: 80px;
        }

        .table .delete-btn {
            color: #fff;
            background-color: #dc3545;
            border-color: #dc3545;
        }

        .table .delete-btn:hover {
            background-color: #c82333;
            border-color: #bd2130;
        }

        #clock {
            font-family: "Arial Narrow", Arial, sans-serif;
            font-size: 28px;
            text-align: center;
            padding: 20px;
            background-color: #fff;
            border: 5px solid #ccc;
            border-radius: 10px;
            width: 200px;
            margin: 50px auto;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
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
                    <a class="nav-link" href="controladorCompra?accion=listarProductos">
                        <i class="fas fa-shopping-cart"></i> Seguir comprando
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="controladorCompra?accion=verCompras">
                        <i class="fas fa-gift"></i> Ver Compras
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
<div class="container mt-4">
    <h3 class="fw-bold fs-5 py-2 text-primary">RESUMEN DE COMPRA <i class="fas fa-store"></i></h3>
    <div class="row">
        <div class="col-sm-8">
            <table class="table table-hover">
                <thead>
                <tr>
                    <th>ITEM</th>
                    <th>PRODUCTO</th>
                    <th>DESCRIPCION</th>
                    <th>PRECIO</th>
                    <th>CANT</th>
                    <th>SUBTOTAL</th>
                    <th>ACCION</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="car" items="${carrito}">
                    <tr class="text-center">
                        <td>${car.item}</td>
                        <td>
                            <img src="${car.foto}" alt="${car.nombres}" width="100" height="80" style="border-radius: 5px; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);">
                            <br>${car.nombres}
                        </td>
                        <td>${car.descripcion}</td>
                        <td>S/.${car.preciocompra}</td>
                        <td>${car.cantidad}</td>
                        <td>S/.${car.subTotal}</td>
                        <td>
                            <a href="controladorCompra?accion=Delete&id=${car.idProducto}" class="btn btn-danger"
                               onclick="return confirm('¿Estás seguro de que deseas eliminar este elemento?')">Eliminar <i
                                    class="fas fa-trash"></i></a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
        <div class="col-sm-4">
            <div class="card">
                <div class="resumen" style="background-color: hotpink; padding: 20px; color:white">
                    <h3 class="fw-bold">Resumen <i class="fas fa-shopping-bag"></i></h3>
                </div>
                <div class="card-body">
                    <label class="fw-bold">Subtotal:</label>
                    <input type="text" value="S/.${totalPagar}0" readonly class="form-control">
                    <label class="fw-bold">Descuento:</label>
                    <input type="text" value="S/.0.00" readonly class="form-control">
                    <label class="fw-bold">Total a Pagar:</label>
                    <input type="text" value="S/.${totalPagar}0" readonly class="form-control">
                </div>
                <div class="card-footer">
                    <a href="Pago.jsp" class="btn btn-info btn-block">Generar Pago</a>
                    <a href="Tarjeta.jsp" class="btn btn-info btn-block">Comprar con Tarjeta</a>
                </div>
            </div>
            <div id="clock"></div>
            <script>
                function updateClock() {
                    var now = new Date();
                    var hours = now.getHours();
                    var minutes = now.getMinutes();
                    var seconds = now.getSeconds();

                    var timeString = hours.toString().padStart(2, '0') + ':' +
                        minutes.toString().padStart(2, '0') + ':' +
                        seconds.toString().padStart(2, '0');

                    document.getElementById('clock').textContent = timeString;
                }

                setInterval(updateClock, 1000);
            </script>
        </div>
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
    function checkSuccessMessage() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('mensaje') === 'compraexitosa') {
                alert('Compra realizada correctamente');
            }
        }

        document.addEventListener('DOMContentLoaded', checkSuccessMessage);
</script>
</body>
</html>
