<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SeniorCare - Gestión de Cuidado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .main-card {
            border: none;
            border-radius: 20px;
            transition: transform 0.3s;
        }
        .main-card:hover {
            transform: translateY(-5px);
        }
        .btn-custom {
            padding: 15px 30px;
            font-size: 1.2rem;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card main-card shadow-lg p-5 text-center">
                    
                    <div class="mb-4">
                        <span class="material-icons text-primary" style="font-size: 80px;">volunteer_activism</span>
                    </div>

                    <h1 class="display-5 fw-bold text-dark mb-3">SeniorCare</h1>
                    <p class="text-muted mb-5">
                        Sistema integral para el bienestar y monitoreo de adultos mayores. 
                        Diseñado para la seguridad y tranquilidad de la familia.
                    </p>

                    <div class="d-grid gap-3">
                        <a href="registro.jsp" class="btn btn-primary btn-custom shadow">
                            <span class="material-icons">person_add</span>
                            Registrar Nuevo Usuario
                        </a>

                        <a href="test-usuario" class="btn btn-outline-success btn-custom">
                            <span class="material-icons">sync_alt</span>
                            Verificar Conexión J2EE
                        </a>
                        <a href="usuarios.jsp" class="btn btn-outline-success btn-custom">
   							 <span class="material-icons">list_alt</span>
    						Ver Lista de Usuarios
						</a>
                    </div>

                    <div class="mt-5 text-muted small">
                        <p>Proyecto J2EE + JPA v3.1 | Java 21</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>