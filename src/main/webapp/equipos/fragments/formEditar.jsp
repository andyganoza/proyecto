<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="com.essalud.proyecto.beans.Equipo"%>
<%@ page import="java.util.List"%>

<%
String url = request.getContextPath() + "/";
Equipo equipo = (Equipo) request.getAttribute("equipo");
List<Tecnico> tecnicos = (List<Tecnico>) request.getAttribute("tecnicosActivos");

if (equipo == null) {
%>
    <div class="alert alert-danger">
        Error: no se pudo cargar el equipo para edición.
    </div>
<%
    return;
}
%>


<form action="<%=url%>EquiposController" method="POST" id="formEquipoEditar">

    <!-- OPERACIÓN CORRECTA -->
    <input type="hidden" name="op" value="modificar">
    <input type="hidden" name="id" value="<%= equipo.getIdEquipo() %>">

    <!-- CÓDIGO INVENTARIO -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-barcode me-1"></i> Código Inventario <span class="text-danger">*</span>
        </label>
        <input type="text" name="codInventario" required class="form-control"
               value="<%= equipo.getCodInventario() %>">
    </div>

    <!-- DESCRIPCIÓN -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-align-left me-1"></i> Descripción
        </label>
        <textarea name="descripcion" class="form-control" rows="2"><%= equipo.getDescripcion() %></textarea>
    </div>

    <!-- MARCA / MODELO / SERIE -->
    <div class="row g-2">
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-tag me-1"></i> Marca</label>
            <input type="text" name="marca" class="form-control"
                   value="<%= equipo.getMarca() %>">
        </div>
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-cogs me-1"></i> Modelo</label>
            <input type="text" name="modelo" class="form-control"
                   value="<%= equipo.getModelo() %>">
        </div>
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-hashtag me-1"></i> Serie</label>
            <input type="text" name="serie" class="form-control"
                   value="<%= equipo.getSerie() %>">
        </div>
    </div>

    <!-- TIPO / UBICACIÓN -->
    <div class="row g-2 mt-2">
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-laptop-code me-1"></i> Tipo</label>
            <input type="text" name="tipo" class="form-control"
                   value="<%= equipo.getTipo() %>">
        </div>
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-map-marker-alt me-1"></i> Ubicación</label>
            <input type="text" name="ubicacion" class="form-control"
                   value="<%= equipo.getUbicacion() %>">
        </div>
    </div>

    <!-- ESTADO / TÉCNICO -->
    <div class="row g-2 mt-2">
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-traffic-light me-1"></i> Estado</label>
            <select name="estado" class="form-select">

                <option value="OPERATIVO"
                    <%= "OPERATIVO".equalsIgnoreCase(equipo.getEstado()) ? "selected" : "" %>>
                    OPERATIVO
                </option>

                <option value="INOPERATIVO"
                    <%= "INOPERATIVO".equalsIgnoreCase(equipo.getEstado()) ? "selected" : "" %>>
                    INOPERATIVO
                </option>

                <option value="EN REPARACION"
                    <%= "EN REPARACION".equalsIgnoreCase(equipo.getEstado()) ? "selected" : "" %>>
                    EN REPARACIÓN
                </option>

            </select>
        </div>

        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-user-cog me-1"></i> Técnico (Activo)</label>
            <select name="tecnicoId" class="form-select">
                <option value="">-- Ninguno --</option>

                <%
                if (tecnicos != null) {
                    for (Tecnico t : tecnicos) {
                %>
                    <option value="<%= t.getIdTecnico() %>"
                        <%= (equipo.getTecnicoId() != null &&
                             equipo.getTecnicoId().equals(t.getIdTecnico()))
                             ? "selected" : "" %>>
                        <%= t.getNombreCompleto() %> (<%= t.getCodigoTecnico() %>)
                    </option>
                <%
                    }
                }
                %>

            </select>
        </div>
    </div>

    <!-- BOTONES -->
    <div class="mt-3 text-end">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
            <i class="fas fa-times"></i> Cancelar
        </button>
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save"></i> Guardar cambios
        </button>
    </div>
</form>
