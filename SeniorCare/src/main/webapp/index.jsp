<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SeniorCare - Bienvenido</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #2c3e50;
            --accent-color: #3498db;
            --success-soft: #2ecc71;
        }
        body {
            background-color: #f0f4f8;
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .hero-card {
            border: none;
            border-radius: 24px;
            background: #ffffff;
            overflow: hidden;
        }
        .header-accent {
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            padding: 40px;
            color: white;
        }
        .btn-panel {
            padding: 20px;
            border-radius: 16px;
            transition: all 0.3s ease;
            border: 2px solid #edf2f7;
            text-align: left;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 15px;
            background: white;
        }
        .btn-panel:hover {
            transform: translateY(-3px);
            border-color: var(--accent-color);
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
        }
        .icon-box {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .status-dot {
            height: 10px;
            width: 10px;
            background-color: var(--success-soft);
            border-radius: 50%;
            display: inline-block;
            margin-right: 5px;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="card hero-card shadow-2xl">
                    <div class="row g-0">
                        <div class="col-md-5 header-accent d-flex flex-column justify-content-center align-items-center text-center">
                            <span class="material-icons mb-3" style="font-size: 100px;">health_and_safety</span>
                            <h1 class="fw-bold mb-2">SeniorCare</h1>
                            <p class="opacity-75">Cuidado inteligente para una vida independiente.</p>
                            <div class="mt-4 badge bg-white text-dark p-2 px-3 rounded-pill">
                                <span class="status-dot"></span> Sistema Activo
                            </div>
                        </div>

                        <div class="col-md-7 p-5">
                            <h3 class="text-dark fw-bold mb-4">Acceso al Panel de Control</h3>
                            
                            <div class="row g-3">
                                <div class="col-12">
                                    <a href="usuarios.jsp" class="btn-panel">
                                        <div class="icon-box bg-primary bg-opacity-10 text-primary">
                                            <span class="material-icons">monitor_heart</span>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark fs-5">Monitoreo de Usuarios</div>
                                            <div class="text-muted small">Ver salud, signos vitales y alarmas.</div>
                                        </div>
                                    </a>
                                </div>

                                <div class="col-12">
                                    <a href="registro.jsp" class="btn-panel">
                                        <div class="icon-box bg-success bg-opacity-10 text-success">
                                            <span class="material-icons">person_add_alt_1</span>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark fs-5">Ingreso de Pacientes</div>
                                            <div class="text-muted small">Registrar nuevos adultos mayores al sistema.</div>
                                        </div>
                                    </a>
                                </div>

                                <div class="col-12">
                                    <a href="test-usuario" class="btn-panel">
                                        <div class="icon-box bg-secondary bg-opacity-10 text-secondary">
                                            <span class="material-icons">dns</span>
                                        </div>
                                        <div>
                                            <div class="fw-bold text-dark fs-5">Estado del Servidor</div>
                                            <div class="text-muted small">Verificar persistencia JPA y conexión MySQL.</div>
                                        </div>
                                    </a>
                                </div>
                            </div>

                            <div class="mt-5 pt-4 border-top d-flex justify-content-between align-items-center">
                                <div class="text-muted small">
                                    <strong>SeniorCare Platform</strong><br>
                                    J2EE Compliance 2026
                                </div>
                                <img src="https://img.icons8.com/color/48/000000/shield.png" width="30" alt="Secure">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>