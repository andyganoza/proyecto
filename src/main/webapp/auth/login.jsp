<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<%
String url = request.getContextPath() + "/";
%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Iniciar Sesión - Sistema Mantenimiento Informático</title>

<!-- Bootstrap y Font Awesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* Fondo con degradado + imagen */
body {
    background: 
        linear-gradient(135deg, rgba(0, 92, 151, 0.85) 0%, rgba(0, 173, 239, 0.85) 100%),
        url('<%=request.getContextPath()%>/assets/img/fondo-essalud.jpg') no-repeat center center fixed;
    background-size: cover;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: 'Segoe UI', sans-serif;
}

/* Contenedor principal */
.login-container {
    max-width: 450px;
    width: 100%;
    padding: 20px;
}

/* Card de login */
.login-card {
    background: rgba(255, 255, 255, 0.98);
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
    overflow: hidden;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.login-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
}

/* Cabecera */
.login-header {
    background: linear-gradient(135deg, #0d6efd 0%, #084298 100%);
    color: white;
    padding: 30px;
    text-align: center;
}
.login-header i {
    font-size: 3rem;
    margin-bottom: 10px;
}

/* Cuerpo del login */
.login-body {
    padding: 40px;
}
.form-control:focus {
    border-color: #0d6efd;
    box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.25);
}

/* Botón de login */
.btn-login {
    background: linear-gradient(135deg, #0d6efd 0%, #084298 100%);
    border: none;
    padding: 12px;
    font-weight: 600;
    transition: all 0.3s ease;
}
.btn-login:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(13, 110, 253, 0.4);
}

/* Inputs con icono */
.input-group-text {
    background-color: #f8f9fa;
    border-right: none;
}
.form-control {
    border-left: none;
}

/* Mensajes de información */
.text-small {
    font-size: 0.9rem;
}
</style>
</head>
<body>

<div class="login-container">
    <div class="login-card">
        <div class="login-header">
            <i class="fas fa-laptop-code" aria-hidden="true"></i>
            <h3 class="mb-0">Sistema Mantenimiento Informático</h3>
            <p class="mb-0 mt-2">Ingreso al sistema</p>
        </div>

        <div class="login-body">
            <!-- Mensaje de error -->
            <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
            %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle" aria-hidden="true"></i> <%=error%>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
            </div>
            <% } %>

            <!-- Formulario -->
            <form action="<%=url%>LoginController" method="POST" id="formLogin" autocomplete="off">
                <input type="hidden" name="accion" value="login">

                <div class="mb-3">
                    <label for="usuario" class="form-label">
                        <i class="fas fa-user" aria-hidden="true"></i> Usuario
                    </label>
                    <div class="input-group">
                        <span class="input-group-text" aria-label="Icono usuario">
                            <i class="fas fa-user"></i>
                        </span>
                        <input type="text" class="form-control" name="usuario" id="usuario" 
                            placeholder="Ingrese su usuario" required autofocus>
                    </div>
                </div>

                <div class="mb-4">
                    <label for="password" class="form-label">
                        <i class="fas fa-lock" aria-hidden="true"></i> Contraseña
                    </label>
                    <div class="input-group">
                        <span class="input-group-text" aria-label="Icono contraseña">
                            <i class="fas fa-lock"></i>
                        </span>
                        <input type="password" class="form-control" name="password" id="password" 
                            placeholder="Ingrese su contraseña" required>
                        <button class="btn btn-outline-secondary" type="button" id="togglePassword" aria-label="Mostrar/Ocultar contraseña">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-login">
                        <i class="fas fa-sign-in-alt"></i> Iniciar Sesión
                    </button>
                </div>
            </form>

            <!-- Información de prueba -->
            <div class="mt-4 text-center text-small">
                <small class="text-muted">
                    <i class="fas fa-info-circle" aria-hidden="true"></i> 
                    Admin: <strong>admin</strong> | Contraseña: <strong>admin123</strong><br>

                </small>
            </div>
        </div>
    </div>

    <div class="text-center mt-3 text-white text-small">
        <small>&copy; 2025 EsSalud - Sistema de Mantenimiento de Equipos Informáticos</small>
    </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script>
// Mostrar/ocultar contraseña
document.getElementById('togglePassword').addEventListener('click', function() {
    const passwordInput = document.getElementById('password');
    const icon = this.querySelector('i');
    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        icon.classList.replace('fa-eye', 'fa-eye-slash');
    } else {
        passwordInput.type = 'password';
        icon.classList.replace('fa-eye-slash', 'fa-eye');
    }
});

// Efecto al enviar el formulario
document.getElementById('formLogin').addEventListener('submit', function() {
    const btn = this.querySelector('button[type="submit"]');
    btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Iniciando sesión...';
    btn.disabled = true;
});
</script>

</body>
</html>
