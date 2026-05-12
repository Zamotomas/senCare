<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.seniorcare.model.Usuario, com.seniorcare.dao.UsuarioDAO" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>SeniorCare - Lista de Usuarios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow-lg border-0">
            <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center p-3">
                <h3 class="mb-0">Usuarios Registrados</h3>
                <a href="index.jsp" class="btn btn-outline-light btn-sm">Volver al Inicio</a>
            </div>
            <div class="card-body">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Nombre Completo</th>
                            <th>Username</th>
                            <th>Emergencia</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            UsuarioDAO dao = new UsuarioDAO();
                            List<Usuario> lista = dao.listarTodos();
                            if (lista != null && !lista.isEmpty()) {
                                for(Usuario u : lista) {
                        %>
                        <tr>
                            <td><span class="badge bg-secondary"><%= u.getId() %></span></td>
                            <td class="fw-bold"><%= u.getNombre() %></td>
                            <td><%= u.getUsername() %></td>
                            <td>
                                <span class="text-danger">
                                    <i class="material-icons" style="font-size: 16px;">phone</i> 
                                    <%= (u.getTelefonoEmergencia() != null) ? u.getTelefonoEmergencia() : "No asignado" %>
                                </span>
                            </td>
                        </tr>
                        <% 
                                } 
                            } else { 
                        %>
                        <tr>
                            <td colspan="4" class="text-center text-muted">No hay usuarios registrados aún.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <div class="card-footer text-end">
                <a href="registro.jsp" class="btn btn-primary">Registrar Nuevo</a>
            </div>
        </div>
    </div>
</body>
</html>