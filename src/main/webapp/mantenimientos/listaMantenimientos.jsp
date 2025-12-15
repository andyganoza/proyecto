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

.bg-purple { background-color: #6c5ce7; }
.bg-red { background-color: #dc3545; }
.bg-yellow { background-color: #FFC107; color: #000; }
.bg-green { background-color: #28a745; }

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
        <i class="fas fa-tools"></i> Gestión de Mantenimientos
    </h2>

    <!-- Tarjetas de Resumen -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card-fullcolor bg-purple">
                <div class="label">Total</div>
                <div class="number"><%= request.getAttribute("totalMantenimientos") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-red">
                <div class="label">Prioridad Alta</div>
                <div class="number"><%= request.getAttribute("totalAlta") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-yellow">
                <div class="label">Prioridad Media</div>
                <div class="number"><%= request.getAttribute("totalMedia") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-green">
                <div class="label">Prioridad Baja</div>
                <div class="number"><%= request.getAttribute("totalBaja") %></div>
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

    <!-- Botones -->
    <button class="btn btn-primary mb-3" onclick="modalMant.abrir('nuevo')">
        <i class="fas fa-plus"></i> Nuevo Mantenimiento
    </button>

    <!-- Tabla -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead class="table-dark">
                <tr>
                    <th><i class="fas fa-hashtag"></i> ID</th>
                    <th><i class="fas fa-barcode"></i> Código</th>
                    <th><i class="fas fa-heading"></i> Título</th>
                    <th><i class="fas fa-exclamation-triangle"></i> Prioridad</th>
                    <th><i class="fas fa-toggle-on"></i> Estado</th>
                    <th><i class="fas fa-user-cog"></i> Técnico</th>
                    <th><i class="fas fa-calendar"></i> Fecha</th>
                    <th class="text-center"><i class="fas fa-cog"></i> Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                List<Mantenimiento> lista = (List<Mantenimiento>) request.getAttribute("listaMantenimientos");
                if (lista == null || lista.isEmpty()) {
                %>
                <tr>
                    <td colspan="8" class="text-center text-muted">
                        <i class="fas fa-inbox"></i> No hay mantenimientos registrados
                    </td>
                </tr>
                <%
                } else {
                    for (Mantenimiento m : lista) {
                        String prioridad = m.getPrioridad() != null ? m.getPrioridad().toUpperCase() : "";
                        String badgeClass = "secondary";
                        if ("ALTA".equals(prioridad)) badgeClass = "danger";
                        else if ("MEDIA".equals(prioridad)) badgeClass = "warning";
                        else if ("BAJA".equals(prioridad)) badgeClass = "success";
                %>
                <tr>
                    <td><code><%= m.getIdMantenimiento() %></code></td>
                    <td><strong><%= m.getCodigoIncidencia() %></strong></td>
                    <td><%= m.getTitulo() %></td>
                    <td><span class="badge bg-<%= badgeClass %>"><%= prioridad %></span></td>
                    <td><%= m.getEstado() %></td>
                    <td><%= m.getTecnicoNombre() != null ? m.getTecnicoNombre() : "Sin asignar" %></td>
                    <td>
                        <%
                        if (m.getFechaRegistro() != null) {
                            out.print(new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm").format(m.getFechaRegistro()));
                        }
                        %>
                    </td>
                    <td class="text-center">
                        <div class="btn-group" role="group">
                            <button class="btn btn-warning btn-sm"
                                onclick="modalMant.abrir('editar', <%= m.getIdMantenimiento() %>)"
                                title="Editar">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn btn-danger btn-sm"
                                onclick="eliminar(<%= m.getIdMantenimiento() %>)"
                                title="Eliminar">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                <%
                    }
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="modalMant" tabindex="-1" aria-hidden="true" 
     data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="modalMantLabel">
                    <i class="fas fa-tools"></i> Mantenimiento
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
const modalMant = {
    instance: null,
    procesando: false,
    init() { 
        this.instance = new bootstrap.Modal(document.getElementById('modalMant')); 
    },
    abrir(tipo, id = null) {
        this.resetear();
        let titulo = tipo === 'nuevo' ? 'Nuevo Mantenimiento' : 'Editar Mantenimiento';
        document.getElementById('modalMantLabel').innerHTML = '<i class="fas fa-tools"></i> ' + titulo;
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
    if(confirm('¿Está seguro de eliminar este mantenimiento?')) 
        window.location.href='<%=url%>MantenimientosController?op=eliminar&id='+id; 
}

document.addEventListener('DOMContentLoaded', ()=>modalMant.init());
</script>

</body>
</html>