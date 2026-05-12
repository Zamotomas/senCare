<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.seniorcare.model.*, com.seniorcare.dao.UsuarioDAO" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SeniorCare - Panel de Monitoreo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        body { background-color: #f8f9fa; font-family: 'Inter', sans-serif; }
        .main-card { border: none; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
        .table thead { background-color: #f1f3f5; }
        .table thead th { border: none; color: #495057; font-weight: 600; text-transform: uppercase; font-size: 0.75rem; letter-spacing: 1px; }
        
        .med-tag { background: #eef2f7; border-radius: 6px; padding: 6px 10px; margin-bottom: 5px; display: block; border-left: 4px solid #3498db; }
        .vital-card { border-radius: 12px; padding: 10px; border: none; transition: all 0.3s; }
        
        /* Botones de Acción Estilizados */
        .btn-action { border-radius: 12px; font-weight: 600; display: flex; flex-direction: column; align-items: center; justify-content: center; width: 85px; height: 85px; transition: transform 0.2s; border: none; }
        .btn-action:hover { transform: translateY(-3px); opacity: 0.9; }
        .btn-action i { font-size: 28px; margin-bottom: 4px; }
        
        /* Animación de Emergencia */
        @keyframes alert-pulse {
            0% { background-color: #dc3545; }
            50% { background-color: #ff4d5e; }
            100% { background-color: #dc3545; }
        }
        .bg-critical { animation: alert-pulse 1.5s infinite; color: white !important; }
    </style>
</head>
<body>

    <div class="container-fluid py-4 px-md-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-0 text-dark">Panel de Monitoreo</h2>
                <p class="text-muted">Estado actual de los adultos mayores bajo cuidado.</p>
            </div>
            <a href="index.jsp" class="btn btn-white shadow-sm border rounded-pill px-4">
                <i class="material-icons align-middle" style="font-size: 18px;">home</i> Inicio
            </a>
        </div>

        <div class="card main-card overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th class="ps-4">Información del Paciente</th>
                            <th>Plan de Medicación</th>
                            <th>Estado de Salud</th>
                            <th>Solicitudes de Servicio</th>
                            <th class="text-center pe-4">Acciones Rápidas</th>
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
                            <td class="ps-4">
                                <div class="d-flex align-items-center">
                                    <div class="bg-primary bg-opacity-10 text-primary rounded-circle p-3 me-3">
                                        <i class="material-icons">person</i>
                                    </div>
                                    <div>
                                        <div class="fw-bold text-dark fs-5"><%= u.getNombre() %></div>
                                        <div class="text-danger small fw-bold">
                                            <i class="material-icons fs-6 align-middle">phone</i> <%= u.getTelefonoEmergencia() %>
                                        </div>
                                    </div>
                                </div>
                            </td>

                            <td style="min-width: 220px;">
                                <% if(u.getMedicamentos() != null && !u.getMedicamentos().isEmpty()){ 
                                    for(Medicamento m : u.getMedicamentos()){ %>
                                    <div class="med-tag">
                                        <div class="fw-bold text-dark"><%= m.getNombre() %></div>
                                        <div class="small text-muted"><%= m.getDosis() %> &bull; <%= m.getFrecuencia() %></div>
                                    </div>
                                <% } } %>
                                <button class="btn btn-sm btn-link text-decoration-none p-0" data-bs-toggle="collapse" data-bs-target="#m<%= u.getId() %>">+ Agregar Medicamento</button>
                            </td>

                            <td style="width: 180px;">
                                <% 
                                    if(u.getSignosVitales() != null && !u.getSignosVitales().isEmpty()){
                                        SignoVital ultimo = u.getSignosVitales().get(u.getSignosVitales().size() - 1);
                                        boolean isDanger = (ultimo.getPresionSistolica() > 140);
                                %>
                                    <div class="vital-card <%= isDanger ? "bg-critical" : "bg-success text-white" %> shadow-sm text-center">
                                        <div class="small opacity-75">Presión Arterial</div>
                                        <div class="fs-4 fw-bold"><%= ultimo.getPresionSistolica() %>/<%= ultimo.getPresionDiastolica() %></div>
                                        <div class="small">Pulso: <%= ultimo.getPulso() %> BPM</div>
                                    </div>
                                <% } %>
                                <button class="btn btn-sm btn-link text-decoration-none p-0 mt-2" data-bs-toggle="collapse" data-bs-target="#s<%= u.getId() %>">Toma de Signos</button>
                            </td>

                            <td>
                                <% if(u.getServicios() != null && !u.getServicios().isEmpty()){ 
                                    for(Servicio serv : u.getServicios()){ 
                                %>
                                    <div class="badge bg-light text-dark border p-2 mb-1 w-100 text-start fw-normal">
                                        <i class="material-icons text-primary fs-6 align-middle">info</i> <%= serv.getTipo() %>
                                    </div>
                                <% } } %>
                            </td>

                            <td class="pe-4 text-center">
                                <div class="d-flex justify-content-center gap-2">
                                    <form action="solicitar-servicio" method="POST">
                                        <input type="hidden" name="usuarioId" value="<%= u.getId() %>">
                                        <input type="hidden" name="tipo" value="ALIMENTACION">
                                        <button type="submit" class="btn-action bg-warning text-white shadow-sm">
                                            <i class="material-icons">restaurant</i>Comida
                                        </button>
                                    </form>
                                    <form action="solicitar-servicio" method="POST">
                                        <input type="hidden" name="usuarioId" value="<%= u.getId() %>">
                                        <input type="hidden" name="tipo" value="MEDICO">
                                        <button type="submit" class="btn-action bg-danger text-white shadow-sm">
                                            <i class="material-icons">medical_services</i>S.O.S
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>

                        <tr class="collapse" id="m<%= u.getId() %>">
                            <td colspan="5" class="bg-white border-bottom p-4">
                                <form action="registrar-medicamento" method="POST" class="row g-3">
                                    <input type="hidden" name="usuarioId" value="<%= u.getId() %>">
                                    <div class="col-md-4"><input type="text" name="nombre" class="form-control" placeholder="Nombre Medicina" required></div>
                                    <div class="col-md-3"><input type="text" name="dosis" class="form-control" placeholder="Dosis"></div>
                                    <div class="col-md-3"><input type="text" name="frecuencia" class="form-control" placeholder="Frecuencia"></div>
                                    <div class="col-md-2"><button type="submit" class="btn btn-primary w-100">Guardar</button></div>
                                </form>
                            </td>
                        </tr>
                        <tr class="collapse" id="s<%= u.getId() %>">
                            <td colspan="5" class="bg-white border-bottom p-4">
                                <form action="registrar-signos" method="POST" class="row g-3">
                                    <input type="hidden" name="usuarioId" value="<%= u.getId() %>">
                                    <div class="col-md-3"><input type="number" name="sistolica" class="form-control" placeholder="Sistólica" required></div>
                                    <div class="col-md-3"><input type="number" name="diastolica" class="form-control" placeholder="Diastólica" required></div>
                                    <div class="col-md-3"><input type="number" name="pulso" class="form-control" placeholder="Pulso BPM" required></div>
                                    <div class="col-md-3"><button type="submit" class="btn btn-dark w-100">Registrar Toma</button></div>
                                </form>
                            </td>
                        </tr>
                        <% 
                                } 
                            } else { 
                        %>
                        <tr><td colspan="5" class="text-center p-5 text-muted">No hay registros de pacientes activos.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>