<%-- 
    Document   : inpreguntas
    Created on : 17 jul. 2024, 19:40:18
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
            color: hotpink;
            font-family: Arial, sans-serif;
        }
        .container-form {
            background-color: white;
            border-radius: 8px;
            padding: 30px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .form-title {
            text-align: center;
            margin-bottom: 30px;
            color: hotpink;
        }
        .form-control {
            border-color: hotpink;
        }
        .btn-primary {
            background-color: hotpink;
            border-color: hotpink;
        }
        .btn-primary:hover {
            background-color: #ff80b3;
            border-color: #ff80b3;
        }
        .table thead {
            background-color: hotpink;
            color: white;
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
                        <a class="nav-link active" aria-current="page" href="controladorProducto?accion=mostrarProductos"><i class="fa-solid fa-house"></i> Productos</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorSugerencia?accion=mostrar"><i class="fa-solid fa-utensils"></i> Sugerencias</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorReclamacion?accion=mostrarReclamaciones"><i class="fa-solid fa-birthday-cake"></i>Reclamaciones</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorPregunta?accion=mostrar"><i class="fa-solid fa-question"></i>Preguntas y Respuestas</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="controladorCompra?accion=listarDetallesCompra"><i class="fa-solid fa-gift"></i>Compras</a>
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
                                    <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=inpreguntas">Cerrar Sesión</a></li>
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
    <div class="hero" style="background-color: lightcyan;" >
        <br><br>
<div class="container mt-5">
    <div class="row" style="margin-bottom: 30px; ">
            <div class="col-md-8 offset-md-2">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h4>Formulario de Pregunta</h4>
                    </div>
                    <div class="card-body">
                        <form action="controladorPregunta" method="post">
                            <input type="hidden" name="accion" value="agregar">
                            <div class="mb-3">
                                <label for="pregunta" class="form-label">Pregunta:</label>
                                <textarea class="form-control" id="pregunta" name="pregunta" rows="3" required></textarea>
                            </div>
                            <div class="mb-3">
                                <label for="respuesta" class="form-label">Respuesta:</label>
                                <textarea class="form-control" id="respuesta" name="respuesta" rows="3" required></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary">Agregar Pregunta</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
        <div class="container mt-5">
        <h2 class="text-center" style="color: hotpink; margin-top: 70px;">Preguntas y Respuestas</h2>
        <table class="table table-striped table-bordered">
            <thead>
                <tr>
                    <th>ID Pregunta</th>
                    <th>Pregunta</th>
                    <th>Respuesta</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="pregunta" items="${preguntas}">
                    <tr>
                        <td>${pregunta.idPregunta}</td>
                        <td><c:out value="${pregunta.pregunta}" /></td>
                        <td><c:out value="${pregunta.respuesta}" /></td>
                        <td>
                                <form action="controladorPregunta" method="post">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="idPregunta" value="${pregunta.idPregunta}">
                                    <button type="submit" class="btn btn-danger btn-sm">Eliminar</button>
                                </form>
                            </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
        <br><br>
        </div>
    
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

</html>
