<%-- 
    Document   : Pago
    Created on : 5 jul. 2024, 18:34:11
    Author     : leoch
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Generar Pago</title>
        <link rel="icon" href="https://i.pinimg.com/736x/13/66/02/136602c56a1df549b03e77d5676da73b--cute-cupcakes-cup-cakes.jpg" type="image/x-icon">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <style>
          body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-image: url('https://images4.alphacoders.com/552/552002.jpg');
            background-size: cover;
            background-position: center;
          }

          .form-container {
            max-width: 400px;
            padding: 30px;
            border-radius: 10px;
            background-color: rgba(255, 255, 255, 0.9);
            box-shadow: 0px 2px 10px rgba(0, 0, 0, 0.1);
          }

          .form-title {
            text-align: center;
            margin-bottom: 30px;
            color: #1976d2;
          }

          .form-control:focus {
            border-color: #1976d2;
            box-shadow: none;
          }

          .qr-code-container {
            text-align: center;
            margin-bottom: 20px;
            display: none; /* Ocultar por defecto */
          }

          .btn-primary {
            background-color: #1976d2;
            border-color: #1976d2;
            width: 100%;
            display: none; /* Ocultar por defecto */
          }

          .btn-primary:hover {
            background-color: #1565c0;
            border-color: #1565c0;
          }
        </style>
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
        <div class="form-container">
            <h3 class="form-title">Realizar Pago</h3>
            <form>
              <div class="mb-3">
                <label for="metodo_pago">Método de pago:</label>
                <select class="form-control" id="metodo_pago" name="metodo_pago">
                  <option value="">Seleccionar Tipo de Pago</option>
                  <option value="yape">Yape</option>
                  <option value="plin">Plin</option>
                </select>
              </div>
              <div id="qrCodeContainer" class="qr-code-container"></div>
              <button id="comprarBtn" type="button" class="btn btn-primary" onclick="simularPago()">Comprar</button>
            </form>
        </div>

        <script src="https://cdn.rawgit.com/davidshimjs/qrcodejs/gh-pages/qrcode.min.js"></script>
        <script>
            const qrCodeContainer = document.getElementById("qrCodeContainer");
            const qrCode = new QRCode(qrCodeContainer, {
              width: 200,
              height: 200
            });

            function generateQRCode(metodoPago) {
              let qrCodeContent = "";

              if (metodoPago === "yape") {
                qrCodeContent = "https://yapita.net/wp-content/uploads/2022/07/image-6.png"; // URL del código QR de Yape
              } else if (metodoPago === "plin") {
                qrCodeContent = "https://www.codesyntax.com/es/blog/como-medir-el-exito-de-tus-codigos-qr/@@images/88f0dea0-0385-42c6-8caf-cabbe13dd458.png"; // URL del código QR de Plin
              }

              qrCode.clear();
              qrCode.makeCode(qrCodeContent);
            }

            const metodoPagoSelect = document.getElementById("metodo_pago");
            const comprarBtn = document.getElementById("comprarBtn");

            metodoPagoSelect.addEventListener("change", function() {
              const metodoPago = this.value;

              if (metodoPago) {
                qrCodeContainer.style.display = "block";
                generateQRCode(metodoPago);
                setTimeout(() => {
                  comprarBtn.click();
                }, 10000); // 10 segundos
              } else {
                qrCodeContainer.style.display = "none";
              }
            });

            function simularPago() {
              window.location.href = "controladorCompra?accion=GenerarCompras";
            }
        </script>
    </body>
    </body>
</html>