/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import Utiliarios.Conexion;
import java.security.Timestamp;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.util.Date;
/**
 *
 * @author leoch
 */
public class SugerenciaDAO {
    private Connection conexion;

    // Constructor que inicializa la conexión a la base de datos
    public SugerenciaDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    // Método para insertar una nueva sugerencia en la base de datos
    public boolean insertar(Sugerencia sugerencia) {
        boolean insertado = false;
        PreparedStatement ps = null;

        String sql = "INSERT INTO sugerencia (descripcion, fechaCreacion, idUsuario) VALUES (?, ?, ?)";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setString(1, sugerencia.getDescripcion());
            ps.setTimestamp(2, new java.sql.Timestamp(sugerencia.getFechaCreacion().getTime()));
            ps.setInt(3, sugerencia.getIdUsuario());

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

    // Método para obtener todas las sugerencias almacenadas en la base de datos
    public List<Sugerencia> obtenerTodas() {
        List<Sugerencia> sugerencias = new ArrayList<>();
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT s.idSugerencia, s.descripcion, s.fechaCreacion, s.idUsuario, u.nombres as nombreUsuario " +
                     "FROM sugerencia s " +
                     "INNER JOIN usuario u ON s.idUsuario = u.idUsuario";

        try {
            ps = conexion.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                int idSugerencia = rs.getInt("idSugerencia");
                String descripcion = rs.getString("descripcion");
                Date fechaCreacion = rs.getTimestamp("fechaCreacion");
                int idUsuario = rs.getInt("idUsuario");
                String nombreUsuario = rs.getString("nombreUsuario");

                Sugerencia sugerencia = new Sugerencia(idSugerencia, descripcion, fechaCreacion, idUsuario);
                sugerencia.setNombreUsuario(nombreUsuario); // Aquí asignamos el nombre de usuario a la sugerencia
                sugerencias.add(sugerencia);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Cierre de recursos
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
        return sugerencias;
    }
    public void eliminar(int idSugerencia) {
        String sql = "DELETE FROM sugerencia WHERE idSugerencia = ?";
        try (PreparedStatement pstmt = conexion.prepareStatement(sql)) {
            pstmt.setInt(1, idSugerencia);
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    // Otros métodos de SugerenciaDAO según necesidades (actualización, eliminación, etc.)
}