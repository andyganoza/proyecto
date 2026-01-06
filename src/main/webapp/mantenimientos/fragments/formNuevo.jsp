<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Mantenimiento"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="java.util.List"%>

<%
String url = request.getContextPath() + "/";
Mantenimiento mantenimiento = (Mantenimiento) request.getAttribute("mantenimiento");
if (mantenimiento == null) mantenimiento = new Mantenimiento();
List<Tecnico> tecnicos = (List<Tecnico>) request.getAttribute("tecnicosActivos");
boolean esNuevo = (mantenimiento.getIdMantenimiento() == 0);
%>

<form action="<%=url%>MantenimientosController" method="POST" id="formMantenimiento">
    <input type="hidden" name="op" value="<%= esNuevo ? "insertar" : "modificar" %>">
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

    <!-- TÉCNICO (Activo) -->
    <div class="mb-3">
        <label class="form-label"><i class="fas fa-user-cog me-1"></i> Técnico Asignado (Opcional)</label>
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

    <!-- Nota informativa para nuevo registro -->
    <% if (esNuevo) { %>
    <div class="alert alert-info">
        <i class="fas fa-info-circle"></i> 
        La incidencia se registrará con estado <strong>PENDIENTE</strong> por defecto.
    </div>
    <% } %>

    <!-- BOTONES -->
    <div class="mt-3 text-end">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times"></i> Cancelar
        </button>
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save"></i> Guardar
        </button>
    </div>
</form>