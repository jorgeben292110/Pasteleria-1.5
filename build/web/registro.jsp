<%-- 
    Document   : registro
    Created on : 12 jul. 2024, 17:52:33
    Author     : leoch
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 100vh;
            margin: 0;
            background-color: #f8f9fa;
            font-family: Arial, sans-serif;
        }

        .hero-section {
            background-color: lightcyan;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            flex-grow: 1; /* Para que ocupe todo el espacio vertical restante */
        }

        .hero-section h1 {
            font-size: 64px;
            font-weight: bold;
            color: hotpink;
            text-transform: uppercase;
            margin-top: 80px;
            transform: rotate(-3deg);
            transform-origin: left top 0;
            margin-bottom: 100px;
        }
        
        footer {
            background-color: #343a40;
            color: white;
            padding: 10px 0;
            text-align: center;
            width: 100%;
            clear: both;
            margin-top: auto; /* Asegura que el footer esté siempre pegado abajo */
        }

        .formulario {
            width: 40%;
            background-color: #ffffff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            margin: 0 auto; /* Centra el formulario horizontalmente */
        }

        .formulario form {
            display: flex;
            flex-direction: column;
        }

        .mb-3 {
            margin-bottom: 15px;
        }

        .form-label {
            font-weight: bold;
        }

        .form-control {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }

        .form-control:focus {
            outline: none;
            border-color: #4CAF50;
            box-shadow: 0 0 8px rgba(0, 128, 0, 0.2);
        }

        .btn-primary {
            background-color: #007bff;
            color: #fff;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 4px;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .btn-primary:hover {
            background-color: hotpink;
        }

        .invalid-feedback {
            color: red;
            font-size: 12px;
        }

        .social-icons {
            margin-top: 10px;
        }

        .social-link {
            color: white;
            margin: 0 10px;
        }

        #scrollBtn {
            display: none;
        }

        /* Estilo para el mensaje de validación */
        .password-validation {
            font-size: 12px;
            color: green;
        }

        .password-validation.error {
            color: red;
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
    <header class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="#" style="font-family: 'Pacifico', cursive; font-size: 24px; color: plum; text-decoration: none;">DULCES DELICIAS</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="index.jsp"><i class="fas fa-home"></i> Inicio</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorCompra?accion=listarProductos"><i class="fas fa-utensils"></i> Productos</a>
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
                <ul class="navbar-nav">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;"><i class="far fa-user"></i> </a>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="login.jsp">Iniciar Sesión</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    <section id="hero" class="hero-section">
        <div id="formulario" class="formulario">
            <h1 style="margin-bottom: 5px; margin-top: 20px">Regístrate</h1>
            <form action="controladorUser?accion=registrar" method="post" class="needs-validation" novalidate>
                <div class="mb-3">
                    <label for="dni" class="form-label">DNI:</label>
                    <input type="text" class="form-control" id="dni" name="dni" maxlength="9" required>
                    <div class="invalid-feedback">
                        Por favor, ingrese un DNI válido.
                    </div>
                </div>
                <div class="mb-3">
                    <label for="nombres" class="form-label">Nombres:</label>
                    <input type="text" class="form-control" id="nombres" name="nombres" required>
                    <div class="invalid-feedback">
                        Por favor, ingrese su nombre.
                    </div>
                </div>
                <div class="mb-3">
                    <label for="direccion" class="form-label">Dirección:</label>
                    <input type="text" class="form-control" id="direccion" name="direccion" required>
                    <div class="invalid-feedback">
                        Por favor, ingrese su dirección.
                    </div>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Email:</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                    <div class="invalid-feedback">
                        Por favor, ingrese un email válido.
                    </div>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Contraseña:</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                    <div class="invalid-feedback">
                        Por favor, ingrese una contraseña.
                    </div>
                </div>
                <div class="mb-3">
                    <label for="confirm-password" class="form-label">Confirmar Contraseña:</label>
                    <input type="password" class="form-control" id="confirm-password" name="confirm-password" required>
                    <div class="password-validation"></div>
                </div>
                ¿Ya tienes una cuenta?
                <a href="login.jsp">Iniciar Sesión</a>
                <br>
                <input type="hidden" name="id_tipo" value="2">
                <button type="submit" class="btn btn-primary">Registrar</button>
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
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Función para validar que las contraseñas coincidan
        document.getElementById('password').addEventListener('keyup', function() {
            var password = document.getElementById('password');
            var confirm_password = document.getElementById('confirm-password');
            var message = document.querySelector('.password-validation');
            if (password.value != confirm_password.value) {
                message.innerHTML = 'Las contraseñas no coinciden';
                message.classList.add('error');
            } else {
                message.innerHTML = 'Las contraseñas coinciden';
                message.classList.remove('error');
            }
        });

        // Para asegurarse de que la validación se realice cuando se completa el campo confirmar contraseña
        document.getElementById('confirm-password').addEventListener('keyup', function() {
            var password = document.getElementById('password');
            var confirm_password = document.getElementById('confirm-password');
            var message = document.querySelector('.password-validation');
            if (password.value != confirm_password.value) {
                message.innerHTML = 'Las contraseñas no coinciden';
                message.classList.add('error');
            } else {
                message.innerHTML = 'Las contraseñas coinciden';
                message.classList.remove('error');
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
