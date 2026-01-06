<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Mantenimiento"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="java.util.List"%>

<%
String url = request.getContextPath() + "/";
Mantenimiento mantenimiento = (Mantenimiento) request.getAttribute("mantenimiento");
if (mantenimiento == null) mantenimiento = new Mantenimiento();
List<Tecnico> tecnicos = (List<Tecnico>) request.getAttribute("tecnicosActivos");
%>

<form action="<%=url%>MantenimientosController" method="POST" id="formMantenimientoEditar">
    <input type="hidden" name="op" value="modificar">
    <input type="hidden" name="id" value="<%= mantenimiento.getIdMantenimiento() %>">

    <!-- TIPO DE INCIDENCIA -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-exclamation-triangle me-1"></i> Tipo de Incidencia <span class="text-danger">*</span>
        </label>
        <select name="tipoIncidencia" class="form-select" required>
            <option value="">-- Seleccione --</option>
            <option value="SOFTWARE" <%= "SOFTWARE".equalsIgnoreCase(mantenimiento.getTipoIncidencia()) ? "selected" : "" %>>SOFTWARE</option>
            <option value="HARDWARE" <%= "HARDWARE".equalsIgnoreCase(mantenimiento.getTipoIncidencia()) ? "selected" : "" %>>HARDWARE</option>
        </select>
    </div>

    <!-- DESCRIPCIÓN -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-align-left me-1"></i> Descripción <span class="text-danger">*</span>
        </label>
        <textarea name="descripcion" class="form-control" rows="3" required 
                  placeholder="Describa detalladamente la incidencia..."><%= 
            mantenimiento.getDescripcion() != null ? mantenimiento.getDescripcion() : "" %></textarea>
    </div>

    <!-- UBICACIÓN -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-map-marker-alt me-1"></i> Ubicación (Oficina) <span class="text-danger">*</span>
        </label>
        <input type="text" name="ubicacion" class="form-control" required
               placeholder="Ej: Oficina de Sistemas, Piso 2"
               value="<%= mantenimiento.getUbicacion() != null ? mantenimiento.getUbicacion() : "" %>">
    </div>

    <!-- ESTADO / TÉCNICO -->
    <div class="row g-2">
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-traffic-light me-1"></i> Estado</label>
            <select name="estado" class="form-select">
                <option value="PENDIENTE" <%= "PENDIENTE".equalsIgnoreCase(mantenimiento.getEstado()) ? "selected" : "" %>>PENDIENTE</option>
                <option value="EN ATENCION" <%= "EN ATENCION".equalsIgnoreCase(mantenimiento.getEstado()) ? "selected" : "" %>>EN ATENCIÓN</option>
                <option value="FINALIZADO" <%= "FINALIZADO".equalsIgnoreCase(mantenimiento.getEstado()) ? "selected" : "" %>>FINALIZADO</option>
            </select>
        </div>

        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-user-cog me-1"></i> Técnico Asignado</label>
            <select name="tecnicoId" class="form-select">
                <option value="">-- Sin asignar --</option>

                <%
                if (tecnicos != null) {
                    Integer tecnicoActual = mantenimiento.getTecnicoId();
                    for (Tecnico t : tecnicos) {
                        String sel = (tecnicoActual != null && tecnicoActual == t.getIdTecnico()) ? "selected" : "";
                %>

                <option value="<%= t.getIdTecnico() %>" <%= sel %>>
                    <%= t.getNombreCompleto() %> (<%= t.getCodigoTecnico() %>)
                </option>

                <%  }
                } %>

            </select>
        </div>
    </div>

    <!-- Información de fechas (solo lectura) -->
    <div class="row g-2 mt-3">
        <div class="col-md-4">
            <label class="form-label text-muted"><i class="fas fa-calendar-plus me-1"></i> Fecha Registro</label>
            <input type="text" class="form-control" readonly 
                   value="<%= mantenimiento.getFechaRegistro() != null ? mantenimiento.getFechaRegistro().toString().substring(0, 16) : "N/A" %>">
        </div>
        <div class="col-md-4">
            <label class="form-label text-muted"><i class="fas fa-calendar-check me-1"></i> Fecha Atención</label>
            <input type="text" class="form-control" readonly 
                   value="<%= mantenimiento.getFechaAtencion() != null ? mantenimiento.getFechaAtencion().toString().substring(0, 16) : "N/A" %>">
        </div>
        <div class="col-md-4">
            <label class="form-label text-muted"><i class="fas fa-calendar-times me-1"></i> Fecha Finalización</label>
            <input type="text" class="form-control" readonly 
                   value="<%= mantenimiento.getFechaFinalizacion() != null ? mantenimiento.getFechaFinalizacion().toString().substring(0, 16) : "N/A" %>">
        </div>
    </div>

    <!-- BOTONES -->
    <div class="mt-3 text-end">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times"></i> Cancelar
        </button>
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save"></i> Guardar Cambios
        </button>
    </div>
</form>
