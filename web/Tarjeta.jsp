<%-- 
    Document   : Tarjeta
    Created on : 19 jul. 2024, 07:12:26
    Author     : leoch
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Formulario de Tarjeta</title>
    <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">

    <style>
        body {
            background-image: url('https://images4.alphacoders.com/552/552002.jpg');
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .hero{
            background-color: black;
            width: 100%;
            padding: 20px;
        }
        .card-form {
            background-color: #1565c0;
            width: 450px;
            height: 280px;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }
        .form-field {
            margin-bottom: 15px;
            width: 100%;
        }
        .form-field input {
            width: 90%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
        }
        .btn {
            padding: 10px;
            display: block;
            width: 70px;
            background-color: red;
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        
        .btn:hover {
            background-color: darkred;
        }
    </style>
    <script>
        function formatCardNumber(input) {
            const value = input.value.replace(/\D/g, '').substring(0, 16);
            const formattedValue = value.replace(/(\d{4})(?=\d)/g, '$1-');
            input.value = formattedValue;
        }

        function validateCVV(input) {
            input.value = input.value.replace(/\D/g, '').substring(0, 3);
        }

        function validateForm(event) {
            const cardNumber = document.getElementById('card-number').value;
            const cvv = document.getElementById('cvv').value;

            if (cardNumber.length !== 19 || cvv.length !== 3) {
                alert('Por favor, llena todos los campos para poder comprar.');
                event.preventDefault();
            }
        }
    </script>
</head>
<body>
    <header class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top" style="display: none">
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
    <div class="card-form">
        <b style="font-size: 30px; color: white; text-align: center; margin-bottom: 10px; margin-top: 10px;">Visa | Mastercard</b> 
        <div class="hero" style="margin-bottom: 10px">            
        </div>
        <div class="form-field">
            <label for="card-number">Número de Tarjeta</label>
            <input type="text" id="card-number" oninput="formatCardNumber(this)" minlength="19" maxlength="19" placeholder="XXXX-XXXX-XXXX-XXXX">
        </div>
        <div class="form-field">
            <label for="cvv">CVV</label>
            <input type="text" id="cvv" oninput="validateCVV(this)" maxlength="3" placeholder="XXX">
        </div>
        <a href="controladorCompra?accion=GenerarCompras" class="btn" onclick="validateForm(event)">Comprar</a>
        <br>
    </div>
</body>
</html>
