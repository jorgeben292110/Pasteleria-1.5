/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.Reclamacion;
import Modelo.ReclamacionDAO;
import Modelo.User;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.nio.file.Paths;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 *
 * @author leoch
 */
@MultipartConfig
public class controladorReclamacion extends HttpServlet {

    private ReclamacionDAO reclamacionDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        reclamacionDAO = new ReclamacionDAO();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if ("insertarReclamacion".equals(accion)) {
            insertarReclamacion(request, response);
        
        } else if ("eliminar".equals(accion)) {
            eliminarReclamacion(request, response);
        } else if ("mostrarReclamaciones".equals(accion)) {
            mostrarReclamaciones(request, response);
        } else {
            response.sendRedirect("error.jsp");
        }
    }
    private void eliminarReclamacion(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int idReclamacion = Integer.parseInt(request.getParameter("idReclamacion"));
        if (reclamacionDAO.eliminar(idReclamacion)) {
            response.sendRedirect("controladorReclamacion?accion=mostrarReclamaciones");
        } else {
            response.sendRedirect("error.jsp");
        }
    }
    private void insertarReclamacion(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    String descripcion = request.getParameter("descripcion");
    String fechaReclamacionStr = request.getParameter("fechaReclamacion");
    int idUsuario = obtenerIdUsuarioDesdeSesion(request);

    java.util.Date fechaReclamacion = null;
    try {
        fechaReclamacion = new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm").parse(fechaReclamacionStr);
    } catch (java.text.ParseException e) {
        e.printStackTrace();
    }


    Part filePart = request.getPart("foto");
    String foto = "";
    if (filePart != null && filePart.getSize() > 0) {
        ServletContext context = request.getServletContext();
        String appPath = context.getRealPath("");
        String savePath = appPath + File.separator + "reclamaciones";
        File fileSaveDir = new File(savePath);

        if (!fileSaveDir.exists()) {
            fileSaveDir.mkdirs();
        }

        String fileName = System.currentTimeMillis() + "_" + Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String filePath = savePath + File.separator + fileName;

        try (InputStream input = filePart.getInputStream();
             OutputStream output = new FileOutputStream(filePath)) {
            byte[] buffer = new byte[1024];
            int length;
            while ((length = input.read(buffer)) > 0) {
                output.write(buffer, 0, length);
            }
        } catch (IOException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
            return;
        }

        foto = "reclamaciones/" + fileName;
    } else {
        // Manejo si no se envía una imagen
        foto = "default.jpg"; // Cambiar por la ruta de la imagen por defecto
    }

    // Verifica si la fechaReclamacion es null, si no, conviértela a Timestamp
    Reclamacion reclamacion = new Reclamacion();
    reclamacion.setDescripcion(descripcion);
    reclamacion.setFechaReclamacion(fechaReclamacion); // Asigna directamente java.util.Date
    reclamacion.setFoto(foto);
    reclamacion.setIdUsuario(idUsuario);

    if (reclamacionDAO.insertar(reclamacion)) {
        response.sendRedirect("inlibro.jsp?mensaje=enviadocorrectamente");
    } else {
        response.sendRedirect("error.jsp");
    }
}

    private void mostrarReclamaciones(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Reclamacion> reclamaciones = reclamacionDAO.listarReclamacionesConUsuario();
        request.setAttribute("reclamaciones", reclamaciones);
        RequestDispatcher dispatcher = request.getRequestDispatcher("libro.jsp");
        dispatcher.forward(request, response);
    }

    private int obtenerIdUsuarioDesdeSesion(HttpServletRequest request) {
        User usuario = (User) request.getSession().getAttribute("usuario");
        if (usuario != null) {
            return usuario.getIdUsuario();
        } else {
            return 0; // Manejo de caso donde no se encuentra el usuario en la sesión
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