<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>

<%
Tecnico tecnico = (Tecnico) request.getAttribute("tecnico");
if (tecnico == null) tecnico = new Tecnico();

boolean esEditar = tecnico.getIdTecnico() > 0;
String operacion = esEditar ? "modificarAjax" : "insertarAjax";

String urlAction = request.getContextPath() + "/TecnicosController?op=" + operacion;
%>

<div class="container">
    <h4 class="mb-3"><%= esEditar ? "Editar Técnico" : "Registrar Técnico" %></h4>

    <form id="formNuevoTecnico" method="POST" action="<%= urlAction %>">

        <input type="hidden" name="id" value="<%= tecnico.getIdTecnico() %>">

        <div class="row">
    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-id-card"></i> Código Técnico <span class="text-danger">*</span>
        </label>
        <input type="text" name="codigo" class="form-control"
               value="<%= tecnico.getCodigoTecnico() != null ? tecnico.getCodigoTecnico() : "" %>"
               placeholder="Ej: TEC001" required>
    </div>

    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-address-card"></i> DNI <span class="text-danger">*</span>
        </label>
        <input type="text" name="dni" class="form-control"
               value="<%= tecnico.getDni() != null ? tecnico.getDni() : "" %>"
               required maxlength="8" pattern="[0-9]{8}" placeholder="Ej: 12345678">
    </div>
</div>

<div class="row">
    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-user"></i> Nombre de Pila <span class="text-danger">*</span>
        </label>
        <input type="text" name="nombrePila" class="form-control"
               value="<%= tecnico.getNombrePila() != null ? tecnico.getNombrePila() : "" %>"
               required placeholder="Ej: Juan">
    </div>

    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-user-check"></i> Nombre Completo <span class="text-danger">*</span>
        </label>
        <input type="text" name="nombreCompleto" class="form-control"
               value="<%= tecnico.getNombreCompleto() != null ? tecnico.getNombreCompleto() : "" %>"
               required placeholder="Ej: Juan Pérez Pérez">
    </div>
</div>

<div class="row">
    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-tools"></i> Especialidad
        </label>
        <input type="text" name="especialidad" class="form-control"
               value="<%= tecnico.getEspecialidad() != null ? tecnico.getEspecialidad() : "" %>"
               placeholder="Ej: Electricista">
    </div>

    <div class="col-md-6 mb-3">
        <label class="form-label">
            <i class="fas fa-phone"></i> Teléfono <span class="text-danger">*</span>
        </label>
        <input type="text" name="telefono" class="form-control"
               value="<%= tecnico.getTelefono() != null ? tecnico.getTelefono() : "" %>"
               required maxlength="9" pattern="[0-9]{9}" placeholder="Ej: 987654321">
    </div>
</div>

<div class="mb-3">
    <label class="form-label">
        <i class="fas fa-envelope"></i> Email <span class="text-danger">*</span>
    </label>
    <input type="email" name="email" class="form-control"
           value="<%= tecnico.getEmail() != null ? tecnico.getEmail() : "" %>"
           required placeholder="ejemplo@correo.com">
</div>

<div class="mb-3">
    <label class="form-label">
        <i class="fas fa-traffic-light"></i> Estado <span class="text-danger">*</span>
    </label>
    <select name="estado" class="form-control" required>
        <option value="ACTIVO" <%= "ACTIVO".equals(tecnico.getEstado()) ? "selected" : "" %>>ACTIVO</option>
        <option value="EN CAPACITACION" <%= "EN CAPACITACION".equals(tecnico.getEstado()) ? "selected" : "" %>>EN CAPACITACIÓN</option>
        <option value="INACTIVO" <%= "INACTIVO".equals(tecnico.getEstado()) ? "selected" : "" %>>INACTIVO</option>
    </select>
</div>


        <button type="submit" class="btn btn-primary w-100"><i class="fas fa-save"></i>
            <%= esEditar ? "Actualizar Tecnico" : "Registrar Tecnico" %>
        </button>
    </form>

    <div id="mensajeForm" class="alert mt-3 d-none"></div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(function() {
    $("#formNuevoTecnico").submit(function(e) {
        e.preventDefault();

        const form = $(this);
        const url = form.attr("action");
        const data = form.serialize();

        $.ajax({
            url: url,
            type: "POST",
            data: data,
            success: function(response) {
                if (typeof response === "string") {
                    try { response = JSON.parse(response); } 
                    catch (err) { alert("Error: JSON inválido"); return; }
                }

                const msg = $("#mensajeForm");
                msg.removeClass("d-none alert-success alert-danger");

                if (response.success) {
                    msg.addClass("alert-success").text(response.mensaje);
                    setTimeout(() => location.reload(), 1200);
                } else {
                    msg.addClass("alert-danger").text(response.mensaje);
                }
            },
            error: function(xhr, status, error) {
                alert("Error AJAX: " + error);
            }
        });
    });
});
</script>
