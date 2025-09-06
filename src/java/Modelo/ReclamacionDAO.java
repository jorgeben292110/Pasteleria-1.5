/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.util.Date;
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
public class ReclamacionDAO {

    private Connection conexion;

    public ReclamacionDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    public boolean insertar(Reclamacion reclamacion) {
    boolean insertado = false;
    PreparedStatement ps = null;

    String sql = "INSERT INTO reclamacion (Descripcion, FechaReclamacion, Foto, idUsuario) VALUES (?, ?, ?, ?)";

    try {
        ps = conexion.prepareStatement(sql);
        ps.setString(1, reclamacion.getDescripcion());
        ps.setTimestamp(2, new java.sql.Timestamp(reclamacion.getFechaReclamacion().getTime()));
        ps.setString(3, reclamacion.getFoto());
        ps.setInt(4, reclamacion.getIdUsuario());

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

    public List<Reclamacion> listarReclamacionesConUsuario() {
        List<Reclamacion> reclamaciones = new ArrayList<>();
        String sql = "SELECT r.*, u.Nombres FROM reclamacion r JOIN usuario u ON r.idUsuario = u.idUsuario";
        try {
            PreparedStatement ps = conexion.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Reclamacion reclamacion = new Reclamacion();
                reclamacion.setIdReclamacion(rs.getInt("idReclamacion"));
                reclamacion.setDescripcion(rs.getString("descripcion"));
                reclamacion.setFechaReclamacion(rs.getTimestamp("fechaReclamacion"));
                reclamacion.setFoto(rs.getString("foto"));
                reclamacion.setIdUsuario(rs.getInt("idUsuario"));
                reclamacion.setNombreUsuario(rs.getString("Nombres"));
                reclamaciones.add(reclamacion);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return reclamaciones;
    }

    public boolean eliminar(int idReclamacion) {
        boolean eliminado = false;
        String sql = "DELETE FROM reclamacion WHERE idReclamacion = ?";
        try {
            PreparedStatement ps = conexion.prepareStatement(sql);
            ps.setInt(1, idReclamacion);
            int resultado = ps.executeUpdate();
            if (resultado > 0) {
                eliminado = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return eliminado;
    }
}
