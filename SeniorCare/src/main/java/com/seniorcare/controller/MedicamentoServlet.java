package com.seniorcare.controller;

import java.io.IOException;

import com.seniorcare.dao.MedicamentoDAO;
import com.seniorcare.dao.UsuarioDAO;
import com.seniorcare.model.Medicamento;
import com.seniorcare.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// controlador para el registro de medicamentos
@WebServlet("/registrar-medicamento")
public class MedicamentoServlet extends HttpServlet {
    
    // procesa la peticion de envio de datos desde el formulario
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // recupera los parametros enviados por el cliente
        Long usuarioId = Long.parseLong(request.getParameter("usuarioId"));
        String nombreMed = request.getParameter("nombre");
        String dosis = request.getParameter("dosis");
        String frecuencia = request.getParameter("frecuencia");

        // instancia de acceso a datos para buscar al usuario
        UsuarioDAO uDao = new UsuarioDAO();
        Usuario user = uDao.buscarPorId(usuarioId);

        // verifica que el usuario exista antes de continuar
        if (user != null) {
            // crea el objeto medicamento y asigna los valores recibidos
            Medicamento m = new Medicamento();
            m.setNombre(nombreMed);
            m.setDosis(dosis);
            m.setFrecuencia(frecuencia);
            // establece la conexion entre el medicamento y el usuario
            m.setUsuario(user); 

            // guarda el nuevo registro en la base de datos
            MedicamentoDAO mDao = new MedicamentoDAO();
            mDao.insertar(m);
        }

        // redirige al usuario de vuelta a la vista principal
        response.sendRedirect("usuarios.jsp");
    }
}