/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.time.LocalDateTime;
import java.util.Date;

/**
 *
 * @author leoch
 */
public class Reclamacion {
    private int idReclamacion;
    private String descripcion;
    private Date fechaReclamacion;
    private String foto;
    private int idUsuario;
    private String nombreUsuario;

    public Reclamacion() {
    }

    public Reclamacion(int idReclamacion, String descripcion, Date fechaReclamacion, String foto, int idUsuario) {
        this.idReclamacion = idReclamacion;
        this.descripcion = descripcion;
        this.fechaReclamacion = fechaReclamacion;
        this.foto = foto;
        this.idUsuario = idUsuario;
    }

    public int getIdReclamacion() {
        return idReclamacion;
    }

    public void setIdReclamacion(int idReclamacion) {
        this.idReclamacion = idReclamacion;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Date getFechaReclamacion() {
        return fechaReclamacion;
    }

    public void setFechaReclamacion(Date fechaReclamacion) {
        this.fechaReclamacion = fechaReclamacion;
    }

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombreUsuario() {
        return nombreUsuario;
    }

    public void setNombreUsuario(String nombreUsuario) {
        this.nombreUsuario = nombreUsuario;
    }
    

    @Override
    public String toString() {
        return "Reclamacion{" +
                "idReclamacion=" + idReclamacion +
                ", descripcion='" + descripcion + '\'' +
                ", fechaReclamacion=" + fechaReclamacion +
                ", foto='" + foto + '\'' +
                ", idUsuario=" + idUsuario +
                '}';
    }
}