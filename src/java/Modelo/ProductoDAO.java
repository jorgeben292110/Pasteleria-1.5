/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import Utiliarios.Conexion;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author leoch
 */
public class ProductoDAO {

    private Connection conexion;

    public ProductoDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    public boolean insertar(Producto producto) {
        boolean insertado = false;
        PreparedStatement ps = null;

        String sql = "INSERT INTO producto (Nombre, Descripcion, Precio, Stock, Foto) VALUES (?, ?, ?, ?, ?)";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setString(1, producto.getNombre());
            ps.setString(2, producto.getDescripcion());
            ps.setDouble(3, producto.getPrecio());
            ps.setInt(4, producto.getStock());
            ps.setString(5, producto.getFoto());

            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                insertado = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return insertado;
    }

    public List<Producto> listarProductos() {
        List<Producto> productos = new ArrayList<>();
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT * FROM producto";

        try {
            ps = conexion.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Producto producto = new Producto();
                producto.setIdProducto(rs.getInt("idProducto"));
                producto.setNombre(rs.getString("Nombre"));
                producto.setDescripcion(rs.getString("Descripcion"));
                producto.setPrecio(rs.getDouble("Precio"));
                producto.setStock(rs.getInt("Stock"));
                producto.setFoto(rs.getString("Foto"));

                productos.add(producto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return productos;
    }
    public boolean eliminar(int idProducto) {
    boolean eliminado = false;
    PreparedStatement ps = null;

    String sql = "DELETE FROM producto WHERE idProducto = ?";

    try {
        ps = conexion.prepareStatement(sql);
        ps.setInt(1, idProducto);

        int resultado = ps.executeUpdate();
        if (resultado > 0) {
            eliminado = true;
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (ps != null) {
                ps.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    return eliminado;
}
public String obtenerFotoPorId(int idProducto) {
        String foto = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            String sql = "SELECT Foto FROM producto WHERE idProducto = ?";
            ps = conexion.prepareStatement(sql);
            ps.setInt(1, idProducto);
            rs = ps.executeQuery();

            if (rs.next()) {
                foto = rs.getString("Foto");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return foto;
    }

    // Método para actualizar un producto (incluyendo la foto si se proporciona una nueva)
    public boolean actualizar(Producto producto) {
        boolean actualizado = false;
        PreparedStatement ps = null;

        try {
            String sql;
            if (producto.getFoto() != null && !producto.getFoto().isEmpty()) {
                // Si se proporciona una nueva imagen, actualizar también la foto
                sql = "UPDATE producto SET Nombre = ?, Descripcion = ?, Precio = ?, Stock = ?, Foto = ? WHERE idProducto = ?";
                ps = conexion.prepareStatement(sql);
                ps.setString(1, producto.getNombre());
                ps.setString(2, producto.getDescripcion());
                ps.setDouble(3, producto.getPrecio());
                ps.setInt(4, producto.getStock());
                ps.setString(5, producto.getFoto());
                ps.setInt(6, producto.getIdProducto());
            } else {
                // Si no se proporciona una nueva imagen, actualizar solo los otros campos
                sql = "UPDATE producto SET Nombre = ?, Descripcion = ?, Precio = ?, Stock = ? WHERE idProducto = ?";
                ps = conexion.prepareStatement(sql);
                ps.setString(1, producto.getNombre());
                ps.setString(2, producto.getDescripcion());
                ps.setDouble(3, producto.getPrecio());
                ps.setInt(4, producto.getStock());
                ps.setInt(5, producto.getIdProducto());
            }

            int filasActualizadas = ps.executeUpdate();
            actualizado = (filasActualizadas > 0);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        return actualizado;
    }
    public List<Producto> obtenerProductosConStockCero() {
    List<Producto> productos = new ArrayList<>();
    PreparedStatement ps = null;
    ResultSet rs = null;

    String sql = "SELECT * FROM producto WHERE Stock = 0";

    try {
        ps = conexion.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
            Producto producto = new Producto();
            producto.setIdProducto(rs.getInt("idProducto"));
            producto.setNombre(rs.getString("Nombre"));
            producto.setDescripcion(rs.getString("Descripcion"));
            producto.setPrecio(rs.getDouble("Precio"));
            producto.setStock(rs.getInt("Stock"));
            producto.setFoto(rs.getString("Foto"));

            productos.add(producto);
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (rs != null) {
                rs.close();
            }
            if (ps != null) {
                ps.close();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    return productos;
}
    public boolean actualizarStockProducto(int idProducto, int nuevaCantidad) {
        PreparedStatement ps = null;
        String sql = "UPDATE producto SET stock = ? WHERE idProducto = ?";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setInt(1, nuevaCantidad);
            ps.setInt(2, idProducto);
            int resultado = ps.executeUpdate();
            return resultado > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
    public int obtenerStock(int idProducto) {
    PreparedStatement ps = null;
    ResultSet rs = null;
    int stock = 0;
    String sql = "SELECT stock FROM producto WHERE idProducto = ?";

    try {
        ps = conexion.prepareStatement(sql);
        ps.setInt(1, idProducto);
        rs = ps.executeQuery();
        if (rs.next()) {
            stock = rs.getInt("stock");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    return stock;
}
}