/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.Producto;
import Modelo.ProductoDAO;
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
public class controladorProducto extends HttpServlet {

    private ProductoDAO productoDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        productoDAO = new ProductoDAO();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if ("insertarProducto".equals(accion)) {
        insertarProducto(request, response);
    } else if ("eliminarProducto".equals(accion)) {
        eliminarProducto(request, response);
    } else if ("mostrarProductos".equals(accion)) {
        mostrarProductos(request, response);
    } else if ("guardarCambios".equals(accion)) {
        guardarCambiosProducto(request, response);}
    else {
        response.sendRedirect("error.jsp");
    }
    }
    private void guardarCambiosProducto(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    int idProducto = Integer.parseInt(request.getParameter("idProducto"));
    String nombre = request.getParameter("nombre");
    String descripcion = request.getParameter("descripcion");
    double precio = Double.parseDouble(request.getParameter("precio"));
    int stock = Integer.parseInt(request.getParameter("stock"));
    
    // Manejo de la imagen si se ha enviado una nueva
    Part filePart = request.getPart("foto");
    String foto = "";
    if (filePart != null && filePart.getSize() > 0) {
        // Guardar la nueva imagen y obtener la ruta
        ServletContext context = request.getServletContext();
        String appPath = context.getRealPath("");
        String savePath = appPath + File.separator + "productos";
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

        foto = "productos/" + fileName;
    } else {
        // No se ha enviado nueva imagen, conservar la existente
        foto = productoDAO.obtenerFotoPorId(idProducto); // Método que deberías implementar en ProductoDAO para obtener la foto por ID
    }

    Producto producto = new Producto();
    producto.setIdProducto(idProducto);
    producto.setNombre(nombre);
    producto.setDescripcion(descripcion);
    producto.setPrecio(precio);
    producto.setStock(stock);
    producto.setFoto(foto);

    if (productoDAO.actualizar(producto)) { // Método que deberías implementar en ProductoDAO para actualizar el producto
        response.sendRedirect("controladorProducto?accion=mostrarProductos");
    } else {
        response.sendRedirect("error.jsp");
    }
}
private void eliminarProducto(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    int idProducto = Integer.parseInt(request.getParameter("idProducto"));
    if (productoDAO.eliminar(idProducto)) {
        response.sendRedirect("controladorProducto?accion=mostrarProductos");
    } else {
        response.sendRedirect("error.jsp");
    }
}

    private void insertarProducto(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Obtener la ruta absoluta del contexto del servlet
        ServletContext context = request.getServletContext();
        String appPath = context.getRealPath("");
        String savePath = appPath + File.separator + "productos";
        File fileSaveDir = new File(savePath);

        if (!fileSaveDir.exists()) {
            fileSaveDir.mkdirs();
        }

        try {
            Part filePart = request.getPart("foto");
            if (filePart != null) {
                String fileName = System.currentTimeMillis() + "_" + Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String filePath = savePath + File.separator + fileName;

                try (InputStream input = filePart.getInputStream();
                     OutputStream output = new FileOutputStream(filePath)) {
                    byte[] buffer = new byte[1024];
                    int length;
                    while ((length = input.read(buffer)) > 0) {
                        output.write(buffer, 0, length);
                    }
                }

                String nombre = request.getParameter("nombre");
                String descripcion = request.getParameter("descripcion");
                double precio = Double.parseDouble(request.getParameter("precio"));
                int stock = Integer.parseInt(request.getParameter("stock"));
                String rutaImagen = "productos/" + fileName;

                Producto producto = new Producto(nombre, descripcion, precio, stock, rutaImagen);

                if (productoDAO.insertar(producto)) {
                    response.sendRedirect("controladorProducto?accion=mostrarProductos");
                } else {
                    response.sendRedirect("error.jsp");
                }
            } else {
                response.sendRedirect("error.jsp");
            }
        } catch (IOException | ServletException | NumberFormatException | NullPointerException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    private void mostrarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Producto> productos = productoDAO.listarProductos();
        request.setAttribute("productos", productos);
        RequestDispatcher dispatcher = request.getRequestDispatcher("inproductos.jsp");
        dispatcher.forward(request, response);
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