package com.seniorcare.dao;

import com.seniorcare.model.Medicamento;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

// clase de acceso a datos para la gestion de medicamentos
public class MedicamentoDAO {
    // factoria para la gestion de unidades de persistencia
    private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("SeniorCarePU");

    // guarda un nuevo medicamento en la base de datos
    public void insertar(Medicamento m) {
        // crea el gestor de entidades para la transaccion
        EntityManager em = emf.createEntityManager();
        try {
            // inicia el proceso de transaccion segura
            em.getTransaction().begin();
            // persiste el objeto en la tabla correspondiente
            em.persist(m);
            // confirma los cambios realizados
            em.getTransaction().commit();
        } catch (Exception e) {
            // revierte los cambios en caso de error critico
            em.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            // finaliza la sesion del gestor de entidades
            em.close();
        }
    }
}