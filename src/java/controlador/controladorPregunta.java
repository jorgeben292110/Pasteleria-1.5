/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.Pregunta;
import Modelo.PreguntaDAO;
import Modelo.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author leoch
 */
public class controladorPregunta extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private PreguntaDAO preguntaDAO;

    public void init() {
        preguntaDAO = new PreguntaDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        if (accion != null) {
            switch (accion) {
                case "agregar":
                    agregarPregunta(request, response);
                    break;
                case "eliminar":
                    eliminarPregunta(request, response);
                    break;
                case "listarPreguntas":
                    listarPreguntas(request, response);
                    break;
                default:
                    mostrarListaPreguntas(request, response);
            }
        } else {
            mostrarListaPreguntas(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    private void agregarPregunta(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener datos del formulario
        String preguntaText = request.getParameter("pregunta");
        String respuestaText = request.getParameter("respuesta");
        int idUsuario = obtenerIdUsuarioSesion(request);

        // Validar sesión de usuario
        if (idUsuario == -1) {
            // Redirigir a página de inicio de sesión si no hay usuario en sesión
            response.sendRedirect("login.jsp");
            return;
        }

        // Crear objeto Pregunta
        Pregunta pregunta = new Pregunta();
        pregunta.setPregunta(preguntaText);
        pregunta.setRespuesta(respuestaText);
        pregunta.setIdUsuario(idUsuario);

        // Insertar pregunta en la base de datos
        boolean insertado = preguntaDAO.insertar(pregunta);

        if (insertado) {
            // Redirigir a la página de preguntas con mensaje de éxito
            response.sendRedirect("controladorPregunta?accion=mostrar&mensaje=Pregunta%20agregada%20correctamente");
        } else {
            // Redirigir a la página de preguntas con mensaje de error
            response.sendRedirect("controladorPregunta?accion=mostrar&mensaje=Error%20al%20agregar%20la%20pregunta");
        }
    }

    private void eliminarPregunta(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener el ID de la pregunta a eliminar desde el formulario
        int idPregunta = Integer.parseInt(request.getParameter("idPregunta"));

        // Eliminar pregunta en la base de datos
        boolean eliminado = preguntaDAO.eliminar(idPregunta);

        if (eliminado) {
            // Redirigir a la página de preguntas con mensaje de éxito
            response.sendRedirect("controladorPregunta?accion=mostrar&mensaje=Pregunta%20eliminada%20correctamente");
        } else {
            // Redirigir a la página de preguntas con mensaje de error
            response.sendRedirect("controladorPregunta?accion=mostrar&mensaje=Error%20al%20eliminar%20la%20pregunta");
        }
    }

    private void mostrarListaPreguntas(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        // Obtener todas las preguntas
        List<Pregunta> preguntas = preguntaDAO.obtenerTodas();

        // Guardar preguntas en el request
        request.setAttribute("preguntas", preguntas);

        // Redirigir a la página de preguntas
        request.getRequestDispatcher("inpreguntas.jsp").forward(request, response);
    }

    private void listarPreguntas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener todas las preguntas y respuestas para preguntas.jsp
        List<Pregunta> preguntas = preguntaDAO.obtenerTodas();

        // Guardar preguntas en el request
        request.setAttribute("preguntas", preguntas);

        // Redirigir a la página preguntas.jsp
        request.getRequestDispatcher("preguntas.jsp").forward(request, response);
    }

    private int obtenerIdUsuarioSesion(HttpServletRequest request) {
        // Obtener el usuario de la sesión
        // Suponiendo que tienes una clase User o similar para manejar sesiones de usuario
        User usuario = (User) request.getSession().getAttribute("usuario");

        if (usuario != null) {
            return usuario.getIdUsuario(); // Devuelve el ID del usuario en sesión
        } else {
            return -1; // Si no hay usuario en sesión, devuelve -1
        }
    }
}