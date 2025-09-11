<%-- 
    Document   : libro
    Created on : 17 jul. 2024, 23:37:58
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ingresar Productos</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <script src="https://kit.fontawesome.com/a53f96b979.js" crossorigin="anonymous"></script>
    <style>
        body {
            background-color: lightcyan;
            padding-top: 80px; /* Espacio para el header fijo */
        }
        .table-container {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            min-height: calc(100vh - 160px); /* Altura mínima para evitar el footer */
        }
        .table-wrapper {
            width: 90%;
            max-width: 1000px;
            margin: auto;
        }
        .table {
            width: 100%;
            margin-bottom: 20px;
        }
                .navbar-brand {
            font-family: 'Pacifico', cursive;
            font-size: 24px;
            color: plum;
            text-decoration: none;
        }
        .dropdown-menu {
            right: 0;
            left: auto;
        }
        .navbar-var {
            margin-left: auto;
        }
    </style>
</head>
<body>
    <header class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
        <div class="container">
            <a style="color: plum" class="navbar-brand" href="#">DULCES DELICIAS</a>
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
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: hotpink;">
                            <i class="fa-regular fa-user" style="text-align: left"></i> ${sessionScope.usuario.nombres}
                        </a>
                        <ul class="dropdown-menu" style="left: 0;">
                            <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=libro">Cerrar Sesión</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    </header>
    
<div class="table-container">
        <div class="table-wrapper">
            <h2>Listado de Reclamaciones</h2>
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Descripción</th>
                        <th>Fecha</th>
                        <th>Foto</th>
                        <th>Usuario</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="reclamacion" items="${reclamaciones}">
                        <tr>
                            <td>${reclamacion.idReclamacion}</td>
                            <td>${reclamacion.descripcion}</td>
                            <td>${reclamacion.fechaReclamacion}</td>
                            <td><img src="${pageContext.request.contextPath}/${reclamacion.foto}" alt="Foto" style="width: 100px; height: auto;"></td>
                            <td>${reclamacion.nombreUsuario}</td>
                            <td>
                                <form action="controladorReclamacion" method="post" style="display:inline;">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="idReclamacion" value="${reclamacion.idReclamacion}">
                                    <button type="submit" class="btn btn-danger">Eliminar</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <form action="controladorPDF" method="get"style="display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px;">
    <input type="hidden" name="tipo" value="reclamaciones">
    <button type="submit" class="btn btn-primary"><b>Descargar Lista de Sugerencias</b></button>
</form>  
        </div>
                      
    </div>
    
    <footer class="bg-dark text-light py-3">
        <div class="container text-center">
            <p>Síguenos en las redes sociales:</p>
            <div class="social-icons">
                <a href="#" class="social-link"><i class="fab fa-facebook fa-2x"></i></a>
                <a href="#" class="social-link"><i class="fab fa-instagram fa-2x"></i></a>
                <a href="#" class="social-link"><i class="fab fa-twitter fa-2x"></i></a>
            </div>
            <p>&copy; 2024 Dulces Delicias - Todos los derechos reservados </p>
        </div>
    </footer>
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" 
    integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    
</body>
</html>
