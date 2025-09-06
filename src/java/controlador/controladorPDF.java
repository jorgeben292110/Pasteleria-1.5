/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import Modelo.DetalleCompraDTO;
import Modelo.DetalleDAO;
import Modelo.Producto;
import Modelo.ProductoDAO;
import Modelo.Reclamacion;
import Modelo.ReclamacionDAO;
import Modelo.Sugerencia;
import Modelo.SugerenciaDAO;
import com.itextpdf.text.BadElementException;
import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Font;
import com.itextpdf.text.Font.FontFamily;
import com.itextpdf.text.Image;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.MalformedURLException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author leoch
 */
@MultipartConfig
public class controladorPDF extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String tipo = request.getParameter("tipo");

        if ("productos".equals(tipo)) {
            generarPDFProductos(response);
        } else if ("reclamaciones".equals(tipo)) {
            generarPDFReclamaciones(response);
        } else if ("compras".equals(tipo)) {
        generarPDFCompras(response);
        } else if ("sugerencias".equals(tipo)) {
            generarPDFSugerencias(response);
        } else {
            response.getWriter().println("Tipo de PDF no soportado.");
        }
    }

    private void generarPDFProductos(HttpServletResponse response) throws IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=productos.pdf");

        List<Producto> productos = obtenerProductosConStockCero();

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Título
            Paragraph title = new Paragraph("Productos que reponer:", new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD));
            title.setSpacingAfter(20);
            document.add(title);

            PdfPTable table = new PdfPTable(5); // Número de columnas
            table.setWidthPercentage(100);
            table.setSpacingBefore(10);
            table.setSpacingAfter(10);
            addTableHeaderProductos(table);
            addRowsProductos(table, productos);

            document.add(table);
            document.close();
        } catch (DocumentException e) {
            e.printStackTrace();
        }
    }

    private List<Producto> obtenerProductosConStockCero() {
        ProductoDAO productoDAO = new ProductoDAO();
        return productoDAO.obtenerProductosConStockCero();
    }

    private void addTableHeaderProductos(PdfPTable table) {
        Stream.of("ID", "Nombre", "Descripción", "Precio", "Foto").forEach(columnTitle -> {
            PdfPCell header = new PdfPCell();
            header.setBackgroundColor(BaseColor.BLUE);
            header.setBorderWidth(2);
            header.setPhrase(new Phrase(columnTitle, new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, BaseColor.WHITE)));
            table.addCell(header);
        });
    }

    private void addRowsProductos(PdfPTable table, List<Producto> productos) throws BadElementException, IOException {
    for (Producto producto : productos) {
        table.addCell(createCell(String.valueOf(producto.getIdProducto())));
        table.addCell(createCell(producto.getNombre()));
        table.addCell(createCell(producto.getDescripcion()));
        table.addCell(createCell(String.valueOf(producto.getPrecio())));

        PdfPCell cell = new PdfPCell();
        cell.setBorderColor(BaseColor.BLUE);
        cell.setBorderWidth(2); // Asegurar que el borde sea igual al de las otras celdas
        cell.setPadding(5);

        if (producto.getFoto() != null && !producto.getFoto().isEmpty()) {
            // Ruta absoluta de la imagen
            String fullImagePath = getServletContext().getRealPath("/") + producto.getFoto();
            File imageFile = new File(fullImagePath);
            if (imageFile.exists()) {
                cell.setImage(Image.getInstance(fullImagePath));
            }
        }
        table.addCell(cell);
    }
}

private PdfPCell createCell(String text) {
    PdfPCell cell = new PdfPCell(new Phrase(text));
    cell.setPadding(5);
    cell.setBorderWidth(2); // Borde grueso
    cell.setBorderColor(BaseColor.BLUE);
    return cell;
}

    private void generarPDFSugerencias(HttpServletResponse response) throws IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=sugerencias.pdf");

        List<Sugerencia> sugerencias = obtenerSugerencias();

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Título
            Paragraph title = new Paragraph("Sugerencias Registradas:", new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD));
            title.setSpacingAfter(20);
            document.add(title);

            PdfPTable table = new PdfPTable(4); // Número de columnas
            table.setWidthPercentage(100);
            table.setSpacingBefore(10);
            table.setSpacingAfter(10);
            addTableHeaderSugerencias(table);
            addRowsSugerencias(table, sugerencias);

            document.add(table);
            document.close();
        } catch (DocumentException e) {
            e.printStackTrace();
        }
    }

    private List<Sugerencia> obtenerSugerencias() {
        SugerenciaDAO sugerenciaDAO = new SugerenciaDAO();
        return sugerenciaDAO.obtenerTodas();
    }

    private void addTableHeaderSugerencias(PdfPTable table) {
        Stream.of("ID", "Descripción", "Fecha de Creación", "Usuario").forEach(columnTitle -> {
            PdfPCell header = new PdfPCell();
            header.setBackgroundColor(BaseColor.BLUE);
            header.setBorderWidth(2);
            header.setPhrase(new Phrase(columnTitle, new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, BaseColor.WHITE)));
            table.addCell(header);
        });
    }

    private void addRowsSugerencias(PdfPTable table, List<Sugerencia> sugerencias) {
        for (Sugerencia sugerencia : sugerencias) {
            table.addCell(createCell(String.valueOf(sugerencia.getIdSugerencia())));
            table.addCell(createCell(sugerencia.getDescripcion()));
            table.addCell(createCell(String.valueOf(sugerencia.getFechaCreacion())));
            table.addCell(createCell(sugerencia.getNombreUsuario()));
        }
    }
    
    private void generarPDFReclamaciones(HttpServletResponse response) throws IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=reclamaciones.pdf");

        List<Reclamacion> reclamaciones = obtenerReclamaciones();

        try {
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Título
            Paragraph title = new Paragraph("Reclamaciones Registradas:", new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD));
            title.setSpacingAfter(20);
            document.add(title);

            PdfPTable table = new PdfPTable(5); // Número de columnas
            table.setWidthPercentage(100);
            table.setSpacingBefore(10);
            table.setSpacingAfter(10);
            addTableHeaderReclamaciones(table);
            addRowsReclamaciones(table, reclamaciones);

            document.add(table);
            document.close();
        } catch (DocumentException e) {
            e.printStackTrace();
        }
    }

    private List<Reclamacion> obtenerReclamaciones() {
        ReclamacionDAO reclamacionDAO = new ReclamacionDAO();
        return reclamacionDAO.listarReclamacionesConUsuario();
    }

    private void addTableHeaderReclamaciones(PdfPTable table) {
        Stream.of("ID", "Descripción", "Fecha", "Foto", "Usuario").forEach(columnTitle -> {
            PdfPCell header = new PdfPCell();
            header.setBackgroundColor(BaseColor.BLUE);
            header.setBorderWidth(2);
            header.setPhrase(new Phrase(columnTitle, new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, BaseColor.WHITE)));
            table.addCell(header);
        });
    }

    private void addRowsReclamaciones(PdfPTable table, List<Reclamacion> reclamaciones) throws IOException, BadElementException {
    for (Reclamacion reclamacion : reclamaciones) {
        table.addCell(createCell(String.valueOf(reclamacion.getIdReclamacion())));
        table.addCell(createCell(reclamacion.getDescripcion()));
        table.addCell(createCell(String.valueOf(reclamacion.getFechaReclamacion())));

        PdfPCell cell = new PdfPCell();
        cell.setBorderColor(BaseColor.BLUE);
        cell.setBorderWidth(2); // Asegurar que el borde sea igual al de las otras celdas
        cell.setPadding(5);

        // Ajuste para la foto
        String fullPath = getServletContext().getRealPath("/") + reclamacion.getFoto();
        File imageFile = new File(fullPath);
        if (imageFile.exists()) {
            Image image = Image.getInstance(fullPath);
            cell.addElement(image);
        } else {
            // Manejo de caso donde la imagen no existe
            cell.addElement(new Phrase("Imagen no encontrada"));
        }

        table.addCell(cell);
        table.addCell(createCell(reclamacion.getNombreUsuario()));
    }
}
    
    
    private void generarPDFCompras(HttpServletResponse response) throws IOException {
    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "attachment; filename=compras.pdf");

    List<DetalleCompraDTO> detalles = obtenerDetallesCompra();

    try {
        Document document = new Document();
        PdfWriter.getInstance(document, response.getOutputStream());
        document.open();

        Paragraph title = new Paragraph("Detalles de Compras:", new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD));
        title.setSpacingAfter(20);
        document.add(title);

        PdfPTable table = new PdfPTable(6); // Ajusta el número de columnas según sea necesario
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);
        table.setSpacingAfter(10);

        // Define widths for the columns
        float[] columnWidths = new float[]{1.5f, 1.5f, 1f, 2f, 2f, 2f}; // Ajusta los valores según sea necesario
        table.setWidths(columnWidths);

        addTableHeaderCompras(table);
        addRowsCompras(table, detalles);

        document.add(table);
        document.close();
    } catch (DocumentException e) {
        e.printStackTrace();
    }
}

private void addTableHeaderCompras(PdfPTable table) {
    Stream.of("IdCompra", "Cantidad", "Total", "Precio Unitario", "Foto", "Usuario").forEach(columnTitle -> {
        PdfPCell header = new PdfPCell();
        header.setBackgroundColor(BaseColor.BLUE);
        header.setBorderWidth(2);
        header.setPhrase(new Phrase(columnTitle, new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD, BaseColor.WHITE)));
        table.addCell(header);
    });
}

private void addRowsCompras(PdfPTable table, List<DetalleCompraDTO> detalles) throws BadElementException, IOException {
    for (DetalleCompraDTO detalle : detalles) {
        table.addCell(createCell(String.valueOf(detalle.getIdCompra())));
        table.addCell(createCell(String.valueOf(detalle.getCantidad())));
        table.addCell(createCell(String.valueOf(detalle.getTotal())));
        table.addCell(createCell(String.valueOf(detalle.getPrecioUnitario())));

        PdfPCell cell = new PdfPCell();
        cell.setBorderColor(BaseColor.BLUE);
        cell.setBorderWidth(2);
        cell.setPadding(5);

        if (detalle.getFotoProducto() != null && !detalle.getFotoProducto().isEmpty()) {
            String fullImagePath = getServletContext().getRealPath("/") + detalle.getFotoProducto();
            File imageFile = new File(fullImagePath);
            if (imageFile.exists()) {
                try {
                    Image image = Image.getInstance(fullImagePath);
                    cell.addElement(image);
                } catch (IOException e) {
                    cell.addElement(new Phrase("Imagen no disponible"));
                }
            } else {
                cell.addElement(new Phrase("Imagen no encontrada"));
            }
        }
        table.addCell(cell);
        table.addCell(createCell(detalle.getNombreUsuario()));
    }
}
private List<DetalleCompraDTO> obtenerDetallesCompra() {
    DetalleDAO detalleDAO = new DetalleDAO();
    return detalleDAO.listarDetallesCompra();
}
}