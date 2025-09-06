/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Utiliarios;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author leoch
 */
public class Conexion {
    Connection con;
    String url="jdbc:mysql://localhost:3306/dbcarrocompras?useUnicode=true&characterEncoding=UTF-8";
    String user="root";
    String pass="";
    public Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, pass);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
