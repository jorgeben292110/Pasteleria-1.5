<%-- 
    Document   : inproductos
    Created on : 14 jul. 2024, 00:09:11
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
            padding-top: 80px;
            background-color: lightcyan;
            font-family: Arial, sans-serif;
        }
        .hero {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: inherit;
        }
        .container-form {
            min-width: 50%;
            margin: auto;
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            font-weight: bold;
        }
        .preview-image {
            max-width: 200px;
            max-height: 200px;
            margin-top: 10px;
            display: block;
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
        .table-container {
            margin-top: 40px;
        }
        .table {
            width: 100%;
            max-width: 100%;
            margin-bottom: 1rem;
            background-color: transparent;
            text-align: center;
        }
        .table th, .table td {
            vertical-align: middle;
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
                            <li><a class="dropdown-item" href="controladorUser?accion=logout&fromPage=inproductos">Cerrar Sesión</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </header>
    <div class="hero">
        <div class="container-form">
            <h2 class="mt-5 mb-4 text-center font-weight-bold text-pink">Ingresar Producto</h2>
            <form action="controladorProducto?accion=insertarProducto" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="nombreProducto">Nombre del Producto</label>
                    <input type="text" class="form-control" id="nombreProducto" name="nombre" required>
                </div>
                <div class="form-group">
                    <label for="descripcionProducto">Descripción</label>
                    <input type="text" class="form-control" id="descripcionProducto" name="descripcion">
                </div>
                <div class="form-group">
                    <label for="precioProducto">Precio</label>
                    <input type="number" step="0.01" class="form-control" id="precioProducto" name="precio" required>
                </div>
                <div class="form-group">
                    <label for="stockProducto">Stock</label>
                    <input type="number" class="form-control" id="stockProducto" name="stock" required>
                </div>
                <div class="form-group">
                    <label for="fotoProducto">Foto del Producto</label>
                    <input type="file" class="form-control-file" id="fotoProducto" name="foto" accept="image/*" onchange="previewImage(this);">
                    <img id="preview" class="preview-image" src="#" alt="Vista previa de la imagen" style="display: none;">
                </div>
                <button type="submit" class="btn btn-primary">Guardar Producto</button>
            </form>
            <div class="table-container">
                <h2 class="mt-5 mb-4 text-center font-weight-bold text-pink">Listado de Productos</h2>
                <div class="table-responsive">
                    <table class="table table-bordered table-hover">
                        <thead class="thead-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Precio</th>
                                <th>Stock</th>
                                <th>Imagen</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
    <c:forEach var="producto" items="${productos}">
        <tr>
            <td>${producto.idProducto}</td>
            <td>${producto.nombre}</td>
            <td>${producto.descripcion}</td>
            <td>${producto.precio}</td>
            <td>${producto.stock}</td>
            <td><img src="${pageContext.request.contextPath}/${producto.foto}" width="100" height="100" /></td>
            <td>
                <button type="button" class="btn btn-primary" onclick="editarProducto('${producto.idProducto}', '${producto.nombre}', '${producto.descripcion}', '${producto.precio}', '${producto.stock}', '${producto.foto}')">
        Editar
    </button>
                <form action="controladorProducto" method="post" style="display:inline;">
                    <input type="hidden" name="accion" value="eliminarProducto">
                    <input type="hidden" name="idProducto" value="${producto.idProducto}">
                    <button type="submit" class="btn btn-danger" onclick="return confirm('¿Está seguro de que desea eliminar este producto?');">Eliminar</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
                        
    <div class="modal fade" id="editarProductoModal" tabindex="-1" aria-labelledby="editarProductoModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editarProductoModalLabel">Editar Producto</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form id="editarProductoForm" action="controladorProducto?accion=guardarCambios" method="post" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" id="editIdProducto" name="idProducto">
                    <div class="form-group">
                        <label for="editNombre">Nombre del Producto</label>
                        <input type="text" class="form-control" id="editNombre" name="nombre" required>
                    </div>
                    <div class="form-group">
                        <label for="editDescripcion">Descripción</label>
                        <input type="text" class="form-control" id="editDescripcion" name="descripcion">
                    </div>
                    <div class="form-group">
                        <label for="editPrecio">Precio</label>
                        <input type="number" step="0.01" class="form-control" id="editPrecio" name="precio" required>
                    </div>
                    <div class="form-group">
                        <label for="editStock">Stock</label>
                        <input type="number" class="form-control" id="editStock" name="stock" required>
                    </div>
                    <div class="form-group">
                        <label for="editFoto">Foto del Producto</label>
                        <input type="file" class="form-control-file" id="editFoto" name="foto" accept="image/*" onchange="previewEditImage(this);">
                        <img id="editPreview" class="preview-image" src="#" alt="Vista previa de la imagen" style="display: none;">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                    <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>

</div>
    <form action="controladorPDF" method="get" style="display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px;">
    <input type="hidden" name="tipo" value="productos">
    <button type="submit" class="btn btn-primary"><b>Generar lista para reponer</b></button>
</form>
<br>
                        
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
    <script>
        function previewImage(input) {
            var preview = document.getElementById('preview');
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    preview.style.display = 'block';
                    preview.src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
        
        function editarProducto(id, nombre, descripcion, precio, stock, foto) {
        // Llenar los campos del modal con los datos del producto
        document.getElementById('editIdProducto').value = id;
        document.getElementById('editNombre').value = nombre;
        document.getElementById('editDescripcion').value = descripcion;
        document.getElementById('editPrecio').value = precio;
        document.getElementById('editStock').value = stock;

        // Mostrar la imagen actual del producto
        var previewImg = document.getElementById('editPreview');
        previewImg.src = '${pageContext.request.contextPath}/' + foto;
        previewImg.style.display = 'block';

        // Abrir el modal de editar producto
        var editarModal = new bootstrap.Modal(document.getElementById('editarProductoModal'), {
            keyboard: false
        });
        editarModal.show();
    }
    </script>
</body>
</html>