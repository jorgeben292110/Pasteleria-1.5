/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.Carrito;
import Modelo.Producto;
import Modelo.ProductoDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author leoch
 */
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.ArrayList;
import java.util.List;
import Modelo.Producto;
import Modelo.ProductoDAO;
import Modelo.Carrito; // Asumiendo que tienes una clase Carrito para representar los ítems del carrito
import Modelo.Compra;
import Modelo.CompraDAO;
import Modelo.Detalle;
import Modelo.DetalleCompraDTO;
import Modelo.DetalleDAO;
import Modelo.User;
import Utiliarios.Fecha;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import javax.servlet.annotation.MultipartConfig;

@MultipartConfig
public class controladorCompra extends HttpServlet implements HttpSessionListener {

    private static final long serialVersionUID = 1L;
    private double totalPagar = 0.0;
    private int item = 0;
    private int cantidad = 1;

    @Override
    public void init() throws ServletException {
        ProductoDAO pdao = new ProductoDAO();
        List<Producto> productos = pdao.listarProductos();
        getServletContext().setAttribute("productos", productos);
        getServletContext().setAttribute("contador", 0);
        getServletContext().setAttribute("productosUnicos", new HashSet<Integer>());
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");

        switch (accion) {
            case "listarDetallesCompra":
                listarDetallesCompra(request, response);
                break;
            case "eliminarCompra":
                eliminarCompra(request, response);
                break;    
            case "comprar":
                comprarProducto(request, response);
                break;
            case "AgregarCarrito":
                agregarCarrito(request, response);
                break;
            case "Delete":
                eliminarDelCarrito(request, response);
                break;
            case "Carrito":
                mostrarCarrito(request, response);
                break;
            case "GenerarCompras":
                generarCompra(request, response);
                break;
            case "verCompras":
                verCompras(request, response);
                break;    
            case "listarProductos":
                listarProductos(request, response);
                break;
            default:
                listarProductos(request, response);
                break;
        }
    }
    private void verCompras(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    User usuario = (User) session.getAttribute("usuario");

    if (usuario == null) {
        response.sendRedirect("login.jsp");  // Redirigir si el usuario no está en la sesión
        return;
    }

    CompraDAO compraDAO = new CompraDAO();
    List<DetalleCompraDTO> listaCompras = compraDAO.listarComprasPorUsuario(usuario.getIdUsuario());
    request.setAttribute("listaCompras", listaCompras);
    request.getRequestDispatcher("miscompras.jsp").forward(request, response);
}
    private void comprarProducto(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    int idp = Integer.parseInt(request.getParameter("id"));
    Producto p = obtenerProductoPorId(idp);

    HttpSession session = request.getSession();
    List<Carrito> listaCarrito = (List<Carrito>) session.getAttribute("carrito");
    if (listaCarrito == null) {
        listaCarrito = new ArrayList<>();
    }

    // Obtener o inicializar el stock virtual
    Map<Integer, Integer> stockVirtual = (Map<Integer, Integer>) session.getAttribute("stockVirtual");
    if (stockVirtual == null) {
        stockVirtual = new HashMap<>();
        for (Producto producto : (List<Producto>) session.getAttribute("productos")) {
            stockVirtual.put(producto.getIdProducto(), producto.getStock());
        }
        session.setAttribute("stockVirtual", stockVirtual);
    }

    if (stockVirtual.get(idp) > 0) {
        boolean productoExistente = false;
        for (Carrito c : listaCarrito) {
            if (c.getIdProducto() == idp) {
                c.setCantidad(c.getCantidad() + 1);
                c.setSubTotal(c.getCantidad() * c.getPreciocompra());
                productoExistente = true;
                break;
            }
        }

        if (!productoExistente) {
            item++;
            Carrito car = new Carrito();
            car.setItem(item);
            car.setIdProducto(p.getIdProducto());
            car.setNombres(p.getNombre());
            car.setDescripcion(p.getDescripcion());
            car.setPreciocompra(p.getPrecio());
            car.setCantidad(1);
            car.setSubTotal(p.getPrecio());
            car.setFoto(p.getFoto()); // Añadido
            listaCarrito.add(car);
        }

        // Disminuir el stock virtual
        stockVirtual.put(idp, stockVirtual.get(idp) - 1);
        session.setAttribute("stockVirtual", stockVirtual);

        session.setAttribute("carrito", listaCarrito);
        actualizarContadorUnico(session, p.getIdProducto(), true);

        response.setContentType("application/json");
        response.getWriter().write("{\"status\":\"success\", \"message\":\"Producto agregado al carrito\"}");
    } else {
        // Mostrar mensaje de producto sin stock
        response.setContentType("application/json");
        response.getWriter().write("{\"status\":\"error\", \"message\":\"Producto sin stock\"}");
    }
}

    private void agregarCarrito(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        int pos = 0;
        cantidad = 1;
        int idp = Integer.parseInt(request.getParameter("id"));
        Producto p = obtenerProductoPorId(idp);

        HttpSession session = request.getSession();
        List<Carrito> listaCarrito = (List<Carrito>) session.getAttribute("carrito");
        if (listaCarrito == null) {
            listaCarrito = new ArrayList<>();
        }

        // Obtener o inicializar el stock virtual
        Map<Integer, Integer> stockVirtual = (Map<Integer, Integer>) session.getAttribute("stockVirtual");
        if (stockVirtual == null) {
            stockVirtual = new HashMap<>();
            for (Producto producto : (List<Producto>) session.getAttribute("productos")) {
                stockVirtual.put(producto.getIdProducto(), producto.getStock());
            }
            session.setAttribute("stockVirtual", stockVirtual);
        }

        if (stockVirtual.get(idp) > 0) {
            if (listaCarrito.size() > 0) {
                for (int i = 0; i < listaCarrito.size(); i++) {
                    if (idp == listaCarrito.get(i).getIdProducto()) {
                        pos = i;
                    }
                }
                if (idp == listaCarrito.get(pos).getIdProducto()) {
                    cantidad = listaCarrito.get(pos).getCantidad() + cantidad;
                    double subtotal = listaCarrito.get(pos).getPreciocompra() * cantidad;
                    listaCarrito.get(pos).setCantidad(cantidad);
                    listaCarrito.get(pos).setSubTotal(subtotal);
                } else {
                    item = item + 1;
                    Carrito car = new Carrito();
                    car.setItem(item);
                    car.setIdProducto(p.getIdProducto());
                    car.setNombres(p.getNombre());
                    car.setDescripcion(p.getDescripcion());
                    car.setPreciocompra(p.getPrecio());
                    car.setCantidad(cantidad);
                    car.setSubTotal(cantidad * p.getPrecio());
                    car.setFoto(p.getFoto());
                    listaCarrito.add(car);
                }
            } else {
                item = item + 1;
                Carrito car = new Carrito();
                car.setItem(item);
                car.setIdProducto(p.getIdProducto());
                car.setNombres(p.getNombre());
                car.setDescripcion(p.getDescripcion());
                car.setPreciocompra(p.getPrecio());
                car.setCantidad(cantidad);
                car.setSubTotal(cantidad * p.getPrecio());
                car.setFoto(p.getFoto());
                listaCarrito.add(car);
            }

            session.setAttribute("carrito", listaCarrito);
            actualizarContadorUnico(session, p.getIdProducto(), true);

            // Disminuir el stock virtual
            stockVirtual.put(idp, stockVirtual.get(idp) - 1);
            session.setAttribute("stockVirtual", stockVirtual);

            int contadorCarrito = obtenerContadorUnico(session);
            response.getWriter().write(String.valueOf(contadorCarrito));
        } else {
            response.getWriter().write("Producto sin stock");
        }
    }

    private void eliminarDelCarrito(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        int idProducto = Integer.parseInt(request.getParameter("id"));
        HttpSession session = request.getSession();
        List<Carrito> listaCarrito = (List<Carrito>) session.getAttribute("carrito");
        if (listaCarrito == null) {
            listaCarrito = new ArrayList<>();
        }

        // Obtener o inicializar el stock virtual
        Map<Integer, Integer> stockVirtual = (Map<Integer, Integer>) session.getAttribute("stockVirtual");
        if (stockVirtual == null) {
            stockVirtual = new HashMap<>();
            for (Producto producto : (List<Producto>) session.getAttribute("productos")) {
                stockVirtual.put(producto.getIdProducto(), producto.getStock());
            }
            session.setAttribute("stockVirtual", stockVirtual);
        }

        for (int i = 0; i < listaCarrito.size(); i++) {
            if (listaCarrito.get(i).getIdProducto() == idProducto) {
                int cantidadEliminada = listaCarrito.get(i).getCantidad();
                actualizarContadorUnico(session, idProducto, false);
                listaCarrito.remove(i);

                // Incrementar el stock virtual
                stockVirtual.put(idProducto, stockVirtual.get(idProducto) + cantidadEliminada);
                session.setAttribute("stockVirtual", stockVirtual);

                break;
            }
        }
        session.setAttribute("carrito", listaCarrito);
        mostrarCarrito(request, response);
    }

    private void mostrarCarrito(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    HttpSession session = request.getSession();
    List<Carrito> listaCarrito = (List<Carrito>) session.getAttribute("carrito");
    if (listaCarrito == null) {
        listaCarrito = new ArrayList<>();
    }

    totalPagar = 0.0;
    for (Carrito c : listaCarrito) {
        totalPagar += c.getSubTotal();
    }
    session.setAttribute("totalPagar", totalPagar);  // Establece totalPagar en la sesión
    request.setAttribute("totalPagar", totalPagar);
    request.setAttribute("carrito", listaCarrito);
    request.setAttribute("contador", obtenerContadorUnico(session));
    request.getRequestDispatcher("carrito.jsp").forward(request, response);
}

    public void generarCompra(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    List<Carrito> listaCarrito = (List<Carrito>) session.getAttribute("carrito");
    User usuario = (User) session.getAttribute("usuario");
    Double totalPagar = (Double) session.getAttribute("totalPagar");

    if (listaCarrito == null || listaCarrito.isEmpty()) {
        response.sendRedirect("carrito.jsp");
        return;
    }

    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (totalPagar == null) {
        totalPagar = 0.0;
    }

    Compra compra = new Compra();
    compra.setIdUsuario(usuario.getIdUsuario());
    compra.setFecha(new java.sql.Timestamp(System.currentTimeMillis()));
    compra.setTotal(totalPagar);

    CompraDAO compraDAO = new CompraDAO();
    int idCompra = compraDAO.guardarCompra(compra);

    if (idCompra > 0) {
        DetalleDAO detalleCompraDAO = new DetalleDAO();
        ProductoDAO productoDAO = new ProductoDAO();

        for (Carrito c : listaCarrito) {
            Detalle detalle = new Detalle();
            detalle.setIdCompra(idCompra);
            detalle.setIdProducto(c.getIdProducto());
            detalle.setCantidad(c.getCantidad());
            detalle.setPrecio(c.getPreciocompra());
            detalleCompraDAO.guardarDetalleCompra(detalle);

            // Actualizar el stock del producto
            int nuevaCantidadStock = productoDAO.obtenerStock(c.getIdProducto()) - c.getCantidad();
            productoDAO.actualizarStockProducto(c.getIdProducto(), nuevaCantidadStock);
        }

        // Reiniciar el número de productos en el carrito
        session.setAttribute("contador", 0);

        // Limpiar el carrito y el total a pagar
        session.removeAttribute("carrito");
        session.removeAttribute("totalPagar");

        response.sendRedirect("controladorCompra?accion=Carrito&mensaje=compraexitosa");
    } else {
        response.sendRedirect("errorCompra.jsp");
    }
}
    protected void listarProductos(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        ProductoDAO pdao = new ProductoDAO();
        List<Producto> productos = pdao.listarProductos();
        request.setAttribute("productos", productos);
        request.getSession().setAttribute("productos", productos);

        // Inicializar o actualizar el stock virtual
        Map<Integer, Integer> stockVirtual = (Map<Integer, Integer>) request.getSession().getAttribute("stockVirtual");
        if (stockVirtual == null) {
            stockVirtual = new HashMap<>();
            for (Producto producto : productos) {
                stockVirtual.put(producto.getIdProducto(), producto.getStock());
            }
            request.getSession().setAttribute("stockVirtual", stockVirtual);
        }

        request.getRequestDispatcher("compras.jsp").forward(request, response);
    }

    private Producto obtenerProductoPorId(int id) {
        ServletContext context = getServletContext();
        List<Producto> productos = (List<Producto>) context.getAttribute("productos");

        if (productos == null) {
            ProductoDAO pdao = new ProductoDAO();
            productos = pdao.listarProductos();
            context.setAttribute("productos", productos);
        }

        // Asegurarse de que la lista de productos esté actualizada
        ProductoDAO pdao = new ProductoDAO();
        productos = pdao.listarProductos();
        context.setAttribute("productos", productos);

        for (Producto producto : productos) {
            if (producto.getIdProducto() == id) {
                return producto;
            }
        }
        return null;
    }

    private void actualizarContadorUnico(HttpSession session, int idProducto, boolean agregar) {
        Set<Integer> productosUnicos = (Set<Integer>) session.getAttribute("productosUnicos");

        if (productosUnicos == null) {
            productosUnicos = new HashSet<>();
            session.setAttribute("productosUnicos", productosUnicos);
        }

        if (agregar) {
            productosUnicos.add(idProducto);
        } else {
            productosUnicos.remove(idProducto);
        }

        session.setAttribute("contador", productosUnicos.size());
    }

    private int obtenerContadorUnico(HttpSession session) {
        Set<Integer> productosUnicos = (Set<Integer>) session.getAttribute("productosUnicos");

        if (productosUnicos == null) {
            return 0;
        }

        return productosUnicos.size();
    }
    public void listarDetallesCompra(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    DetalleDAO detalleDAO = new DetalleDAO();
    List<DetalleCompraDTO> listaDetalles = detalleDAO.listarDetallesCompra();

    // Agrupar detalles por idCompra
    Map<Integer, List<DetalleCompraDTO>> groupedDetails = new HashMap<>();
    for (DetalleCompraDTO detalle : listaDetalles) {
        groupedDetails
            .computeIfAbsent(detalle.getIdCompra(), k -> new ArrayList<>())
            .add(detalle);
    }

    // Pasar el Map al JSP
    request.setAttribute("groupedDetails", groupedDetails);
    
    // Redirigir a la página JSP
    RequestDispatcher dispatcher = request.getRequestDispatcher("detallecompras.jsp");
    dispatcher.forward(request, response);
}
    private void eliminarCompra(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int idCompra = Integer.parseInt(request.getParameter("idCompra"));
    CompraDAO compraDAO = new CompraDAO();
    DetalleDAO detalleDAO = new DetalleDAO();

    detalleDAO.eliminarDetallesPorCompra(idCompra);
    compraDAO.eliminarCompra(idCompra);

    response.sendRedirect("controladorCompra?accion=listarDetallesCompra");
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

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        HttpSession session = se.getSession();
        session.removeAttribute("carrito");
        session.removeAttribute("productosUnicos");
        session.removeAttribute("contador");
        session.removeAttribute("stockVirtual");
    }
}
