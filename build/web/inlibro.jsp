<%-- 
    Document   : inlibro
    Created on : 16 jul. 2024, 23:43:42
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
   <script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dulces Delicias</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        /* Estilos personalizados */
          body {
            background-color: lightcyan;
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }
        .neko {
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            margin-top: 80px; /* Ajuste de margen superior para evitar solapamiento con el encabezado */
            width: 60%; /* Ancho del formulario ajustado */
            margin-left: auto; /* Centrar horizontalmente */
            margin-right: auto; /* Centrar horizontalmente */
        }
        .hero {
            background-color: lightcyan;
            padding-top: 50px;
            padding-bottom: 50px;
            display: flex;
            justify-content: center;
        }
        .form-container h2 {
            text-align: center;
            color: hotpink;
            font-weight: bold;
        }
        .form-group label {
            color: hotpink;
            font-weight: bold;
        }
        .form-group textarea,
        .form-group input[type="file"] {
            border: 2px solid hotpink;
            height: 100px; /* Ajuste de altura para el textarea */
        }
        .btn-primary {
            background-color: hotpink;
            border: none;
            width: 100%;
        }
        .btn-primary:hover {
            background-color: deeppink;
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
    .footer-links a {
        color: #fff;
        text-decoration: none;
        font-weight: bold;
    }

    .footer-links a:hover {
        text-decoration: underline;
    }

    .footer-links .mx-2 {
        color: #fff;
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
                        <a class="nav-link" href="nosotros.jsp"><i class="fa-solid fa-birthday-cake"></i>Nosotros</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorPregunta?accion=listarPreguntas"><i class="fa-solid fa-question"></i>Preguntas Frecuentes</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="contactanos.jsp"><i class="fa-solid fa-phone"></i>Contáctanos</a>
                    </li>

                </ul>
                <ul class="navbar-var">
                    <li class="nav-item dropdown">
                        <c:choose>
                            <c:when test="${not empty sessionScope.usuario}">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                                    <i class="fa-regular fa-user"></i> ${sessionScope.usuario.nombres}
                                </a>
                                <ul class="dropdown-menu" style="left: 0;">
                                    <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=${pageContext.request.requestURI}">Cerrar Sesión</a></li>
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
    <div class="hero">
    <div class="neko">
    <h2 style="text-align: center">Formulario de Reclamación</h2>
        <form id="reclamacionForm" action="controladorReclamacion" method="POST" enctype="multipart/form-data" onsubmit="return validarFormulario()">
            <div class="form-group">
                <label for="descripcion">Descripción:</label>
                <textarea class="form-control" id="descripcion" name="descripcion" rows="4" required></textarea>
            </div>
            <input type="hidden" id="fechaReclamacion" name="fechaReclamacion" value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm").format(new java.util.Date()) %>" required>
            <div class="form-group">
                <label for="foto">Adjuntar Evidencia(Foto):</label>
                <input type="file" class="form-control-file" id="foto" name="foto" onchange="mostrarVistaPrevia(this)">
            </div>
            <!-- Vista previa de la imagen -->
            <div id="vistaPreviaImagen" style="display: none;">
                <img id="imagenSeleccionada" src="#" alt="Vista Previa de la Imagen" style="max-width: 100%; max-height: 200px;">
            </div>
            <br>
            <input type="hidden" id="idUsuario" name="idUsuario" value="${sessionScope.usuario.idUsuario}" required>
            <button type="submit" class="btn btn-primary">Enviar Reclamación</button>
            <input type="hidden" name="accion" value="insertarReclamacion">
        </form>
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
<footer class="bg-dark text-light py-3">
    <div class="container text-center">
        <p>Síguenos en las redes sociales:</p>
        <div class="social-icons">
            <a href="#" class="social-link"><i class="fab fa-facebook fa-2x"></i></a>
            <a href="#" class="social-link"><i class="fab fa-instagram fa-2x"></i></a>
            <a href="#" class="social-link"><i class="fab fa-twitter fa-2x"></i></a>
        </div>
        <div class="footer-links mt-3">
            <a href="inlibro.jsp" class="footer-link">Libro de Reclamaciones</a>
            <span class="mx-2">|</span>
            <a href="insugerencias.jsp" class="footer-link">Sugerencias</a>
        </div>
        <p>&copy; 2024 Dulces Delicias - Todos los derechos reservados </p>
    </div>
</footer>
    </body>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" 
    integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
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
<script>
        function validarFormulario() {
            var usuarioId = "${sessionScope.usuario.idUsuario}";
            if (usuarioId === null || usuarioId === '') {
                // Mostrar mensaje de error y evitar el envío del formulario
                alert("Debes iniciar sesión para enviar una reclamación.");
                return false; // Evita el envío del formulario
            }
            return true; // Permite el envío del formulario si hay sesión activa
        }
        function mostrarVistaPrevia(input) {
            var vistaPrevia = document.getElementById('vistaPreviaImagen');
            var imagenSeleccionada = document.getElementById('imagenSeleccionada');

            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function(e) {
                    imagenSeleccionada.src = e.target.result;
                    vistaPrevia.style.display = 'block';
                };

                reader.readAsDataURL(input.files[0]);
            } else {
                imagenSeleccionada.src = '#';
                vistaPrevia.style.display = 'none';
            }
        }
    </script>
</html>


