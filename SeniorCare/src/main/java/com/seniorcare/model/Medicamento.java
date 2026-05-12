package com.seniorcare.model;

import jakarta.persistence.*;

// definicion de la entidad para la tabla de medicamentos
@Entity
@Table(name = "medicamentos")
public class Medicamento {
    
    // identificador unico autoincremental para cada registro
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nombre;
    private String dosis;
    private String frecuencia;

    // relacion que vincula varios medicamentos a un unico usuario
    @ManyToOne
    @JoinColumn(name = "id_usuario") // columna para la llave foranea en la base de datos
    private Usuario usuario;

    // constructor por defecto requerido por la persistencia
    public Medicamento() {}

    // metodos para obtener y establecer el identificador
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    // metodos para gestionar el nombre del remedio
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    // metodos para la cantidad de dosis prescrita
    public String getDosis() { return dosis; }
    public void setDosis(String dosis) { this.dosis = dosis; }
    
    // metodos para el intervalo de tiempo entre tomas
    public String getFrecuencia() { return frecuencia; }
    public void setFrecuencia(String frecuencia) { this.frecuencia = frecuencia; }
    
    // metodos para el acceso al objeto usuario asociado
    public Usuario getUsuario() { return usuario; }
    public void setUsuario(Usuario usuario) { this.usuario = usuario; }
}