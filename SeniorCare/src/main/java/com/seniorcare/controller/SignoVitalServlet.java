package com.seniorcare.controller;

import java.io.IOException;

import com.seniorcare.dao.SignoVitalDAO;
import com.seniorcare.dao.UsuarioDAO;
import com.seniorcare.model.SignoVital;
import com.seniorcare.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// controlador para el registro de indicadores de salud
@WebServlet("/registrar-signos")
public class SignoVitalServlet extends HttpServlet {
    
    // identificador de version para la serializacion de la clase
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // recupera y convierte los datos numericos del formulario
            Long usuarioId = Long.parseLong(request.getParameter("usuarioId"));
            int sis = Integer.parseInt(request.getParameter("sistolica"));
            int dia = Integer.parseInt(request.getParameter("diastolica"));
            int pulso = Integer.parseInt(request.getParameter("pulso"));

            // busca al paciente en la base de datos por su identificador
            UsuarioDAO uDao = new UsuarioDAO();
            Usuario u = uDao.buscarPorId(usuarioId);

            // procesa el registro si el paciente es encontrado
            if (u != null) {
                // crea el objeto de signos vitales con los datos capturados
                SignoVital sv = new SignoVital();
                sv.setPresionSistolica(sis);
                sv.setPresionDiastolica(dia);
                sv.setPulso(pulso);
                sv.setUsuario(u);

                // persiste la informacion en la base de datos
                SignoVitalDAO svDao = new SignoVitalDAO();
                svDao.registrar(sv);
            }

        } catch (NumberFormatException e) {
            // gestion de error en caso de recibir datos no numericos
            e.printStackTrace();
        }

        // regresa al panel principal de monitoreo
        response.sendRedirect("usuarios.jsp");
    }
}