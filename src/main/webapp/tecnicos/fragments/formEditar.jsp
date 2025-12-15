<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="java.text.SimpleDateFormat"%>

<%
String url = request.getContextPath() + "/TecnicosController";
Tecnico tecnico = (Tecnico) request.getAttribute("tecnico");
if (tecnico == null) tecnico = new Tecnico();

String fechaFormateada = "";
if (tecnico.getFechaRegistro() != null) {
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    fechaFormateada = sdf.format(tecnico.getFechaRegistro());
}
%>

<form id="formEditarTecnico" method="POST" action="<%= url %>">
    <input type="hidden" name="op" value="modificarAjax">
    <input type="hidden" name="id" value="<%= tecnico.getIdTecnico() %>">

    <div class="mb-3">
        <label>Código Técnico <span class="text-danger"> * </span></label>
        <input type="text" name="codigo" class="form-control" 
               value="<%= tecnico.getCodigoTecnico() != null ? tecnico.getCodigoTecnico() : "" %>" 
               required>
    </div>

    <div class="mb-3">
        <label>Nombre de Pila <span class="text-danger"> * </span></label>
        <input type="text" name="nombrePila" class="form-control" 
               value="<%= tecnico.getNombrePila() != null ? tecnico.getNombrePila() : "" %>" 
               required>
    </div>

    <div class="mb-3">
        <label>Nombre Completo <span class="text-danger"> * </span></label>
        <input type="text" name="nombreCompleto" class="form-control" 
               value="<%= tecnico.getNombreCompleto() != null ? tecnico.getNombreCompleto() : "" %>" 
               required>
    </div>

    <div class="mb-3">
        <label>Especialidad</label>
        <input type="text" name="especialidad" class="form-control" 
               value="<%= tecnico.getEspecialidad() != null ? tecnico.getEspecialidad() : "" %>">
    </div>

    <div class="mb-3">
        <label>Teléfono <span class="text-danger"> * </span></label>
        <input type="text" name="telefono" class="form-control" 
               value="<%= tecnico.getTelefono() != null ? tecnico.getTelefono() : "" %>" 
               required maxlength="9" pattern="[0-9]{9}">
    </div>

    <div class="mb-3">
        <label>Email <span class="text-danger"> * </span></label>
        <input type="email" name="email" class="form-control" 
               value="<%= tecnico.getEmail() != null ? tecnico.getEmail() : "" %>" 
               required>
    </div>

    <div class="mb-3">
        <label>Estado <span class="text-danger"> * </span></label>
        <select name="estado" class="form-select" required>
            <option value="ACTIVO" <%= "ACTIVO".equals(tecnico.getEstado()) ? "selected" : "" %>>ACTIVO</option>
            <option value="EN CAPACITACION" <%= "EN CAPACITACION".equals(tecnico.getEstado()) ? "selected" : "" %>>EN CAPACITACIÓN</option>
            <option value="INACTIVO" <%= "INACTIVO".equals(tecnico.getEstado()) ? "selected" : "" %>>INACTIVO</option>
        </select>
    </div>

    <div class="mb-3">
        <label>Fecha Registro</label>
        <input type="text" class="form-control" value="<%= fechaFormateada %>" readonly>
    </div>

    <button type="submit" class="btn btn-warning w-100">Actualizar Técnico</button>
</form>
