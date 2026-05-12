<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SeniorCare - Registro de Usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            background-color: #f4f7f6;
            font-family: 'Inter', sans-serif;
            color: #2d3436;
        }
        .registration-card {
            border: none;
            border-radius: 20px;
            background: #ffffff;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
        }
        .form-label {
            font-weight: 600;
            color: #636e72;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .form-control {
            padding: 12px 15px;
            border-radius: 10px;
            border: 2px solid #edf2f7;
            transition: all 0.3s;
        }
        .form-control:focus {
            border-color: #3498db;
            box-shadow: none;
        }
        .btn-register {
            padding: 14px;
            font-weight: 600;
            border-radius: 12px;
            font-size: 1.1rem;
            background: #2c3e50;
            border: none;
            transition: background 0.3s;
        }
        .btn-register:hover {
            background: #34495e;
        }
        .brand-logo {
            color: #2c3e50;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 10px;
        }
    </style>
</head>
<body>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                
                <div class="mb-4 d-flex justify-content-between align-items-center">
                    <a href="index.jsp" class="brand-logo">
                        <span class="material-icons text-primary">health_and_safety</span>
                        <span class="fs-4 fw-bold">SeniorCare</span>
                    </a>
                    <a href="usuarios.jsp" class="btn btn-sm btn-outline-secondary rounded-pill px-3">
                        Cancelar
                    </a>
                </div>

                <div class="card registration-card p-4 p-md-5">
                    <div class="text-center mb-5">
                        <h2 class="fw-bold">Alta de Nuevo Usuario</h2>
                        <p class="text-muted">Complete los datos del adulto mayor para iniciar el monitoreo.</p>
                    </div>

                    <form action="registrar-usuario" method="POST">
                        
                        <div class="row">
                            <div class="col-12 mb-3">
                                <label class="form-label">
                                    <span class="material-icons fs-5 text-primary">badge</span>
                                    Nombre Completo
                                </label>
                                <input type="text" name="nombre" class="form-control" placeholder="Ej: Elena Rodríguez" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <span class="material-icons fs-5 text-primary">alternate_email</span>
                                    Nombre de Usuario
                                </label>
                                <input type="text" name="username" class="form-control" placeholder="elena_rod" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <span class="material-icons fs-5 text-primary">lock</span>
                                    Contraseña
                                </label>
                                <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                            </div>

                            <div class="col-12 mb-4">
                                <label class="form-label">
                                    <span class="material-icons fs-5 text-danger">contact_emergency</span>
                                    Contacto de Emergencia
                                </label>
                                <input type="tel" name="telefono" class="form-control" placeholder="+56 9 XXXX XXXX" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary btn-register w-100 shadow-sm">
                            Finalizar Registro
                        </button>
                    </form>

                    <div class="mt-4 p-3 bg-light rounded-3">
                        <div class="d-flex gap-3 align-items-start">
                            <span class="material-icons text-warning">info</span>
                            <small class="text-muted">
                                Al registrar al usuario, se habilitará automáticamente el panel de monitoreo de signos vitales y la gestión de asistencia médica.
                            </small>
                        </div>
                    </div>
                </div>

                <div class="text-center mt-4 text-muted small">
                    &copy; 2026 SeniorCare Technology. Todos los derechos reservados.
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>