package com.seniorcare.controller;

import java.io.IOException;

import com.seniorcare.dao.ServicioDAO;
import com.seniorcare.dao.UsuarioDAO;
import com.seniorcare.model.Servicio;
import com.seniorcare.model.Usuario;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// controlador para gestionar las peticiones de servicios de asistencia
@WebServlet("/solicitar-servicio")
public class ServicioServlet extends HttpServlet {
    
    // maneja las solicitudes de servicio enviadas desde el panel
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        
        // obtiene el identificador del usuario y la categoria del servicio
        Long usuarioId = Long.parseLong(request.getParameter("usuarioId"));
        String tipo = request.getParameter("tipo");

        // busca la informacion del usuario en el sistema
        UsuarioDAO uDao = new UsuarioDAO();
        Usuario u = uDao.buscarPorId(usuarioId);

        // si el usuario es valido se procede a crear la solicitud
        if(u != null) {
            // crea una nueva instancia de servicio y asigna sus propiedades
            Servicio s = new Servicio();
            s.setTipo(tipo);
            s.setUsuario(u);
            
            // registra el nuevo servicio solicitado en la base de datos
            new ServicioDAO().solicitar(s);
        }
        
        // actualiza la vista regresando a la lista de usuarios
        response.sendRedirect("usuarios.jsp");
    }
}