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

public class PreguntaDAO {
    private Connection conexion;

    public PreguntaDAO() {
        Conexion conn = new Conexion();
        conexion = conn.getConnection();
    }

    // Método para insertar una nueva pregunta en la base de datos
    public boolean insertar(Pregunta pregunta) {
        boolean insertado = false;
        PreparedStatement ps = null;

        String sql = "INSERT INTO pregunta (pregunta, respuesta, idUsuario) VALUES (?, ?, ?)";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setString(1, pregunta.getPregunta());
            ps.setString(2, pregunta.getRespuesta());
            ps.setInt(3, pregunta.getIdUsuario());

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

    // Método para obtener todas las preguntas almacenadas en la base de datos
    public List<Pregunta> obtenerTodas() {
        List<Pregunta> preguntas = new ArrayList<>();
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT idPregunta, pregunta, respuesta, idUsuario FROM pregunta";

        try {
            ps = conexion.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                int idPregunta = rs.getInt("idPregunta");
                String pregunta = rs.getString("pregunta");
                String respuesta = rs.getString("respuesta");
                int idUsuario = rs.getInt("idUsuario");

                Pregunta p = new Pregunta(idPregunta, pregunta, respuesta, idUsuario);
                preguntas.add(p);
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
        return preguntas;
    }

    // Método para eliminar una pregunta de la base de datos por su ID
    public boolean eliminar(int idPregunta) {
        boolean eliminado = false;
        PreparedStatement ps = null;

        String sql = "DELETE FROM pregunta WHERE idPregunta = ?";

        try {
            ps = conexion.prepareStatement(sql);
            ps.setInt(1, idPregunta);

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

    // Otros métodos según necesidades (actualización, etc.)
}