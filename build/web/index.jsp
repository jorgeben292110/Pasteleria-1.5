<%-- 
    Document   : index
    Created on : 5 jul. 2024, 19:32:51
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
        .hero-section {
            background-color: lightcyan;
            padding: 100px 0;
            text-align: center;
            h1 {
        font-family: 'Pacifico', cursive;
        font-size: 64px;
        font-weight: bold;
        color: hotpink;
        text-transform: uppercase;
        text-align: center;
        transform: rotate(-3deg);
        transform-origin: left top 0;
        
        
    }
    #scrollBtn {
        display: none;
        position: fixed;
        bottom: 20px;
        right: 20px;
        z-index: 99;
        font-size: 18px;
        border: none;
        outline: none;
        background-color: #555;
        color: white;
        cursor: pointer;
        padding: 10px;
        border-radius: 4px;
    }

    #scrollBtn:hover {
        background-color: #333;
    }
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
    <section id="hero" class="hero-section">
    <div class="container" style="background-color: #fff; width: 100%; padding: 60px; border-radius: 30px; margin-top: -50px">
        <h1>
        <i class="fa-solid fa-birthday-cake "></i>
        Dulces Delicias
        <i class="fa-solid fa-birthday-cake"></i>
    </h1>
        <p class="lead">¡Bienvenido a Dulces Delicias! Aquí encontrarás los mejores pasteles y postres. Disfruta de nuestra gran selección de postres sabrosos.</p>

        <div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
            <ol class="carousel-indicators">
                <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></li>
                <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></li>
                <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></li>
                <li data-bs-target="#carouselExampleIndicators" data-bs-slide-to="3"></li>
            </ol>
            <div class="carousel-inner">
                <div class="carousel-item active" data-bs-interval="5000">
                    <img src="img/index-1.jpg" class="d-block w-100" alt="Imagen 1">
                </div>
                <div class="carousel-item">
                    <img src="img/index-2.png" class="d-block w-100" alt="Imagen 2">
                </div>
                <div class="carousel-item">
                    <img src="img/index-3.avif" class="d-block w-100" alt="Imagen 3">
                </div>
                <div class="carousel-item">
                    <img src="img/index-4.jpg" class="d-block w-100" alt="Imagen 3">
                </div>
            </div>
            <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </a>
            <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </a>
        </div>
    </div>
</section>
<section id="about" class="py-5" style="background-color: lightcyan;">
    <div class="container text-center" style="background-color: #fff; width: 100%; padding: 10px; border-radius: 30px; margin-top: -80px">
        <h2 style="font-family: 'Pacifico', cursive; color: hotpink; font-size: 32px; margin-bottom: 20px; animation: slide-in 1s ease-out;">Sobre Nosotros</h2>
        <p style="font-family: 'Arial', sans-serif; color: #555; font-size: 18px; margin-bottom: 30px; animation: slide-in 1s ease-out;">Nuestra misión es crear postres que llenen de felicidad a nuestros clientes y marquen momentos especiales en sus vidas. Nos esforzamos por utilizar ingredientes de alta calidad para ofrecer experiencias deliciosas e inolvidables.</p>
    </div>
</section>
<style>
    @keyframes slide-in {
        0% { opacity: 0; transform: translateX(-100%); }
        100% { opacity: 1; transform: translateX(0); }
    }
</style>
<section id="services">
    <div class="container">
    <h2 style="text-align: center; color: hotpink; font-family: 'Pacifico', cursive; font-size: 40px;">Nuestros Servicios</h2>
    <br>
    <div class="row">
      <div class="col-md-4">
        <div class="card text-center">
          <div class="card-body">
            <h5 class="card-title">Pasteles Deliciosos</h5>
            <p class="card-text">Ofrecemos una variedad de pasteles exquisitos y sabrosos, preparados con los mejores ingredientes y recetas tradicionales.</p>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card text-center">
          <div class="card-body">
            <h5 class="card-title">Tartas Personalizadas</h5>
            <p class="card-text">Disfruta de nuestras deliciosas tartas personalizadas, perfectas para cualquier ocasión especial y hechas a tu gusto.</p>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card text-center">
          <div class="card-body">
            <h5 class="card-title">Galletas y Brownies</h5>
            <p class="card-text">Saborea nuestras crujientes galletas y brownies, horneados a la perfección con una variedad de sabores irresistibles.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
<style>
 #services {
      background-color: lightcyan;
      padding: 20px;
    }

    .card {
      background-color: #fff;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      transition: transform 0.3s;
    }

    .card:hover {
      transform: scale(1.05);
    }

    .card-title {
      color: hotpink;
    }

    .card-text {
      color: #333;
    }
  </style>
  <script>
  const cards = document.querySelectorAll('.card');
  cards.forEach(card => {
    card.addEventListener('click', () => {
      card.classList.add('inflated');
      setTimeout(() => {
        card.classList.remove('inflated');
      }, 500);
    });
  });
</script>

<section id="contact" class="py-5">
    <div class="container" style="background-color: #fff; width: 35%; padding: 20px; border-radius: 30px" >
      
    <h2 style="text-align: center; font-size: 24px; font-weight: bold; margin-bottom: 20px; color: hotpink; font-family: 'Arial', sans-serif;">Realiza tus pedidos</h2>
    <p style="text-align: center; margin-bottom: 20px;">Si quieres solicitar un pedido personalizado manda aquí tu petición:</p>
    <form class="form.register" action="https://formspree.io/f/xldrdjzp" method="POST" style="max-width: 400px; margin: 0 auto;">
  <div style="margin-bottom: 20px;">
    <label for="nombre" style="display: block; font-weight: bold; margin-bottom: 5px;">Correo:</label>
    <input type="text" class="form-control" name="nombre" id="nombre" required style="width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px;" value="${sessionScope.usuario.email}">
  </div>
  <div style="margin-bottom: 20px; display: none;">
    <label for="email" style="display: block; font-weight: bold; margin-bottom: 5px;">Correo electrónico</label>
    <input type="email" class="form-control" name="_replyto" id="email" value="leochave8@gmail.com" required style="width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px;" >
  </div>
  <div style="margin-bottom: 20px;">
    <label for="mensaje" style="display: block; font-weight: bold; margin-bottom: 5px;">Mensaje</label>
    <textarea class="form-control" name="mensaje" id="mensaje" required style="width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px;"></textarea>
  </div>
  <button type="submit" class="btn btn-primary" style="width: 100%; padding: 10px; background-color: hotpink; color: #fff; border: none; border-radius: 5px;">Enviar</button>
</form>
  </div>
</section>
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
        <iframe src="https://poe.com/TWoUOp4LC-LhboA7vK1IFkytdi9FasKMEGtQ8wQZb7I" style="width: 100%; height: 100%; border: none;"></iframe>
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
</html>

