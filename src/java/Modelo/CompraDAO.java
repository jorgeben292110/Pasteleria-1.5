/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import Utiliarios.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author leoch
 */
public class CompraDAO {
    private Connection conexion;

    public CompraDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    // Método para insertar una nueva compra en la base de datos
    public int guardarCompra(Compra compra) {
        int idCompra = 0;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String sql = "INSERT INTO compra (idUsuario, fecha, total) VALUES (?, ?, ?)";

        try {
            ps = conexion.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, compra.getIdUsuario());
            ps.setTimestamp(2, new java.sql.Timestamp(compra.getFecha().getTime()));
            ps.setDouble(3, compra.getTotal());
            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    idCompra = rs.getInt(1);
                }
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
        return idCompra;
    }
    public boolean eliminarCompra(int idCompra) {
    PreparedStatement ps = null;
    String sql = "DELETE FROM compra WHERE idCompra = ?";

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
    public List<DetalleCompraDTO> listarComprasPorUsuario(int idUsuario) {
    List<DetalleCompraDTO> lista = new ArrayList<>();
    String sql = "SELECT c.idCompra, p.nombre AS nombreProducto, p.foto AS fotoProducto, d.cantidad, d.precio, (d.cantidad * d.precio) AS total, c.fecha " +
                 "FROM compra c " +
                 "JOIN detallecompra d ON c.idCompra = d.idCompra " +
                 "JOIN producto p ON d.idProducto = p.idProducto " +
                 "WHERE c.idUsuario = ? " +
                 "ORDER BY c.idCompra ASC";  // Ordenar por idCompra en orden ascendente

    try (PreparedStatement ps = conexion.prepareStatement(sql)) {
        ps.setInt(1, idUsuario);
        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DetalleCompraDTO detalle = new DetalleCompraDTO();
                detalle.setIdCompra(rs.getInt("idCompra"));
                detalle.setNombreProducto(rs.getString("nombreProducto"));
                detalle.setFotoProducto(rs.getString("fotoProducto"));
                detalle.setCantidad(rs.getInt("cantidad"));
                detalle.setPrecioUnitario(rs.getDouble("precio"));
                detalle.setTotal(rs.getDouble("total"));
                detalle.setFecha(rs.getDate("fecha"));
                lista.add(detalle);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return lista;
}
}