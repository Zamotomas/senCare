package com.seniorcare.model;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.List;

// entidad principal que representa a los usuarios del sistema
@Entity
@Table(name = "usuarios")
public class Usuario implements Serializable {
    // identificador unico para procesos de serializacion
    private static final long serialVersionUID = 1L;

    // clave primaria autoincremental de la tabla usuarios
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // nombre del usuario con restriccion de contenido obligatorio
    @Column(nullable = false, length = 100)
    private String nombre;

    // nombre de acceso unico para la cuenta del usuario
    @Column(nullable = false, unique = true, length = 50)
    private String username;

    // clave de acceso al sistema
    @Column(nullable = false)
    private String password;

    // numero de contacto para casos de urgencia medica
    @Column(name = "telefono_emergencia")
    private String telefonoEmergencia;
    
    // relacion con la lista de medicamentos asociados al usuario
    @OneToMany(mappedBy = "usuario", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<Medicamento> medicamentos;
    
    // relacion con las peticiones de servicios del usuario
    @OneToMany(mappedBy = "usuario", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<Servicio> servicios;

    // metodos para gestionar la lista de servicios vinculados
    public List<Servicio> getServicios() { return servicios; }
    public void setServicios(List<Servicio> servicios) { this.servicios = servicios; }

    // metodos para gestionar la lista de medicamentos vinculados
    public List<Medicamento> getMedicamentos() { return medicamentos; }
    public void setMedicamentos(List<Medicamento> medicamentos) { this.medicamentos = medicamentos; }
    
    // relacion con el historial de indicadores de salud
    @OneToMany(mappedBy = "usuario", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<SignoVital> signosVitales;

    // metodos para gestionar la lista de signos vitales vinculados
    public List<SignoVital> getSignosVitales() { return signosVitales; }
    public void setSignosVitales(List<SignoVital> signosVitales) { this.signosVitales = signosVitales; }

    // campo para el almacenamiento de informacion clinica extensa
    @Column(columnDefinition = "TEXT")
    private String historialMedico;

    // constructor por defecto para el funcionamiento interno de jpa
    public Usuario() {}

    // metodos de acceso para el identificador del usuario
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    // metodos de acceso para el nombre completo
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    // metodos de acceso para el nombre de cuenta
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    // metodos de acceso para la clave de seguridad
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    // metodos de acceso para el telefono de contacto
    public String getTelefonoEmergencia() { return telefonoEmergencia; }
    public void setTelefonoEmergencia(String telefonoEmergencia) { this.telefonoEmergencia = telefonoEmergencia; }

    // metodos de acceso para la informacion del historial
    public String getHistorialMedico() { return historialMedico; }
    public void setHistorialMedico(String historialMedico) { this.historialMedico = historialMedico; }
}