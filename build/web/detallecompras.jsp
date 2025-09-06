<%-- 
    Document   : detallecompras
    Created on : 19 jul. 2024, 08:44:55
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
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
            padding-top: 80px;
            background-color: lightcyan;
            font-family: Arial, sans-serif;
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
        h1 {
            font-weight: bold;
            color: hotpink;
            text-align: center;
            animation: fadeIn 2s ease-in-out;
        }
        table {
            width: 80%;
            border-collapse: collapse;
            margin: 20px auto; /* Center the table */
        }

        table th, table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        table th {
            background-color: lightcyan;
            color: hotpink;
        }

        table tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        table tr:hover {
            background-color: #ddd;
        }

        button {
            background-color: hotpink;
            color: white;
            border: none;
            padding: 8px 12px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 4px 2px;
            cursor: pointer;
        }

        button:hover {
            background-color: deeppink;
        }

        .table-container {
            display: flex;
            justify-content: center; /* Center the table */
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
                            <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=detalles">Cerrar Sesión</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    <h1 style="margin-top: 50px">Detalles de la Compra</h1>
    <table>
    <thead>
        <tr>
            <th>ID Compra</th>
            <th>Cantidad</th>
            <th>Total</th>
            <th>Precio Unitario</th>
            <th>Foto</th>
            <th>Usuario</th>
            <th>Acción</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="entry" items="${groupedDetails}">
            <c:set var="idCompra" value="${entry.key}" />
            <c:set var="detalles" value="${entry.value}" />
            
            <!-- Primera fila del grupo con rowspan para ID Compra y Acción -->
            <tr>
                <td rowspan="${detalles.size()}">${idCompra}</td>
                <td>${detalles[0].cantidad}</td>
                <td>${detalles[0].total}</td>
                <td>${detalles[0].precioUnitario}</td>
                <td><img src="${pageContext.request.contextPath}/${detalles[0].fotoProducto}" alt="Foto del Producto" width="100"></td>
                <td>${detalles[0].nombreUsuario}</td>
                <td rowspan="${detalles.size()}">
                    <form action="controladorCompra" method="post">
                        <input type="hidden" name="accion" value="eliminarCompra">
                        <input type="hidden" name="idCompra" value="${idCompra}">
                        <button type="submit">Eliminar</button>
                    </form>
                </td>
            </tr>
            
            <!-- Filas siguientes del mismo idCompra -->
            <c:forEach var="detalle" items="${detalles}" varStatus="status">
                <c:if test="${status.index > 0}">
                    <tr>
                        <!-- Dejar vacío el ID Compra ya que está combinado en la primera fila --> <!-- Celda vacía para ID Compra -->
                        <td>${detalle.cantidad}</td>
                        <td>${detalle.total}</td>
                        <td>${detalle.precioUnitario}</td>
                        <td><img src="${pageContext.request.contextPath}/${detalle.fotoProducto}" alt="Foto del Producto" width="100"></td>
                        <td>${detalle.nombreUsuario}</td>
                        <!-- No incluir celda para la columna Acción ya que es combinada en la primera fila -->
                    </tr>
                </c:if>
            </c:forEach>
        </c:forEach>
    </tbody>
</table>
 <form action="controladorPDF" method="get" style="display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px; margin-bottom: 20px">
        <input type="hidden" name="tipo" value="compras">
        <button type="submit" class="btn btn-primary">Generar PDF de Compras</button>
    </form>                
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
