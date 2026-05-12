package com.seniorcare.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.seniorcare.model.Usuario;
import com.seniorcare.dao.UsuarioDAO;

// controlador principal para la gestion de usuarios
@WebServlet("/registrar-usuario")
public class UsuarioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // gestiona peticiones mediante metodo get para pruebas del sistema
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        procesarRegistroPrueba(response);
    }

    // gestiona el envio de datos desde el formulario de registro
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // captura la informacion ingresada en los campos de texto
        String nombre = request.getParameter("nombre");
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        String tel = request.getParameter("telefono");

        // crea la instancia del usuario y asigna los atributos capturados
        Usuario u = new Usuario();
        u.setNombre(nombre);
        u.setUsername(user);
        u.setPassword(pass); 
        u.setTelefonoEmergencia(tel);
        u.setHistorialMedico("registro realizado desde formulario web");

        // procesa la insercion de datos en el sistema
        UsuarioDAO dao = new UsuarioDAO();
        try {
            dao.insertar(u);
            // genera respuesta visual para confirmar el exito del proceso
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<script type='text/javascript'>");
            response.getWriter().println("alert('usuario " + nombre + " registrado con exito');");
            response.getWriter().println("location='index.jsp';");
            response.getWriter().println("</script>");
        } catch (Exception e) {
            // muestra mensaje informativo en caso de falla interna
            response.getWriter().println("error: " + e.getMessage());
        }
    }

    // ejecuta una insercion automatica para validar el funcionamiento
    private void procesarRegistroPrueba(HttpServletResponse response) throws IOException {
        Usuario nuevoUsuario = new Usuario();
        nuevoUsuario.setNombre("administrador de prueba");
        nuevoUsuario.setUsername("user_" + System.currentTimeMillis());
        nuevoUsuario.setPassword("password123");
        
        UsuarioDAO dao = new UsuarioDAO();
        dao.insertar(nuevoUsuario);

        // informa el resultado de la validacion del servidor
        response.setContentType("text/html;charset=UTF-8");
        response.getWriter().println("<h1>prueba automatica realizada</h1>");
        response.getWriter().println("<p>usuario " + nuevoUsuario.getNombre() + " guardado</p>");
        response.getWriter().println("<a href='index.jsp'>volver</a>");
    }
}