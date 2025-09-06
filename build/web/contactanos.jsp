<%-- 
    Document   : contactanos
    Created on : 16 jul. 2024, 19:36:29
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
            padding-top: 50px;
        }
        .hero{
            background-color: lightcyan;
            padding: 20px;
        }
        .hero-1{
            margin: 20px auto;
            text-align: center; /* Centra el contenido dentro de hero-1 */
        }
        h1 {
            text-align: center;
            color: #333;
            padding: 10px;
            background-color: lightskyblue;
            width: 50%;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin: 0 auto; /* Centra el h1 horizontalmente */
        }

        h1:hover{
            color: #fff;
            background-color: #5d8dff;
        }

        .tab-container {
            text-align: center;
            display: flex;
            flex-direction: row;
            justify-content: space-between;
            width: 50%;
            margin-bottom: 10px;
            border-radius: 10px;
            background-color: lightskyblue;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin: 0 auto;
            margin-bottom: 10px;
        }

        .tab {
            padding: 10px;
            color: #333;
            cursor: pointer;
            border-radius: 10px;
            flex-grow: 1;
            text-align: center;
        }

        .tab:hover{
            color: #fff;
            background-color: #5d8dff;
        }

        .tab-content-container {
            width: 50%;
            margin: 0 auto;
            margin-bottom: 20px;
        }

        .tab-content {
            display: none;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #0033ff;
            background-color: lightskyblue;
            margin-bottom: 20px;
            width: 100%;
        }

        .tab-content.active {
            display: block;
        }

        .tab-content-container1 {
            width: 50%;
            margin: 0 auto; /* Centra el contenedor de contenido1 horizontalmente */
        }

        #ubicanos iframe{
        width: 100%;
        height: 75vh;
        }
        .contact-list {
            list-style: none;
            padding: 0;
            text-align: center;

        }
        .contact-list li {
            font-weight: bold;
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
        <br><br>
        <h1 style="font-family: cursive; color: hotpink"><b>Contáctanos</b></h1>
        <div class="hero-1">
        <div class="tab-container">
            <div style="color: hotpink" class="tab active" onclick="toggleContactTab('contacto')"><b>Números de Contacto</b></div>
            <div style="color: hotpink" class="tab" onclick="toggleContactTab('whatsapp')"><b>Chat de WhatsApp</b></div>
            <div style="color: hotpink" class="tab" onclick="toggleContactTab('correos')"><b>Correos de Contacto</b></div>
        </div>
        <div class="tab-content-container">
            <div id="contacto" class="tab-content">
                <p><b>Números de contacto:</b></p>
                <ul class="contact-list">
                    <li>Teléfono 1: 123456789</li>
                    <li>Teléfono 2: 987654321</li>
                </ul>
            </div>

            <div id="whatsapp" class="tab-content">
                <p><b>Chat de WhatsApp:</b></p>
                <ul class="contact-list">
                    <li><a href="https://wa.me/123456789" target="_blank">Chatea con nosotros</a></li>
                </ul>
            </div>

            <div id="correos" class="tab-content">
                <p><b>Correos de Contacto:</b></p>
                <ul class="contact-list">
                    <li>Correo 1: pedidos@dulcesdelicias.com</li>
                    <li>Correo 2: info@dulcesdeliciasbakery.com</li>
                </ul>
            </div>
        </div>
        <div class="tab-container">
            <div style="color: hotpink" class="tab active" onclick="toggleLocationTab('ubicacion1')"><b>Ubicación 1</b></div>
            <div style="color:hotpink" class="tab" onclick="toggleLocationTab('ubicacion2')"><b>Ubicación 2</b></div>
        </div>
        <div class="tab-content-container1">
            <div id="ubicacion1" class="tab-content">
                <p><b>Ubicación 1:</b></p>
                <div id="ubicanos">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3900.710491552048!2d-77.03308982521295!3d-12.13195018811158!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x9105b7e1b4b5a533%3A0xa549043226dcfb18!2sLarcomar!5e0!3m2!1ses-419!2spe!4v1694989912173!5m2!1ses-419!2spe" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                </div>
            </div>

            <div id="ubicacion2" class="tab-content">
                <p><b>Ubicación 2:</b></p>
                <div id="ubicanos">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3901.283270628548!2d-77.03167852521355!3d-12.092749788147726!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x9105c98d834c6e31%3A0x982994857a39b8c1!2sSan%20Isidro!5e0!3m2!1ses-419!2spe!4v1694990056687!5m2!1ses-419!2spe" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                </div>
            </div>
        </div>
        </div>
        <br>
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
        document.getElementById('contacto').classList.add('active');
        document.getElementById('ubicacion1').classList.add('active');
        
        function toggleContactTab(tabId) {
            const contactTabs = document.querySelectorAll('#contacto, #whatsapp, #correos');
            contactTabs.forEach(contactTab => contactTab.classList.remove('active'));
            document.getElementById(tabId).classList.add('active');
        }

        function toggleLocationTab(tabId) {
            const locationTabs = document.querySelectorAll('#ubicacion1, #ubicacion2');
            locationTabs.forEach(locationTab => locationTab.classList.remove('active'));
            document.getElementById(tabId).classList.add('active');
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
</script>
</html>


