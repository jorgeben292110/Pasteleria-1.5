/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.Sugerencia;
import Modelo.SugerenciaDAO;
import Modelo.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author leoch
 */
public class controladorSugerencia extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private SugerenciaDAO sugerenciaDAO;

    public void init() {
        sugerenciaDAO = new SugerenciaDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        if (accion != null) {
            switch (accion) {
                case "agregar":
                    agregarSugerencia(request, response);
                    break;
                case "eliminar":
                    eliminarSugerencia(request, response);
                    break;
                default:
                    mostrarListaSugerencias(request, response);
            }
        } else {
            mostrarListaSugerencias(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    private void agregarSugerencia(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener datos del formulario
        String descripcion = request.getParameter("descripcion");
        int idUsuario = obtenerIdUsuarioSesion(request);

        // Validar sesión de usuario
        if (idUsuario == -1) {
            // Redirigir a página de inicio de sesión si no hay usuario en sesión
            response.sendRedirect("login.jsp");
            return;
        }

        // Crear objeto Sugerencia
        Sugerencia sugerencia = new Sugerencia();
        sugerencia.setDescripcion(descripcion);
        sugerencia.setFechaCreacion(new Date());
        sugerencia.setIdUsuario(idUsuario);

        // Insertar sugerencia en la base de datos
        boolean insertado = sugerenciaDAO.insertar(sugerencia);

        if (insertado) {
            // Redirigir a la página de sugerencias con mensaje de éxito
            response.sendRedirect("insugerencias.jsp?mensaje=Sugerencia enviada correctamente");
        } else {
            // Redirigir a la página de sugerencias con mensaje de error
            response.sendRedirect("insugerencias.jsp?mensaje=Error al enviar la sugerencia");
        }
    }

    private void mostrarListaSugerencias(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener todas las sugerencias
        List<Sugerencia> sugerencias = sugerenciaDAO.obtenerTodas();

        // Guardar sugerencias en el request
        request.setAttribute("sugerencias", sugerencias);

        // Redirigir a la página de sugerencias
        request.getRequestDispatcher("sugerencias.jsp").forward(request, response);
    }

    private int obtenerIdUsuarioSesion(HttpServletRequest request) {
    // Obtenemos el atributo de sesión "usuario" y extraemos el idUsuario
    User usuario = (User) request.getSession().getAttribute("usuario");

    if (usuario != null) {
        return usuario.getIdUsuario();
    } else {
        // Si no hay usuario en sesión, devolvemos -1 o cualquier valor que indique que no hay sesión activa
        return -1;
    }
}
    private void eliminarSugerencia(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idSugerencia = Integer.parseInt(request.getParameter("idSugerencia"));
        sugerenciaDAO.eliminar(idSugerencia);
        response.sendRedirect("controladorSugerencia"); // Redirige a la lista actualizada de sugerencias
    }
}