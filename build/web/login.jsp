<%-- 
    Document   : login
    Created on : 6 jul. 2024, 16:42:31
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
   <script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesion</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            width: 100%;
            height: 100vh;
            margin: 0;
            background-color: #f8f9fa;
        }
        .hero-section {
            background-color: lightcyan;
            padding: 50px;
            width: 100%;
            height: 100%;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 10px;
        }
        .hero-section h1 {
            font-size: 44px;
            font-weight: bold;
            color: hotpink;
            text-transform: uppercase;
            margin-top: 80px;
            text-align: center;
            transform: rotate(-3deg);
            transform-origin: left top 0;
        }
        .tab-container {
            text-align: center;
            display: flex;
            flex-direction: row;
            justify-content: center;
            border-radius: 10px 10px 0px 0px;
            border: 3px solid hotpink;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .tab {
            padding: 10px;
            color: #333;
            cursor: pointer;
            flex-grow: 1;
            text-align: center;
        }
        .tab:hover {
            border-radius: 10px 10px 0px 0px;
            color: #fff;
            background-color: hotpink;
        }
        .tab-content-container {
            width: 100%;
            max-width: 400px;
            margin: 0 auto;
            
        }
        .tab-content {
            display: none;
            padding: 20px;
            text-align: center;
            border-radius: 0px 0px 10px 10px;
            border: 3px solid hotpink;
            background-color: #fff;
            margin-bottom: 20px;
        }
        .tab-content:hover {
            color: #fff;
            background-color: hotpink;
        }
        .tab-content.active {
            display: block;
        }
        footer {
            width: 100%;
            background-color: #343a40;
            color: white;
            padding: 10px 0;
            text-align: center;
            position: absolute;
            bottom: 0;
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
            <a class="navbar-brand" href="#" style="font-family: 'Pacifico', cursive; font-size: 24px; color: plum; text-decoration: none;">DULCES DELICIAS</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="index.jsp"><i class="fa-solid fa-house"></i>Inicio</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorCompra?accion=listarProductos"><i class="fa-solid fa-utensils"></i>Productos</a>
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
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;"><i class="fa-regular fa-user"></i> </a>
                        <ul class="dropdown-menu" style="left: 0;">
                            <li><a class="dropdown-item" href="registro.jsp">Registrarse</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    <section id="hero" class="hero-section">
        <h1>Iniciar Sesión</h1>
        <div class="tab-content-container">
            <div class="tab-container">
                <div class="tab active" onclick="toggleTab('admin')">Administrador</div>
                <div class="tab" onclick="toggleTab('client')">Cliente</div>
            </div>
            <div id="admin-section" class="tab-content active">
                <h2>Administrador</h2>
                <form action="controladorUser?accion=adminLogin" method="post">
                    <label for="admin-correo">Correo:</label>
                    <input type="text" id="admin-correo" name="admin-correo" required>
                    <br><br>
                    <label for="admin-password">Contraseña:</label>
                    <input type="password" id="admin-password" name="admin-password" required>
                    <br><br>
                    <input type="submit" value="Iniciar sesión">
                </form>
            </div>
            <div id="client-section" class="tab-content">
                <h2>Cliente</h2>
                <form action="controladorUser?accion=clientLogin" method="post">
                    <label for="client-correo">Correo:</label>
                    <input type="text" id="client-correo" name="client-correo" required>
                    <br><br>
                    <label for="client-password">Contraseña:</label>
                    <input type="password" id="client-password" name="client-password" required>
                    <br><br>
                    <input type="submit" value="Iniciar sesión">
                    <br><br>
                    ¿No estás registrado?
                    <br> <a href="registro.jsp">Regístrate aquí</a>
                </form>
            </div>
            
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
            <p>&copy; 2024 Dulces Delicias - Todos los derechos reservados</p>
        </div>
    </footer>
    <button id="scrollBtn" title="Scroll to Top"><i class="fa fa-arrow-up"></i></button>
    <script src="https://code.jquery.com/jquery-3.2.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        function toggleTab(tab) {
            document.getElementById('admin-section').classList.remove('active');
            document.getElementById('client-section').classList.remove('active');

            if (tab === 'admin') {
                document.getElementById('admin-section').classList.add('active');
            } else if (tab === 'client') {
                document.getElementById('client-section').classList.add('active');
            }
        }
    </script>
    <script>
        $(document).ready(function() {
            const urlParams = new URLSearchParams(window.location.search);
            console.log(urlParams.toString()); // Esto mostrará todos los parámetros en la consola
            if (urlParams.get('registro') === 'exitoso') {
                alert('Registro exitoso');
            }
        });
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
</body>
</html>
