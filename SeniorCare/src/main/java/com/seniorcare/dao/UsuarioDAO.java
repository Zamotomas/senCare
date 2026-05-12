package com.seniorcare.dao;

import com.seniorcare.model.Usuario;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.List;

// clase de acceso a datos para la gestion de usuarios del sistema
public class UsuarioDAO {
    // fabrica de gestores de entidades vinculada a la unidad de persistencia
    private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("SeniorCarePU");

    // metodo para registrar un nuevo usuario mediante persistencia jpa
    public void insertar(Usuario u) {
        // crea una nueva instancia del gestor de entidades
        EntityManager em = emf.createEntityManager();
        try {
            // inicia el proceso de transaccion de datos
            em.getTransaction().begin();
            // guarda el objeto usuario en la base de datos
            em.persist(u); 
            // valida y confirma los cambios realizados
            em.getTransaction().commit();
        } catch (Exception e) {
            // cancela la operacion en caso de encontrar algun error
            em.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            // finaliza el ciclo de vida del gestor de entidades
            em.close();
        }
    }
    
    // metodo para recuperar la lista completa de usuarios registrados
    public List<Usuario> listarTodos() {
        EntityManager em = emf.createEntityManager();
        try {
            // ejecuta una consulta jpql para obtener todos los registros de la tabla
            return em.createQuery("SELECT u FROM Usuario u", Usuario.class).getResultList();
        } finally {
            // cierra la conexion con el gestor de persistencia
            em.close();
        }
    }
    
    // metodo para localizar un usuario especifico por su identificador unico
    public Usuario buscarPorId(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            // realiza la busqueda directa del objeto por su clave primaria
            return em.find(Usuario.class, id);
        } finally {
            // libera los recursos del gestor de entidades
            em.close();
        }
    }
}