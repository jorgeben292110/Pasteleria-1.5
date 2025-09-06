<%-- 
    Document   : sugerencias
    Created on : 17 jul. 2024, 02:10:37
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
        background-color: lightcyan; /* Cambia el color de fondo del cuerpo */
    }
    
    .neko {
        background-color: lightcyan; /* Fondo para la sección neko */
        padding: 20px;
        margin-top: 20px;
        
    }

    .hero {
        background-color: white; /* Fondo para el contenedor hero */
        padding: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        margin-top: 20px;
        width: 60%;
        margin: 0 auto;
    }

    .hero h1 {
        color: hotpink; /* Color del encabezado h1 */
        font-weight: bold;
        font-size: 24px;
        margin-bottom: 20px;
    }

    .table {
        background-color: white; /* Fondo para la tabla */
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    .table th, .table td {
        border: 1px solid #ccc; /* Borde de las celdas */
        padding: 8px;
    }

    .table thead {
        background-color: #f2f2f2; /* Fondo para el encabezado de la tabla */
    }

    .table tbody tr:nth-child(even) {
        background-color: #f9f9f9; /* Fondo para filas pares */
    }

    .table tbody tr:hover {
        background-color: #e6f7ff; /* Color de fondo al pasar el mouse */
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
                                    <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=sugerencias">Cerrar Sesión</a></li>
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
<div class="neko">
        <div class="hero">
            <h1>Lista de Sugerencias</h1>
            <c:if test="${not empty sugerencias}">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Id</th>
                            <th>Descripción</th>
                            <th>Fecha de Creación</th>
                            <th>Usuario</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${sugerencias}" var="sugerencia">
                            <tr>
                                <td>${sugerencia.idSugerencia}</td>
                                <td>${sugerencia.descripcion}</td>
                                <td>${sugerencia.fechaCreacion}</td>
                                <td>${sugerencia.nombreUsuario}</td> <!-- Aquí accedemos al nombreUsuario -->
                                <td>
                                    <form action="controladorSugerencia" method="post">
                                        <input type="hidden" name="accion" value="eliminar">
                                        <input type="hidden" name="idSugerencia" value="${sugerencia.idSugerencia}">
                                        <button type="submit" class="btn btn-danger">Eliminar</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${empty sugerencias}">
                <p>No hay sugerencias registradas.</p>
            </c:if>
        </div>
    <form action="controladorPDF" method="get"style="display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px;">
    <input type="hidden" name="tipo" value="sugerencias">
    <button type="submit" class="btn btn-primary"><b>Descargar Lista de Sugerencias</b></button>
</form>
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

