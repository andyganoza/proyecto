<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.essalud.proyecto.beans.Mantenimiento"%>


<!DOCTYPE html>
<html>
<head>
<% String url = request.getContextPath() + "/"; %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta charset="UTF-8">
<title>Gestión de Mantenimientos</title>
<style>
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

.card-fullcolor {
    padding: 25px;
    border-radius: 18px;
    color: white;
    font-weight: bold;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
    transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.card-fullcolor:hover {
    transform: translateY(-6px);
    box-shadow: 0 10px 18px rgba(0, 0, 0, 0.25);
    cursor: pointer;
}

.bg-blue { background-color: #007BFF; }
.bg-orange { background-color: #fd7e14; }
.bg-yellow { background-color: #FFC107; color: #000; }
.bg-green { background-color: #28a745; }
.bg-purple { background-color: #6f42c1; }
.bg-cyan { background-color: #17a2b8; }

.card-fullcolor .label {
    font-size: 16px;
    margin-bottom: 5px;
    text-transform: uppercase;
}

.card-fullcolor .number {
    font-size: 38px;
}

.table-hover tbody tr:hover {
    background-color: rgba(0, 123, 255, 0.08);
}

.table thead {
    background: #212529;
    color: white;
}

.badge-software {
    background-color: #6f42c1;
}

.badge-hardware {
    background-color: #17a2b8;
}
</style>
</head>
<body>
<jsp:include page="/components/navbar.jsp" />

<%
if (request.getAttribute("listaMantenimientos") == null) {
    response.sendRedirect(request.getContextPath() + "/MantenimientosController?op=listar");
    return;
}
%>

<div class="container mt-4">
    <h2 class="mb-4">
        <i class="fas fa-tools"></i> Gestión de Mantenimientos e Incidencias
    </h2>

    <!-- Tarjetas de Resumen -->
    <div class="row mb-4">
        <div class="col-md-2">
            <div class="card-fullcolor bg-blue">
                <div class="label">Total</div>
                <div class="number"><%= request.getAttribute("totalMantenimientos") %></div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="card-fullcolor bg-orange">
                <div class="label">Pendientes</div>
                <div class="number"><%= request.getAttribute("totalPendientes") %></div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="card-fullcolor bg-yellow">
                <div class="label">En Atención</div>
                <div class="number"><%= request.getAttribute("totalEnAtencion") %></div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="card-fullcolor bg-green">
                <div class="label">Finalizados</div>
                <div class="number"><%= request.getAttribute("totalFinalizados") %></div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="card-fullcolor bg-purple">
                <div class="label">Software</div>
                <div class="number"><%= request.getAttribute("totalSoftware") %></div>
            </div>
        </div>
        <div class="col-md-2">
            <div class="card-fullcolor bg-cyan">
                <div class="label">Hardware</div>
                <div class="number"><%= request.getAttribute("totalHardware") %></div>
            </div>
        </div>
    </div>

    <!-- Mensajes de sesión -->
    <%
    String mensaje = (String) session.getAttribute("mensaje");
    if (mensaje != null) {
    %>
    <div class="alert alert-info alert-dismissible fade show" role="alert">
        <i class="fas fa-info-circle"></i> <%= mensaje %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <%
        session.removeAttribute("mensaje");
    }
    %>

    <!-- Botón Nueva Incidencia -->
    <button class="btn btn-primary mb-3" onclick="modalMantenimiento.abrir('nuevo')">
        <i class="fas fa-plus"></i> Nueva Incidencia
    </button>

    <button class="btn btn-secondary mb-3" onclick="toggleFiltro()">
        <i class="fas fa-filter"></i> Filtrar búsqueda
    </button>

    <!-- CAJA DE FILTROS -->
    <div id="filtroBox" class="card p-3 mb-3" style="display:none;">
        <div class="row g-2">
            <div class="col-md-3">
                <select id="filtroTipo" class="form-control">
                    <option value="">-- Todos los Tipos --</option>
                    <option value="SOFTWARE">SOFTWARE</option>
                    <option value="HARDWARE">HARDWARE</option>
                </select>
            </div>
            <div class="col-md-3">
                <input id="filtroDescripcion" class="form-control" placeholder="Descripción">
            </div>
            <div class="col-md-3">
                <input id="filtroUbicacion" class="form-control" placeholder="Ubicación">
            </div>
            <div class="col-md-3">
                <select id="filtroEstado" class="form-control">
                    <option value="">-- Todos los Estados --</option>
                    <option value="PENDIENTE">PENDIENTE</option>
                    <option value="EN ATENCION">EN ATENCIÓN</option>
                    <option value="FINALIZADO">FINALIZADO</option>
                </select>
            </div>
            <div class="col-md-3 mt-2">
                <button class="btn btn-danger w-100" onclick="limpiarFiltros()">
                    <i class="fas fa-times"></i> Limpiar
                </button>
            </div>
        </div>
    </div>

    <!-- Tabla de Mantenimientos -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead class="table-dark">
                <tr>
                    <th><i class="fas fa-hashtag"></i> ID</th>
                    <th><i class="fas fa-exclamation-triangle"></i> Tipo</th>
                    <th><i class="fas fa-info-circle"></i> Descripción</th>
                    <th><i class="fas fa-map-marker-alt"></i> Ubicación</th>
                    <th><i class="fas fa-toggle-on"></i> Estado</th>
                    <th><i class="fas fa-user-cog"></i> Técnico</th>
                    <th><i class="fas fa-calendar"></i> Fecha Registro</th>
                    <th class="text-center"><i class="fas fa-cog"></i> Operaciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                List<Mantenimiento> listaMantenimientos = (List<Mantenimiento>) request.getAttribute("listaMantenimientos");
                if (listaMantenimientos != null && !listaMantenimientos.isEmpty()) {
                    for (Mantenimiento mant : listaMantenimientos) {
                        String badgeEstado = "PENDIENTE".equals(mant.getEstado()) ? "bg-warning text-dark" : 
                                             "EN ATENCION".equals(mant.getEstado()) ? "bg-info" : "bg-success";
                        String badgeTipo = "SOFTWARE".equals(mant.getTipoIncidencia()) ? "badge-software" : "badge-hardware";
                %>
                <tr>
                    <td><code><%= mant.getIdMantenimiento() %></code></td>
                    <td><span class="badge <%= badgeTipo %>"><%= mant.getTipoIncidencia() %></span></td>
                    <td><%= mant.getDescripcion() != null ? mant.getDescripcion() : "-" %></td>
                    <td><%= mant.getUbicacion() != null ? mant.getUbicacion() : "-" %></td>
                    <td><span class="badge <%= badgeEstado %>"><%= mant.getEstado() %></span></td>
                    <td><%= mant.getTecnicoNombre() != null ? mant.getTecnicoNombre() : "Sin asignar" %></td>
                    <td><%= mant.getFechaRegistro() != null ? mant.getFechaRegistro().toString().substring(0, 16) : "-" %></td>
                    <td class="text-center">
                        <div class="btn-group" role="group">
                            <button class="btn btn-warning btn-sm"
                                onclick="modalMantenimiento.abrir('editar', <%= mant.getIdMantenimiento() %>)"
                                title="Modificar incidencia">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn btn-danger btn-sm"
                                onclick="eliminar(<%= mant.getIdMantenimiento() %>)"
                                title="Eliminar incidencia">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="8" class="text-center text-muted">
                        <i class="fas fa-inbox"></i> No hay incidencias registradas
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal Universal para Mantenimientos -->
<div class="modal fade" id="modalMantenimiento" tabindex="-1" aria-hidden="true" 
     data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="modalMantenimientoLabel">
                    <i class="fas fa-tools"></i> Incidencia
                </h5>
                <button type="button" class="btn-close btn-close-white"
                    data-bs-dismiss="modal" id="btnCerrarModal"></button>
            </div>
            <div class="modal-body">
                <div id="loadingSpinner" class="text-center py-4">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">Cargando...</span>
                    </div>
                    <p class="mt-2 text-muted">Cargando formulario...</p>
                </div>
                <div id="mensajeModal" class="alert d-none" role="alert"></div>
                <div id="contenidoModal" style="display: none;"></div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script>
const modalMantenimiento = {
    instance: null,
    procesando: false,
    init() { 
        this.instance = new bootstrap.Modal(document.getElementById('modalMantenimiento')); 
    },
    abrir(tipo, id = null) {
        this.resetear();
        let titulo = tipo === 'nuevo' ? 'Nueva Incidencia' : 'Editar Incidencia';
        document.getElementById('modalMantenimientoLabel').innerHTML = '<i class="fas fa-tools"></i> ' + titulo;
        this.mostrarSpinner(); 
        this.instance.show();
        
        let fetchUrl = '<%=url%>MantenimientosController?op=' + tipo + '&modal=true';
        if(id) fetchUrl += '&id=' + id;
        
        fetch(fetchUrl)
            .then(r => r.text())
            .then(html => { 
                this.cargarContenido(html); 
                this.interceptarFormulario(); 
            })
            .catch(err => { 
                this.ocultarSpinner(); 
                this.mostrarMensaje('Error: ' + err.message, 'danger'); 
            });
    },
    resetear() { 
        this.procesando = false; 
        this.ocultarMensaje(); 
        document.getElementById('contenidoModal').style.display='none'; 
        this.habilitarBotones(); 
    },
    mostrarSpinner() { 
        document.getElementById('loadingSpinner').style.display='block'; 
    },
    ocultarSpinner() { 
        document.getElementById('loadingSpinner').style.display='none'; 
    },
    cargarContenido(html) { 
        document.getElementById('contenidoModal').innerHTML=html; 
        this.ocultarSpinner(); 
        document.getElementById('contenidoModal').style.display='block'; 
    },
    interceptarFormulario() {
        const form = document.querySelector('#contenidoModal form');
        if(!form || form.dataset.listenerAdded==='true') return;
        form.dataset.listenerAdded='true';
        form.addEventListener('submit', e=>this.enviarFormulario(e, form));
    },
    enviarFormulario(e, form) {
        e.preventDefault();
        if(this.procesando) return;
        if(!form.checkValidity()){ form.reportValidity(); return; }
        
        this.procesando=true; 
        this.deshabilitarBotones();
        
        const formData = new FormData(form);
        let operacion = formData.get('op');
        if(!operacion.endsWith('Ajax')) formData.set('op', operacion + 'Ajax');
        
        fetch('<%=url%>MantenimientosController', {
            method:'POST',
            headers:{'X-Requested-With':'XMLHttpRequest'},
            body:formData
        })
        .then(r=>r.text())
        .then(text=>{ 
            if(text.trim().startsWith('<')) throw new Error('Servidor devolvió HTML'); 
            return JSON.parse(text); 
        })
        .then(data=>{
            this.procesando=false;
            if(data.success){ 
                this.mostrarMensaje(data.mensaje,'success'); 
                setTimeout(()=>{ 
                    this.instance.hide(); 
                    location.href='<%=url%>MantenimientosController?op=listar'; 
                },1500); 
            }
            else{ 
                this.mostrarMensaje(data.mensaje,'danger'); 
                this.habilitarBotones(); 
            }
        })
        .catch(err=>{ 
            this.procesando=false; 
            this.mostrarMensaje('Error: '+err.message,'danger'); 
            this.habilitarBotones(); 
        });
    },
    deshabilitarBotones() {
        const btnGuardar = document.querySelector('#contenidoModal input[type="submit"], #contenidoModal button[type="submit"]');
        const btnCerrar = document.getElementById('btnCerrarModal');
        if(btnGuardar){ 
            btnGuardar.disabled=true; 
            if(btnGuardar.tagName==='BUTTON') 
                btnGuardar.innerHTML='<i class="fas fa-spinner fa-spin"></i> Guardando...'; 
            else 
                btnGuardar.value='Guardando...'; 
        }
        if(btnCerrar) btnCerrar.disabled=true;
    },
    habilitarBotones() {
        const btnGuardar = document.querySelector('#contenidoModal input[type="submit"], #contenidoModal button[type="submit"]');
        const btnCerrar = document.getElementById('btnCerrarModal');
        if(btnGuardar){ 
            btnGuardar.disabled=false; 
            if(btnGuardar.tagName==='BUTTON') 
                btnGuardar.innerHTML='<i class="fas fa-save"></i> Guardar'; 
            else 
                btnGuardar.value='Guardar'; 
        }
        if(btnCerrar) btnCerrar.disabled=false;
    },
    mostrarMensaje(msg,tipo){ 
        const d=document.getElementById('mensajeModal'); 
        d.className='alert alert-'+tipo; 
        d.textContent=msg; 
        d.classList.remove('d-none'); 
    },
    ocultarMensaje(){ 
        document.getElementById('mensajeModal').classList.add('d-none'); 
    }
};

function eliminar(id){ 
    if(confirm('¿Está seguro de eliminar esta incidencia?')) 
        window.location.href='<%=url%>MantenimientosController?op=eliminar&id='+id; 
}

document.addEventListener('DOMContentLoaded', ()=>modalMantenimiento.init());

/* ===== FILTROS MANTENIMIENTOS ===== */
function toggleFiltro() {
    const box = document.getElementById("filtroBox");
    box.style.display = (box.style.display === "none" || box.style.display === "") ? "block" : "none";
}

function aplicarFiltros() {
    const valores = {
        tipo: filtroTipo.value.toUpperCase(),
        descripcion: filtroDescripcion.value.toLowerCase(),
        ubicacion: filtroUbicacion.value.toLowerCase(),
        estado: filtroEstado.value.toUpperCase()
    };

    const filas = document.querySelectorAll("table tbody tr");

    filas.forEach(fila => {
        const datos = [...fila.children].map(td => td.textContent.toLowerCase());

        const coincide =
            (valores.tipo === "" || datos[1].includes(valores.tipo.toLowerCase())) &&
            datos[2].includes(valores.descripcion) &&
            datos[3].includes(valores.ubicacion) &&
            (valores.estado === "" || datos[4].includes(valores.estado.toLowerCase()));

        fila.style.display = coincide ? "" : "none";
    });
}

document.querySelectorAll("#filtroBox input, #filtroBox select").forEach(input =>
    input.addEventListener("input", aplicarFiltros)
);

function limpiarFiltros() {
    document.querySelectorAll("#filtroBox input, #filtroBox select").forEach(i => i.value = "");
    aplicarFiltros();
}
</script>

</body>
</html>