package com.seniorcare.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

// definicion de la entidad para la gestion de solicitudes de servicio
@Entity
@Table(name = "servicios")
public class Servicio {
    // identificador unico autoincremental de la solicitud
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // categoria del servicio solicitado por el usuario
    private String tipo; 
    // situacion actual del requerimiento en el sistema
    private String estado; 
    // registro de la fecha y hora exacta del pedido
    private LocalDateTime fechaSolicitud;

    // relacion que vincula la solicitud con un usuario especifico
    @ManyToOne
    @JoinColumn(name = "id_usuario")
    private Usuario usuario;

    // constructor que inicializa los valores por defecto del servicio
    public Servicio() {
        // establece el momento actual como fecha de solicitud
        this.fechaSolicitud = LocalDateTime.now();
        // asigna el estado inicial de espera
        this.estado = "pendiente";
    }

    // metodos para obtener el identificador del registro
    public Long getId() { return id; }
    
    // metodos para gestionar el tipo de asistencia requerida
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    
    // metodos para controlar el estado de atencion
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
    
    // metodos para acceder al usuario que genero la peticion
    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }
}