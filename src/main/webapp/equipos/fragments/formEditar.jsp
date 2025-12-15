<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>
<%@ page import="java.util.List"%>

<%
String url = request.getContextPath() + "/";
List<Tecnico> tecnicos = (List<Tecnico>) request.getAttribute("tecnicosActivos");
%>

<form action="<%=url%>EquiposController" method="POST" id="formEquipoNuevo">
    <input type="hidden" name="op" value="insertar">

    <!-- CÓDIGO INVENTARIO -->
    <div class="mb-3">
        <label class="form-label">
            <i class="fas fa-barcode me-1"></i> Código Inventario <span class="text-danger">*</span>
        </label>
        <input type="text" name="codInventario" required class="form-control">
    </div>

    <!-- DESCRIPCIÓN -->
    <div class="mb-3">
        <label class="form-label"><i class="fas fa-align-left me-1"></i> Descripción</label>
        <textarea name="descripcion" class="form-control" rows="2"></textarea>
    </div>

    <!-- MARCA / MODELO / SERIE -->
    <div class="row g-2">
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-tag me-1"></i> Marca</label>
            <input type="text" name="marca" class="form-control">
        </div>
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-cogs me-1"></i> Modelo</label>
            <input type="text" name="modelo" class="form-control">
        </div>
        <div class="col-md-4">
            <label class="form-label"><i class="fas fa-hashtag me-1"></i> Serieeeeeeeeeeeee</label>
            <input type="text" name="serie" class="form-control">
        </div>
    </div>

    <!-- TIPO / UBICACION -->
    <div class="row g-2 mt-2">
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-laptop-code me-1"></i> Tipo</label>
            <input type="text" name="tipo" class="form-control">
        </div>
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-map-marker-alt me-1"></i> Ubicación</label>
            <input type="text" name="ubicacion" class="form-control">
        </div>
    </div>

    <!-- ESTADO / TECNICO -->
    <div class="row g-2 mt-2">
        <div class="col-md-6">
            <label class="form-label"><i class="fas fa-traffic-light me-1"></i> Estado</label>
            <select name="estado" class="form-select">
                <option value="OPERATIVO">OPERATIVO</option>
                <option value="INOPERATIVO">INOPERATIVO</option>
                <option value="EN REPARACION">EN REPARACIÓN</option>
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
                    <option value="<%= t.getIdTecnico() %>">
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
            <i class="fas fa-save"></i> Guardar
        </button>
    </div>
</form>

<script>
document.getElementById('formEquipoNuevo').addEventListener('submit', function(e){
    // Aquí puedes implementar AJAX si así deseas.
});
</script>
