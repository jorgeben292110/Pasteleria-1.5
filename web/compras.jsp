<%-- 
    Document   : compras
    Created on : 5 jul. 2024, 19:29:19
    Author     : leoch
--%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Producto"%>
<%@page import="Modelo.ProductoDAO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Productos</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        /* Estilos personalizados */
        body, html {
            height: 100%;
            margin: 0;
            display: flex;
            flex-direction: column;
        }
        .content {
            flex: 1;
        }
        .footer {
            background-color: #333;
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        body {
            padding-top: 50px;
            background-color: lightcyan;
        }
        .hero-section {
            background-color: #f8f9fa;
            padding: 100px 0;
            text-align: center;
        }
        .card {
            transition: transform 0.3s;
        }
        .card:hover {
            transform: scale(1.05);
        }
        .card-header {
            background-color: hotpink;
            text-align: center;
            color: white;
            width: auto;
            font-weight: bold;
            font-size: 20px;
            padding: 10px;
        }
        .card-body {
            text-align: center;
        }
        .card-body i {
            font-style: italic;
            color: #555;
        }
        .card-footer {
            text-align: center;
            padding: 10px;
        }
        .description-label {
            font-size: 16px;
            color: #555;
            margin-top: 10px;
            padding: 5px;
            background-color: #F8F8F8;
            border-radius: 5px;
        }
        .hover-effect {
            transition: transform 0.3s ease;
        }
        .hover-effect:hover {
            transform: scale(1.1);
        }
        .social-icons {
            margin-top: 10px;
        }
        .social-link {
            color: white;
            margin: 0 5px;
        }
        .social-link:hover {
            color: hotpink;
        }
        .col-sm-4 {
            margin-bottom: 20px;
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
    <header class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
        <div class="container">
            <a class="navbar-brand " href="#" style="font-family: 'Pacifico', cursive; font-size: 24px; color: plum; text-decoration: none;">DULCES DELICIAS</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="index.jsp"><i class="fa-solid fa-house"></i> Inicio</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorCompra?accion=listarProductos"><i class="fa-solid fa-utensils"></i> Productos</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${not empty sessionScope.usuario ? 'controladorCompra?accion=Carrito' : 'javascript:void(0);'}" onclick="${empty sessionScope.usuario ? 'alert(\'Necesitas iniciar sesión para poder hacer esta acción.\');' : ''}">
                            <i class="fa-solid fa-cart-shopping"></i> (<label style="color: #dc3545">${contador}</label>) Carrito
                        </a>
                    </li>
                </ul>
                <form class="d-flex" role="search" onsubmit="return filtrarProductos()">
                    <input id="search-input" class="form-control me-2" type="search" placeholder="Search" aria-label="Ingrese">
                    <button class="btn btn-outline-success" style="background-color: hotpink; color: white; border-color: white" type="submit">Buscar</button>
                </form>
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <c:choose>
                            <c:when test="${not empty sessionScope.usuario}">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                                    <i class="fa-regular fa-user"></i> ${sessionScope.usuario.nombres}
                                </a>
                                <ul class="dropdown-menu" style="left: 0;">
                                    <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=<%= request.getRequestURI() %>">Cerrar Sesión</a></li>
                                </ul>
                            </c:when>
                            <c:otherwise>
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                                    <i class="fa-regular fa-user"></i>
                                </a>
                                <ul class="dropdown-menu" style="left: 0;">
                                    <li><a class="dropdown-item" href="login.jsp">Iniciar Sesión</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item" href="registro.jsp">Registrarse</a></li>
                                </ul>
                            </c:otherwise>
                        </c:choose>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    
    <div class="container mt-2 content">
        <br><br>
        <h1 style="text-align: center; color: hotpink; font-size: 50px">
            <b>Productos</b>
        </h1>
        <br>
        <div class="row" id="product-container">
            <c:forEach var="p" items="${productos}">
                <div class="col-sm-4 mb-4" data-nombre="${p.getNombre().toLowerCase()}">
                    <div class="card">
                        <div class="card-header">
                            <label>${p.getNombre()}</label>
                        </div>
                        <div class="card-body" style="text-align: center; padding: 20px;">
                                                        <img src="${p.getFoto()}" width="200" height="180" style="border-radius: 10px; box-shadow: 0 0 5px rgba(0,0,0,0.1); margin-bottom: 15px;" class="hover-effect" onclick="mostrarDescripcion('${p.getDescripcion()}')" />
                            <h5 class="card-title" style="font-size: 20px; margin-top: 10px;">s/.${p.getPrecio()}</h5>
                        </div>
                        <div class="card-footer text-center">
                            <label class="description-label" style="display: none">${p.getDescripcion()}</label>
                            <div>
                                <a href="javascript:void(0);" onclick="verificarSesion(${p.getIdProducto()}, 'agregar')" class="btn btn-outline-info hover-effect">Agregar al carrito</a>
                                <a href="javascript:void(0);" onclick="verificarSesion(${p.getIdProducto()}, 'comprar')" class="btn btn-danger btn-warning hover-effect">Comprar</a>
                            </div>
                        </div>

                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    <div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="productModalLabel">Descripción del Producto</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <br>
            <div class="modal-body" id="productDescription">
                
            </div>
            <br>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" style="background-color: red"data-bs-dismiss="modal">Cerrar</button>
            </div>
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
    <br><br>
    <footer class="footer">
        <div class="container text-center">
            <p>Síguenos en las redes sociales:</p>
            <div class="social-icons">
                <a href="#" class="social-link"><i class="fab fa-facebook fa-2x"></i></a>
                <a href="#" class="social-link"><i class="fab fa-instagram fa-2x"></i></a>
                <a href="#" class="social-link"><i class="fab fa-twitter fa-2x"></i></a>
            </div>
            <p>&copy; 2024 Dulces Delicias - Todos los derechos reservados</p>
        </div>
    </footer>
    
    <!-- JavaScript para verificar sesión y agregar al carrito -->
    <script>
        let stockVirtual = {};

        <c:forEach var="p" items="${productos}">
            stockVirtual[${p.getIdProducto()}] = ${p.getStock()};
        </c:forEach>

        function verificarSesion(idProducto, accion) {
            <c:choose>
                <c:when test="${not empty sessionScope.usuario}">
                    if (accion === 'agregar') {
                        if (stockVirtual[idProducto] > 0) {
                            agregarAlCarrito(idProducto);
                        } else {
                            alert('Producto sin stock');
                        }
                    } else if (accion === 'comprar') {
                        if (stockVirtual[idProducto] > 0) {
                            comprarProducto(idProducto);
                        } else {
                            alert('Producto sin stock');
                        }
                    }
                </c:when>
                <c:otherwise>
                    alert('Necesitas iniciar sesión para poder hacer esta acción');
                </c:otherwise>
            </c:choose>
        }
        
        function agregarAlCarrito(idProducto) {
            var xhr = new XMLHttpRequest();
            xhr.open("GET", "controladorCompra?accion=AgregarCarrito&id=" + idProducto, true);
            xhr.setRequestHeader("X-Requested-With", "XMLHttpRequest");
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    if (xhr.responseText === "Producto sin stock") {
                        alert('Producto sin stock');
                    } else {
                        document.querySelector("label[style='color: #dc3545']").textContent = xhr.responseText;
                        stockVirtual[idProducto]--;
                    }
                }
            };
            xhr.send();
        }
        function comprarProducto(idProducto) {
    var xhr = new XMLHttpRequest();
    xhr.open("GET", "controladorCompra?accion=comprar&id=" + idProducto, true);
    xhr.setRequestHeader("X-Requested-With", "XMLHttpRequest");
    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4 && xhr.status === 200) {
            var response = JSON.parse(xhr.responseText);
            if (response.status === "error") {
                alert(response.message);
            } else if (response.status === "success") {
                stockVirtual[idProducto]--;
                // Redirigir al carrito solo si el producto fue agregado exitosamente
                window.location.href = 'controladorCompra?accion=Carrito';
            }
        }
    };
    xhr.send();
}

    </script>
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
    function filtrarProductos() {
            var input = document.getElementById("search-input").value.toLowerCase();
            var productos = document.querySelectorAll("#product-container .col-sm-4");

            productos.forEach(function (producto) {
                var nombre = producto.getAttribute("data-nombre");
                if (nombre.includes(input)) {
                    producto.style.display = "block";
                } else {
                    producto.style.display = "none";
                }
            });

            return false; // Evitar el envío del formulario
        }
</script>
<script>
    function mostrarDescripcion(descripcion) {
        // Asignar la descripción al cuerpo del modal
        document.getElementById('productDescription').textContent = descripcion;
        // Mostrar el modal
        var myModal = new bootstrap.Modal(document.getElementById('productModal'));
        myModal.show();
    }
</script>
    <!-- Bootstrap y JavaScript necesarios -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>