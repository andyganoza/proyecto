<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="java.util.List"%>
<%@ page import="com.essalud.proyecto.beans.Mantenimiento"%>
<%
    String url = request.getContextPath() + "/";
    List<Tecnico> tecnicos = (List<Tecnico>) request.getAttribute("tecnicosActivos");
    Mantenimiento m = (Mantenimiento) request.getAttribute("mantenimiento");
    if (m == null) m = new Mantenimiento();
%>

<form id="formMantNuevo" action="<%=url%>MantenimientosController" method="POST">
    <input type="hidden" name="op" value="insertar">
    <div class="mb-3">
        <label class="form-label">Código incidencia *</label>
        <input type="text" name="codigoIncidencia" class="form-control" required maxlength="50" value="<%= m.getCodigoIncidencia() != null ? m.getCodigoIncidencia() : "" %>">
    </div>

    <div class="mb-3">
        <label class="form-label">Título *</label>
        <input type="text" name="titulo" class="form-control" required maxlength="200" value="<%= m.getTitulo() != null ? m.getTitulo() : "" %>">
    </div>

    <div class="mb-3">
        <label class="form-label">Descripción problema *</label>
        <textarea name="descripcionProblema" class="form-control" rows="4" required><%= m.getDescripcionProblema() != null ? m.getDescripcionProblema() : "" %></textarea>
    </div>

    <div class="row g-2">
        <div class="col-md-4 mb-2">
            <label>Tipo</label>
            <input type="text" name="tipoIncidencia" class="form-control" value="<%= m.getTipoIncidencia() != null ? m.getTipoIncidencia() : "" %>">
        </div>
        <div class="col-md-4 mb-2">
            <label>Prioridad</label>
            <select name="prioridad" class="form-select">
                <option value="ALTA">ALTA</option>
                <option value="MEDIA" selected>MEDIA</option>
                <option value="BAJA">BAJA</option>
            </select>
        </div>
        <div class="col-md-4 mb-2">
            <label>Estado</label>
            <select name="estado" class="form-select">
                <option value="PENDIENTE" selected>PENDIENTE</option>
                <option value="EN_PROCESO">EN_PROCESO</option>
                <option value="RESUELTO">RESUELTO</option>
                <option value="CERRADO">CERRADO</option>
            </select>
        </div>
    </div>

    <div class="mb-3 mt-2">
        <label>Técnico (Activo)</label>
        <select name="tecnicoId" class="form-select">
            <option value="">-- Sin asignar --</option>
            <% if (tecnicos != null) {
                for (Tecnico t : tecnicos) {
            %>
            <option value="<%= t.getIdTecnico() %>"><%= t.getNombreCompleto() %> (<%= t.getCodigoTecnico() %>)</option>
            <%  }
            } %>
        </select>
    </div>

    <div class="mt-3 text-end">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Guardar</button>
    </div>
</form>

<script>
document.querySelector('#formMantNuevo').addEventListener('submit', function(e){
    // handled by parent modal's intercept
});
</script>
