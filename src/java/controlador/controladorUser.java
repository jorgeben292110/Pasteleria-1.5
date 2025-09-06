/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.User;
import Modelo.UserDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author leoch
 */
public class controladorUser extends HttpServlet {

    UserDAO userDao = new UserDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if ("adminLogin".equals(accion)) {
            String email = request.getParameter("admin-correo");
            String password = request.getParameter("admin-password");
            User user = userDao.login(email, password);

            if (user != null && user.getId_Tipo() == 1) {
                // Usuario administrador
                HttpSession session = request.getSession();
                session.setAttribute("usuario", user);
                response.sendRedirect("controladorProducto?accion=mostrarProductos"); // Página de inicio para administrador
            } else {
                // Login fallido para administrador
                response.sendRedirect("error.jsp"); // Página de login para administrador
            }
        } else if ("clientLogin".equals(accion)) {
            String email = request.getParameter("client-correo");
            String password = request.getParameter("client-password");
            User user = userDao.login(email, password);

            if (user != null && user.getId_Tipo() == 2) {
                // Usuario cliente
                HttpSession session = request.getSession();
                session.setAttribute("usuario", user);
                response.sendRedirect("index.jsp"); // Página de inicio para cliente
            } else {
                // Login fallido para cliente
                response.sendRedirect("error.jsp"); // Página de login para cliente
            }
        } else if ("registrar".equals(accion)) {
            String dni = request.getParameter("dni");
            String nombres = request.getParameter("nombres");
            String direccion = request.getParameter("direccion");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            int id_tipo = Integer.parseInt(request.getParameter("id_tipo")); // Supongamos que esto viene del formulario

            User user = new User();
            user.setDni(dni);
            user.setNombres(nombres);
            user.setDireccion(direccion);
            user.setEmail(email);
            user.setPassword(password);
            user.setId_Tipo(id_tipo);

            boolean registrado = userDao.RegistrarUsuario(user);

            if (registrado) {
                response.sendRedirect("login.jsp?registro=exitoso");
            } else {
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
        } else if ("logout".equals(accion)) {
            HttpSession session = request.getSession();
            session.invalidate();
            String fromPage = request.getParameter("fromPage");
            if ("carrito".equals(fromPage)) {
                response.sendRedirect("controladorCompra?accion=listarProductos");
            } else {
                if("inproductos".equals(fromPage)){
                    response.sendRedirect("index.jsp?loggedOut=true");
                }else{
                    if("inpreguntas".equals(fromPage)){
                        response.sendRedirect("index.jsp?loggedOut=true");
                    }else{
                        if("sugerencias".equals(fromPage)){
                            response.sendRedirect("index.jsp?loggedOut=true");
                        }else{
                            if("libro".equals(fromPage)){
                                response.sendRedirect("index.jsp?loggedOut=true");
                            }else{
                                if("detalles".equals(fromPage)){
                                    response.sendRedirect("index.jsp?loggedOut=true");
                                }else{
                                response.sendRedirect(fromPage +"?loggedOut=true");
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}