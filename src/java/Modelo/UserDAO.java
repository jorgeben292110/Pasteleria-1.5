/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import Utiliarios.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author leoch
 */
public class UserDAO {
    Connection con;
    Conexion cn = new Conexion();
    PreparedStatement ps;
    ResultSet rs;

    public boolean RegistrarUsuario(User user) {
        String sql = "INSERT INTO usuario (Dni, Nombres, Direccion, Email, Password, id_tipo) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, user.getDni());
            ps.setString(2, user.getNombres());
            ps.setString(3, user.getDireccion());
            ps.setString(4, user.getEmail());
            ps.setString(5, user.getPassword());
            ps.setInt(6, user.getId_Tipo());
            int resultado = ps.executeUpdate();
            return resultado > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            try {
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
    // Aquí podrías implementar métodos adicionales según tus necesidades, como actualizar, eliminar, buscar usuarios, etc.
    public User login(String email, String password) {
        String sql = "SELECT * FROM usuario WHERE Email = ? AND Password = ?";
        User user = null;
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setIdUsuario(rs.getInt("idUsuario"));
                user.setDni(rs.getString("Dni"));
                user.setNombres(rs.getString("Nombres"));
                user.setDireccion(rs.getString("Direccion"));
                user.setEmail(rs.getString("Email"));
                user.setPassword(rs.getString("Password"));
                user.setId_Tipo(rs.getInt("id_tipo"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return user;
    }
}
