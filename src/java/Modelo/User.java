/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author leoch
 */
public class User {
    private int idUsuario;
    private String dni;
    private String nombres;
    private String direccion;
    private String email;
    private String password;
    private int id_Tipo; // id_tipo en la tabla SQL
    
    // Constructor

    public User() {
    }

    public User(int idUsuario, String dni, String nombres, String direccion, String email, String password, int id_Tipo) {
        this.idUsuario = idUsuario;
        this.dni = dni;
        this.nombres = nombres;
        this.direccion = direccion;
        this.email = email;
        this.password = password;
        this.id_Tipo = id_Tipo;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public int getId_Tipo() {
        return id_Tipo;
    }

    public void setId_Tipo(int id_Tipo) {
        this.id_Tipo = id_Tipo;
    }
    
}
