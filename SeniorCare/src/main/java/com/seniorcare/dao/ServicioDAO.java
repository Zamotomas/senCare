package com.seniorcare.dao;

import com.seniorcare.model.Servicio;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

// clase de acceso a datos para la gestion de servicios
public class ServicioDAO {
    // definicion de la fabrica para manejar la persistencia de datos
    private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("SeniorCarePU");

    // registra una nueva solicitud de servicio en el sistema
    public void solicitar(Servicio s) {
        // crea el objeto encargado de la gestion de la entidad
        EntityManager em = emf.createEntityManager();
        try {
            // apertura de la transaccion para el guardado de informacion
            em.getTransaction().begin();
            // guarda el objeto servicio de forma permanente
            em.persist(s);
            // finaliza la transaccion confirmando los datos
            em.getTransaction().commit();
        } finally {
            // asegura el cierre del gestor de base de datos
            em.close();
        }
    }
}