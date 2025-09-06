/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author leoch
 */
import Utiliarios.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class DetalleDAO {
    private Connection conexion;

    public DetalleDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    // Método para insertar un nuevo detalle de compra en la base de datos
    public boolean guardarDetalleCompra(Detalle detalle) {
        boolean insertado = false;
        PreparedStatement ps = null;
        String sql = "INSERT INTO detalleCompra (idCompra, idProducto, cantidad, precio) VALUES (?, ?, ?, ?)";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setInt(1, detalle.getIdCompra());
            ps.setInt(2, detalle.getIdProducto());
            ps.setInt(3, detalle.getCantidad());
            ps.setDouble(4, detalle.getPrecio());
            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                insertado = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return insertado;
    }
    
    public List<DetalleCompraDTO> listarDetallesCompra() {
    List<DetalleCompraDTO> listaDetalles = new ArrayList<>();
    PreparedStatement ps = null;
    ResultSet rs = null;

    String sql = "SELECT d.idCompra, d.cantidad, (d.cantidad * d.precio) AS total, d.precio AS precioUnitario, " +
                 "p.foto AS fotoProducto, u.nombres AS nombreUsuario " +
                 "FROM detallecompra d " +
                 "JOIN producto p ON d.idProducto = p.idProducto " +
                 "JOIN compra c ON d.idCompra = c.idCompra " +
                 "JOIN usuario u ON c.idUsuario = u.idUsuario " +
                 "ORDER BY d.idCompra";

    try {
        ps = conexion.prepareStatement(sql);
        rs = ps.executeQuery();
        while (rs.next()) {
            DetalleCompraDTO detalle = new DetalleCompraDTO();
            detalle.setIdCompra(rs.getInt("idCompra"));
            detalle.setCantidad(rs.getInt("cantidad"));
            detalle.setTotal(rs.getDouble("total"));
            detalle.setPrecioUnitario(rs.getDouble("precioUnitario"));
            detalle.setFotoProducto(rs.getString("fotoProducto"));
            detalle.setNombreUsuario(rs.getString("nombreUsuario"));
            listaDetalles.add(detalle);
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
    return listaDetalles;
}
    public boolean eliminarDetallesPorCompra(int idCompra) {
    PreparedStatement ps = null;
    String sql = "DELETE FROM detallecompra WHERE idCompra = ?";

    try {
        ps = conexion.prepareStatement(sql);
        ps.setInt(1, idCompra);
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
}
