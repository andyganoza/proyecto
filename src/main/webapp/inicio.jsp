<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Usuario" %>
<!DOCTYPE html>
<html>
<head>
<%
String url = request.getContextPath() + "/";
String nombreCompleto = (String) session.getAttribute("nombreCompleto");
String rol = (String) session.getAttribute("rol");
%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
    crossorigin="anonymous">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Inicio - Sistema de Informática</title>
<style>
.hero-section {
    background: linear-gradient(135deg, #005C97 0%, #00ADEF 100%);
    background-size: 400% 400%;
    animation: moveGradient 5s ease infinite;
    color: white;
    padding: 60px 0;
    margin-bottom: 40px;
    position: relative;
    overflow: hidden;
}

@keyframes moveGradient {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

.hero-section h1 {
    font-weight: 700;
    position: relative;
    display: inline-block;
    background: linear-gradient(90deg, #ffffff, #d0f7ff, #ffffff);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: shimmer 3s infinite;
}

@keyframes shimmer {
    0% { background-position: -100%; }
    100% { background-position: 200%; }
}

.hero-admin {
    border-bottom: 6px solid #0d6efd;
}

.hero-user {
    border-bottom: 6px solid #20c997;
}


.hero-section h1::after {
    content: "";
    position: absolute;
    top: 0; left: 0; right: 0; bottom: 0;
    background: radial-gradient(circle, rgba(255,255,255,0.25) 0%, transparent 70%);
    opacity: 0.6;
    pointer-events: none;
    animation: glow 3s ease-in-out infinite alternate;
}

@keyframes glow {
    from { opacity: 0.3; transform: scale(1); }
    to { opacity: 0.7; transform: scale(1.1); }
}

.card-module {
    border: none;
    border-radius: 15px;
    box-shadow: 0 4px 6px rgba(0,0,0,.1);
    transition: all 0.3s ease;
    height: 100%;
    background: linear-gradient(135deg, #ffffff 0%, #f7f7f7 100%);
}

.card-module:hover {
    transform: translateY(-7px) scale(1.03);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    background: linear-gradient(135deg, #a8ff78 0%, #78ffd6 100%);
}

.card-module .card-body {
    padding: 30px;
    text-align: center;
}

.card-module i {
    font-size: 3rem;
    margin-bottom: 20px;
    transition: color 0.3s, text-shadow 0.3s;
}

.card-module:hover .card-body i {
    color: #00e676;
    text-shadow: 0 0 10px rgba(0, 230, 118, 0.6);
}

.module-equipos { color: #4caf50; }
.module-mantenimientos { color: #455A64; }
.module-tecnicos { color: #2ecc71; }
.module-usuarios { color: #2196f3; }
.module-reportes { color: #ff9800; }
</style>
</head>
<body>

<!-- Navbar -->
<jsp:include page="/components/navbar.jsp" />

<!-- Hero Section -->
<div class="hero-section <%= "ADMIN".equals(rol) ? "hero-admin" : "hero-user" %>">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1 class="display-4 mb-3">
                    <i class="fas fa-hand-sparkles"></i> 
                    ¡Bienvenido, <%=nombreCompleto%>!
                </h1>
                <p class="lead">
                    Sistema de Gestión de Informática - Administra equipos, técnicos, usuarios y más
                </p>
            </div>
            <div class="col-md-4 text-end">
                <i class="fas fa-book-reader" style="font-size: 8rem; opacity: 0.3;"></i>
            </div>
        </div>
    </div>
</div>


<!-- Módulos del Sistema -->
<div class="container mb-5">
<!-- Mensaje según el rol -->
<div class="alert 
    <%= "ADMIN".equals(rol) ? "alert-primary" : "alert-info" %> 
    shadow-sm" 
role="alert">
    
    <% if("ADMIN".equals(rol)) { %>
        <i class="fas fa-user-shield"></i>
        Estás ingresando como <strong>Administrador</strong>. 
        Tienes acceso completo al sistema.
    <% } else { %>
        <i class="fas fa-user"></i>
        Estás ingresando como <strong>Usuario</strong>. 
        Algunos módulos estarán ocultos.
    <% } %>
</div>

    <h2 class="mb-4">
        <i class="fas fa-th-large"></i> Módulos del Sistema
    </h2>
    
<div class="row g-4">

    <!-- Módulo Equipos -->
    <div class="col-md-6 col-lg-3">
        <a href="<%=url%>EquiposController?op=listar" class="text-decoration-none">
            <div class="card card-module">
                <div class="card-body">
                    <i class="fas fa-desktop module-equipos"></i>
                    <h5 class="card-title">Equipos</h5>
                    <p class="card-text text-muted">
                        Gestiona los equipos del sistema que están a poder de Técnico y/o taller
                    </p>
                </div>
            </div>
        </a>
    </div>
    
        <!-- Módulo Mantenimiento -->
    <div class="col-md-6 col-lg-3">
        <a href="<%=url%>MantenimientosController?op=listar" class="text-decoration-none">
            <div class="card card-module">
                <div class="card-body">
                    <i class="fas fa-tools module-mantenimientos"></i>
                    <h5 class="card-title">Mantenimientos</h5>
                    <p class="card-text text-muted">
                        Gestiona los mantenimientos e incidencias ocurridas a equipos
                    </p>
                </div>
            </div>
        </a>
    </div>



    <% if ("ADMIN".equals(rol)) { %>
        <!-- Módulo Técnicos -->
    <div class="col-md-6 col-lg-3">
        <a href="<%=url%>TecnicosController?op=listar" class="text-decoration-none">
            <div class="card card-module">
                <div class="card-body">
                    <i class="fas fa-user-cog module-tecnicos"></i>
                    <h5 class="card-title">Técnicos</h5>
                    <p class="card-text text-muted">
                        Administra la información de los técnicos encargados de los mantenimientos
                    </p>
                </div>
            </div>
        </a>
    </div>
    <!-- Módulo Usuarios (solo admin) -->
    <div class="col-md-6 col-lg-3">
        <a href="<%=url%>UsuariosController?op=listar" class="text-decoration-none">
            <div class="card card-module">
                <div class="card-body">
                    <i class="fas fa-user-shield module-usuarios"></i>
                    <h5 class="card-title">Usuarios</h5>
                    <p class="card-text text-muted">
                        Gestiona usuarios del sistema que tienen acceso a este mismo
                    </p>
                </div>
            </div>
        </a>
    </div>

<!-- Módulo Reportes (solo admin) -->
        <div class="col-md-6 col-lg-3">
            <a href="reporte.jsp" class="text-decoration-none">
                <div class="card card-module">
                    <div class="card-body">
                        <i class="fas fa-chart-bar module-reportes"></i>
                        <h5 class="card-title">Reportes</h5>
                        <p class="card-text text-muted">
                            Visualiza estadísticas
                        </p>
                    </div>
                </div>
            </a>
        </div>    <% } %>

<% if(!"ADMIN".equals(rol)) { %>
<div class="col-12">
    <div class="alert alert-warning shadow-sm">
        <i class="fas fa-lock"></i>
        Algunos módulos están deshabilitados para tu rol. 
        Contacta a un administrador para más permisos.
    </div>
</div>
<% } %>

</div>
</div>

<!-- Información rápida -->
<div class="container mb-5">
    <div class="row">
        <div class="col-md-12">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">
                        <i class="fas fa-info-circle text-primary"></i> Información del Sistema
                    </h5>
                    <div class="row mt-3">
                        <div class="col-md-4">
                            <p><strong>Usuario:</strong> <%=session.getAttribute("nombreUsuario")%></p>
                            <p><strong>Rol:</strong> 
                                <span class="badge bg-primary"><%=rol%></span>
                            </p>
                        </div>
                        <div class="col-md-4">
                            <p><strong>Versión:</strong> 1.0.0</p>
                            <p><strong>Estado:</strong> 
                                <span class="badge bg-success">Activo</span>
                            </p>
                        </div>
                        <div class="col-md-4">
                            <p><strong>Base de Datos:</strong> MySQL</p>
                            <p><strong>Conexión:</strong> 
                                <span class="badge bg-success">
                                    <i class="fas fa-check"></i> Conectado
                                </span>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


<!-- Footer -->
<footer class="bg-light py-4 mt-5">
    <div class="container text-center">
        <p class="text-muted mb-0">
            <i class="fas fa-book-reader"></i> Sistema de Informática &copy; 2025 - 
            Todos los derechos reservados
        </p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>

</body>
</html>
