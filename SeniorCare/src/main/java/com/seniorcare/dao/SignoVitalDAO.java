package com.seniorcare.dao;

import com.seniorcare.model.SignoVital;
import jakarta.persistence.*;

// clase de acceso a datos para gestionar la informacion de salud
public class SignoVitalDAO {
    // fabrica de gestores para la conexion con la base de datos
    private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("SeniorCarePU");

    // guarda un nuevo registro de indicadores en el sistema
    public void registrar(SignoVital sv) {
        // crea el gestor de persistencia para realizar la operacion
        EntityManager em = emf.createEntityManager();
        try {
            // inicia la transaccion para asegurar la integridad de la informacion
            em.getTransaction().begin();
            // guarda el objeto en la tabla de registros medicos
            em.persist(sv);
            // finaliza la transaccion y guarda los cambios
            em.getTransaction().commit();
        } finally { 
            // cierra el gestor de forma segura al terminar
            em.close(); 
        }
    }
}