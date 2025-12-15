<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Usuario" %>

<%
    // Verificamos si el usuario está logueado
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");

    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Mi Perfil</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
    .profile-card {
        max-width: 600px;
        margin: 40px auto;
    }
</style>

</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow profile-card">
        <div class="card-header bg-primary text-white text-center">
            <h4><i class="fas fa-user-circle"></i> Mi Perfil</h4>
        </div>

        <div class="card-body">

            <!-- nombre completo -->
            <div class="mb-3">
                <label class="form-label"><i class="fas fa-user"></i> Nombre completo</label>
                <input type="text" class="form-control" value="<%= usuario.getNombreCompleto() %>" readonly>
            </div>

            <!-- usuario -->
            <div class="mb-3">
                <label class="form-label"><i class="fas fa-id-badge"></i> Usuario</label>
                <input type="text" class="form-control" value="<%= usuario.getNombreUsuario() %>" readonly>
            </div>

            <!-- email -->
            <div class="mb-3">
                <label class="form-label"><i class="fas fa-envelope"></i> Email</label>
                <input type="email" class="form-control" value="<%= usuario.getEmail() %>" readonly>
            </div>

            <!-- rol -->
            <div class="mb-3">
                <label class="form-label"><i class="fas fa-user-shield"></i> Rol</label>
                <input type="text" class="form-control" value="<%= usuario.getRol() %>" readonly>
            </div>

            <!-- estado -->
            <div class="mb-3">
                <label class="form-label"><i class="fas fa-toggle-on"></i> Estado</label>
                <input type="text" class="form-control" value="<%= usuario.getEstado() %>" readonly>
            </div>

            <hr>

            <div class="text-center">
                <a href="inicio.jsp" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Volver
                </a>
                <a href="cambiarPassword.jsp" class="btn btn-primary">
                    <i class="fas fa-key"></i> Cambiar contraseña
                </a>
            </div>

        </div>
    </div>

</div>

</body>
</html>
