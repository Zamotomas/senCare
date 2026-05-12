package com.seniorcare.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

// definicion de la entidad para el almacenamiento de indicadores medicos
@Entity
@Table(name = "signos_vitales")
public class SignoVital {
    // identificador unico autoincremental para cada registro de salud
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // valor de la presion arterial maxima
    private int presionSistolica; 
    // valor de la presion arterial minima
    private int presionDiastolica; 
    // frecuencia cardiaca medida en pulsaciones por minuto
    private int pulso;
    // marca de tiempo exacta del momento del registro
    private LocalDateTime fechaRegistro;

    // vinculo con el usuario al que pertenecen estos datos
    @ManyToOne
    @JoinColumn(name = "id_usuario")
    private Usuario usuario;

    // constructor que inicializa la fecha de forma automatica
    public SignoVital() { this.fechaRegistro = LocalDateTime.now(); }

    // metodos para acceder y modificar el identificador
    public Long getId() { return id; }
    
    // metodos para la gestion de la presion sistolica
    public int getPresionSistolica() { return presionSistolica; }
    public void setPresionSistolica(int presionSistolica) { this.presionSistolica = presionSistolica; }
    
    // metodos para la gestion de la presion diastolica
    public int getPresionDiastolica() { return presionDiastolica; }
    public void setPresionDiastolica(int presionDiastolica) { this.presionDiastolica = presionDiastolica; }
    
    // metodos para el control del pulso cardiaco
    public int getPulso() { return pulso; }
    public void setPulso(int pulso) { this.pulso = pulso; }
    
    // metodos para vincular o recuperar el usuario relacionado
    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }
}