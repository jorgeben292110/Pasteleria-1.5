/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package Utiliarios;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class prueba {
    public static void main(String[] args) {
        Conexion conexion = new Conexion();
        Connection con = conexion.getConnection();

        if (con != null) {
            try {
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM producto");

                while (rs.next()) {
                    System.out.println("ID: " + rs.getInt("idProducto"));
                    System.out.println("Nombre: " + rs.getString("Nombres"));
                    System.out.println("Correo: " + rs.getString("Foto"));
                }

                rs.close();
                stmt.close();
                con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } else {
            System.err.println("Error: No se pudo establecer la conexión.");
        }
    }
}
