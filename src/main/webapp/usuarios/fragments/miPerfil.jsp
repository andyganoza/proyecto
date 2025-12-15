<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Usuario" %>

<%
String contextPath = request.getContextPath();
Usuario usuario = (Usuario) session.getAttribute("usuario");

if (usuario == null) {
    response.sendRedirect(contextPath + "/LoginController");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mi Perfil</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: 
        linear-gradient(135deg, rgba(0, 92, 151, 0.85) 0%, rgba(0, 173, 239, 0.85) 100%),
        url('<%=request.getContextPath()%>/assets/img/fondo-essalud.jpg')}
.profile-card {
    max-width: 600px;
    margin: 40px auto;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}
.profile-header {
    text-align: center;
}
.profile-header i {
    font-size: 5rem;
    color: #0d6efd;
    margin-bottom: 10px;
}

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
<!-- Bootstrap + FontAwesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

</head>

<body>

<!-- Navbar -->
<jsp:include page="/components/navbar.jsp" />

<div class="container">
    <div class="profile-card bg-white">

        <div class="profile-header">
            <i class="fas fa-user-circle"></i>
            <h3><%= usuario.getNombreCompleto() %></h3>
            <span class="badge bg-primary"><%= usuario.getRol() %></span>
        </div>

        <hr>

        <h5>Información Personal</h5>

        <div class="mt-3">
            <p><strong>ID:</strong> <%= usuario.getIdUsuario() %></p>
            <p><strong>Correo:</strong> <%= usuario.getEmail() %></p>
            <p><strong>Nombre:</strong> <%= usuario.getNombreUsuario() %></p>
            <p><strong>Nombre Completo:</strong> <%= usuario.getNombreCompleto() %></p>
        </div>

    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
