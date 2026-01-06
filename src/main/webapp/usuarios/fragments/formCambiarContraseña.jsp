<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Usuario"%>

<%
String contextPath = request.getContextPath();
Usuario usuarioLogueado = (Usuario) session.getAttribute("usuario");

if (usuarioLogueado == null) {
    response.sendRedirect(contextPath + "/LoginController");
    return;
}

String mensaje = (String) request.getAttribute("mensaje");
String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cambiar Contraseña</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.container-box {
    max-width: 450px;
    margin-top: 60px;
}
</style>
</head>

<body>

<!-- Navbar -->
<jsp:include page="/components/navbar.jsp" />
<div class="container container-box">

    <div class="card shadow">
        <div class="card-header bg-primary text-white text-center">
            <h5><i class="fas fa-key"></i> Cambiar Contraseña</h5>
        </div>

        <div class="card-body">

            <% if (mensaje != null) { %>
                <div class="alert alert-success"><%=mensaje%></div>
            <% } %>

            <% if (error != null) { %>
                <div class="alert alert-danger"><%=error%></div>
            <% } %>

            <form action="<%=contextPath%>/UsuariosController?op=cambiarPassword" method="post">

                <input type="hidden" name="idUsuario" value="<%=usuarioLogueado.getIdUsuario()%>">

                <!-- Contraseña actual -->
                <div class="mb-3">
                    <label class="form-label">Contraseña actual</label>
                    <input type="password" name="passwordActual" class="form-control" required>
                </div>

                <!-- Nueva contraseña -->
                <div class="mb-3">
                    <label class="form-label">Nueva contraseña</label>
                    <input type="password" name="passwordNueva" class="form-control" minlength="6" required>
                </div>

                <!-- Repetir contraseña -->
                <div class="mb-3">
                    <label class="form-label">Confirmar nueva contraseña</label>
                    <input type="password" name="passwordRepetida" class="form-control" minlength="6" required>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Guardar Cambio
                    </button>
                </div>

            </form>

        </div>
    </div>

</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>

</body>
</html>
