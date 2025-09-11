<%-- 
    Document   : nosotros
    Created on : 16 jul. 2024, 18:30:18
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
        }
        .section {
            width: 50%;
            background-color: #F8F8F8;
            margin: 20px auto; 
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease-in-out;
            box-sizing: border-box; 
        }

        .section:hover {
            transform: scale(1.02);
        }

        .section h2 {
            font-size: 24px;
            margin-bottom: 10px;
            color: hotpink; 
        }

        .section p {
            font-size: 16px;
            font-family: cursive;
        }

        .section ul {
            list-style: disc;
            padding-left: 20px;
            font-size: 16px;
            font-family: cursive;
        }

        .section ul li {
            margin-bottom: 10px;
        }

        #video {
            position: relative;
            width: 100%;
            padding-bottom: 56.25%; 
            overflow: hidden;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
        }

        #video iframe {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border: none;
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
    <div class="section">
            <h2>Historia de Dulces Delicias</h2>
            <p>Creada en el año 2010, “Dulces Delicias" es mucho más que una pastelería; es un rincón de sueños dulces hecho realidad. Fue fundada por la visionaria Aurora Pérez, apasionada amante de la repostería e inspirada en las recetas secretas de su entrañable abuela. Sus modestos inicios se remontan a una pequeña boutique en el barrio local, pero gracias a la calidad incomparable de sus productos y la pasión incansable de Aurora, rápidamente ganó el corazón de clientes fieles. Hoy en día, cuenta con orgullo con dos ubicaciones en la ciudad.
                Los numerosos premios y reconocimientos, incluido el codiciado "Premio a la Mejor Pastelería de la Ciudad" durante tres años consecutivos, atestiguan la dedicación incansable de Aurora a la excelencia en la repostería. Más allá de sus creaciones excepcionales, "Dulces Delicias" es un miembro activo de la comunidad, participando en eventos benéficos y donando generosamente pasteles para recaudar fondos en diversas causas. Además, el compromiso con la formación de la próxima generación de reposteros se refleja en sus programas de pasantías, donde jóvenes entusiastas tienen la oportunidad de explorar el mundo del arte de la repostería bajo la tutela de Aurora.
                En "Dulces Delicias", cada bocado es una celebración de la tradición, el sabor y el compromiso con la comunidad. Cada visita es un viaje en el tiempo, recordando los momentos especiales compartidos alrededor de una mesa llena de creaciones deliciosas. Este rincón mágico de repostería continúa cautivando a quienes tienen el placer de cruzar su umbral.
            </p>
        </div>

        <div class="section">
            <h2>Misión de Dulces Delicias</h2>
            <p>Nuestra misión es crear dulces que llenen de felicidad a nuestros clientes y marquen momentos especiales en sus vidas. Nos esforzamos por utilizar ingredientes de alta calidad y técnicas artesanales para ofrecer experiencias gustativas inolvidables.</p>
        </div>

        <div class="section">
            <h2>Visión de Dulces Delicias</h2>
            <p>Nuestra visión es ser reconocidos como la mejor pastelería, no solo por la calidad excepcional de nuestros productos, sino también por nuestro compromiso con la satisfacción del cliente y la innovación continua en la industria de la pastelería. Queremos expandir nuestra presencia a nivel nacional e internacional, compartiendo nuestra pasión por los dulces con el mundo entero.</p>
        </div>

        <div class="section">
            <h2>Valores de Dulces Delicias</h2>
            <ul>
                <li>Calidad: Buscamos la excelencia en cada detalle y nos esforzamos por ofrecer productos de la más alta calidad.</li>
                <li>Compromiso: Estamos comprometidos con la satisfacción de nuestros clientes y con superar sus expectativas en cada interacción.</li>
                <li>Innovación: Buscamos constantemente nuevas ideas y enfoques creativos para mejorar nuestros productos y servicios.</li>
                <li>Trabajo en equipo: Valoramos y fomentamos un ambiente colaborativo donde todos los miembros del equipo aportan su talento para lograr un objetivo común.</li>
                <li>Sostenibilidad: Nos preocupamos por el medio ambiente y nos esforzamos por operar de manera responsable y sostenible.</li>
            </ul>
        </div>

        <div class="section">
            <h2>Nuestro Equipo</h2>
            <p>En Dulces Delicias contamos con un equipo altamente capacitado y apasionado por la pastelería. Cada miembro de nuestro equipo contribuye con su experiencia y dedicación para crear los dulces más deliciosos y sorprendentes.</p> 
            <div id="video"><aside><iframe src="https://www.youtube.com/embed/nI2tfHUAN1s?si=ap0q9JTnkDQz8LKk" title="YouTube video player" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe></aside></div>
        </div>
        
        <div class="section">
            <h2>Nuestras Recetas</h2>
            <p>En Dulces Delicias contamos emblemáticas y deliciosas recetas que satisfacerán los paladares de todos nuestros comensales.</p> 
            <div id="video"><iframe src="https://www.youtube.com/embed/OKBJoWKNALQ?si=_qxV0hvPmwmHfLDy" title="YouTube video player" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe></aside></div>
        </div>

        <div class="section">
            <h2>Proceso de Producción</h2>
            <p>Nuestro proceso de producción combina técnicas tradicionales y modernas para garantizar la frescura y el sabor excepcional de cada dulce que sale de nuestra pastelería. Desde la selección de ingredientes hasta el horneado y la decoración, cada paso es llevado a cabo con cuidado y atención al detalle.</p>
        </div>
        <br><br>
    </div>                            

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
</html>
