package com.seniorcare.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

// clase para validar la configuracion inicial de jpa
public class TestJPA {
    public static void main(String[] args) {
        // inicia la factoria mediante la lectura del archivo de configuracion
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("SeniorCarePU");
        // genera el gestor de entidades para comprobar la conexion
        EntityManager em = emf.createEntityManager();
        
        // imprime mensaje de confirmacion en la consola del sistema
        System.out.println(">>> jpa inicializado correctamente");
        
        // libera los recursos y cierra la conexion con la base de datos
        em.close();
        // finaliza el ciclo de vida de la factoria de persistencia
        emf.close();
    }
}