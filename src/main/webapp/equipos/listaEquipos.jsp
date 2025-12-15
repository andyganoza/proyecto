<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.essalud.proyecto.beans.Equipo"%>

<!DOCTYPE html>
<html>
<head>
<% String url = request.getContextPath() + "/"; %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta charset="UTF-8">
<title>Gestión de Equipos</title>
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

.hero-section h1 {
    font-weight: 700;
    position: relative;
    display: inline-block;
    background: linear-gradient(90deg, #ffffff, #d0f7ff, #ffffff);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    animation: shimmer 3s infinite;
}

@keyframes shimmer {
    0% { background-position: -100%; }
    100% { background-position: 200%; }
}

.hero-admin {
    border-bottom: 6px solid #0d6efd;
}

.hero-user {
    border-bottom: 6px solid #20c997;
}


.hero-section h1::after {
    content: "";
    position: absolute;
    top: 0; left: 0; right: 0; bottom: 0;
    background: radial-gradient(circle, rgba(255,255,255,0.25) 0%, transparent 70%);
    opacity: 0.6;
    pointer-events: none;
    animation: glow 3s ease-in-out infinite alternate;
}

@keyframes glow {
    from { opacity: 0.3; transform: scale(1); }
    to { opacity: 0.7; transform: scale(1.1); }
}

.card-module {
    border: none;
    border-radius: 15px;
    box-shadow: 0 4px 6px rgba(0,0,0,.1);
    transition: all 0.3s ease;
    height: 100%;
    background: linear-gradient(135deg, #ffffff 0%, #f7f7f7 100%);
}

.card-module:hover {
    transform: translateY(-7px) scale(1.03);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    background: linear-gradient(135deg, #a8ff78 0%, #78ffd6 100%);
}

.card-module .card-body {
    padding: 30px;
    text-align: center;
}

.card-module i {
    font-size: 3rem;
    margin-bottom: 20px;
    transition: color 0.3s, text-shadow 0.3s;
}

.card-module:hover .card-body i {
    color: #00e676;
    text-shadow: 0 0 10px rgba(0, 230, 118, 0.6);
}

.module-equipos { color: #4caf50; }
.module-mantenimientos { color: #455A64; }
.module-tecnicos { color: #2ecc71; }
.module-usuarios { color: #2196f3; }
.module-reportes { color: #ff9800; }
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
.bg-green { background-color: #28a745; }
.bg-yellow { background-color: #FFC107; color: #000; }
.bg-red { background-color: #dc3545; }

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
if (request.getAttribute("listaEquipos") == null) {
    response.sendRedirect(request.getContextPath() + "/EquiposController?op=listar");
    return;
}
%>

<div class="container mt-4">
    <h2 class="mb-4">
        <i class="fas fa-laptop-medical"></i> Gestión de Equipos Médicos
    </h2>

    <!-- Tarjetas de Resumen -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card-fullcolor bg-blue">
                <div class="label">Total Equipos</div>
                <div class="number"><%= request.getAttribute("totalEquipos") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-green">
                <div class="label">Operativos</div>
                <div class="number"><%= request.getAttribute("totalOperativos") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-yellow">
                <div class="label">En Reparación</div>
                <div class="number"><%= request.getAttribute("totalEnReparacion") %></div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card-fullcolor bg-red">
                <div class="label">Inoperativos</div>
                <div class="number"><%= request.getAttribute("totalInoperativos") %></div>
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

    <!-- Botón Nuevo Equipo -->
    <button class="btn btn-primary mb-3" onclick="modalEquipo.abrir('nuevo')">
        <i class="fas fa-plus"></i> Nuevo Equipo
    </button>

    <button class="btn btn-secondary mb-3" onclick="toggleFiltro()">
        <i class="fas fa-filter"></i> Filtrar búsqueda
    </button>

    <!-- CAJA DE FILTROS -->
    <div id="filtroBox" class="card p-3 mb-3" style="display:none;">
        <div class="row g-2">
            <div class="col-md-3">
                <input id="filtroCodigo" class="form-control" placeholder="Código Inventario">
            </div>
            <div class="col-md-3">
                <input id="filtroDescripcion" class="form-control" placeholder="Descripción">
            </div>
            <div class="col-md-3">
                <input id="filtroMarca" class="form-control" placeholder="Marca">
            </div>
            <div class="col-md-3">
                <select id="filtroEstado" class="form-control">
                    <option value="">-- Todos los Estados --</option>
                    <option value="OPERATIVO">OPERATIVO</option>
                    <option value="EN REPARACION">EN REPARACION</option>
                    <option value="INOPERATIVO">INOPERATIVO</option>
                </select>
            </div>
            <div class="col-md-3 mt-2">
                <button class="btn btn-danger w-100" onclick="limpiarFiltros()">
                    <i class="fas fa-times"></i> Limpiar
                </button>
            </div>
        </div>
    </div>

    <!-- Tabla de Equipos -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead class="table-dark">
                <tr>
                    <th><i class="fas fa-hashtag"></i> ID</th>
                    <th><i class="fas fa-barcode"></i> Código</th>
                    <th><i class="fas fa-info-circle"></i> Descripción</th>
                    <th><i class="fas fa-trademark"></i> Marca</th>
                    <th><i class="fas fa-cube"></i> Modelo</th>
                    <th><i class="fas fa-map-marker-alt"></i> Ubicación</th>
                    <th><i class="fas fa-toggle-on"></i> Estado</th>
                    <th><i class="fas fa-user-cog"></i> Técnico</th>
                    <th class="text-center"><i class="fas fa-cog"></i> Operaciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                List<Equipo> listaEquipos = (List<Equipo>) request.getAttribute("listaEquipos");
                if (listaEquipos != null && !listaEquipos.isEmpty()) {
                    for (Equipo equipo : listaEquipos) {
                        String badgeEstado = "OPERATIVO".equals(equipo.getEstado()) ? "bg-success" : 
                                             "EN REPARACION".equals(equipo.getEstado()) ? "bg-warning text-dark" : "bg-danger";
                %>
                <tr>
                    <td><code><%= equipo.getIdEquipo() %></code></td>
                    <td><strong><%= equipo.getCodInventario() %></strong></td>
                    <td><%= equipo.getDescripcion() %></td>
                    <td><%= equipo.getMarca() != null ? equipo.getMarca() : "-" %></td>
                    <td><%= equipo.getModelo() != null ? equipo.getModelo() : "-" %></td>
                    <td><%= equipo.getUbicacion() != null ? equipo.getUbicacion() : "-" %></td>
                    <td><span class="badge <%= badgeEstado %>"><%= equipo.getEstado() %></span></td>
                    <td><%= equipo.getTecnicoNombre() != null ? equipo.getTecnicoNombre() : "Sin asignar" %></td>
                    <td class="text-center">
                        <div class="btn-group" role="group">
                            <button class="btn btn-warning btn-sm"
                                onclick="modalEquipo.abrir('editar', <%= equipo.getIdEquipo() %>)"
                                title="Modificar equipo">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn btn-danger btn-sm"
                                onclick="eliminar(<%= equipo.getIdEquipo() %>)"
                                title="Eliminar equipo">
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
                    <td colspan="9" class="text-center text-muted">
                        <i class="fas fa-inbox"></i> No hay equipos registrados
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal Universal para Equipos -->
<div class="modal fade" id="modalEquipo" tabindex="-1" aria-hidden="true" 
     data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="modalEquipoLabel">
                    <i class="fas fa-laptop-medical"></i> Equipo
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
const modalEquipo = {
    instance: null,
    procesando: false,
    init() { 
        this.instance = new bootstrap.Modal(document.getElementById('modalEquipo')); 
    },
    abrir(tipo, id = null) {
        this.resetear();
        let titulo = tipo === 'nuevo' ? 'Nuevo Equipo' : 'Editar Equipo';
        document.getElementById('modalEquipoLabel').innerHTML = '<i class="fas fa-laptop-medical"></i> ' + titulo;
        this.mostrarSpinner(); 
        this.instance.show();
        
        let fetchUrl = '<%=url%>EquiposController?op=' + tipo + '&modal=true';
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
        
        fetch('<%=url%>EquiposController', {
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
                    location.href='<%=url%>EquiposController?op=listar'; 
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
    if(confirm('¿Está seguro de eliminar este equipo?')) 
        window.location.href='<%=url%>EquiposController?op=eliminar&id='+id; 
}

document.addEventListener('DOMContentLoaded', ()=>modalEquipo.init());

/* ===== FILTROS EQUIPOS ===== */
function toggleFiltro() {
    const box = document.getElementById("filtroBox");
    box.style.display = (box.style.display === "none" || box.style.display === "") ? "block" : "none";
}

function aplicarFiltros() {
    const valores = {
        codigo: filtroCodigo.value.toLowerCase(),
        descripcion: filtroDescripcion.value.toLowerCase(),
        marca: filtroMarca.value.toLowerCase(),
        estado: filtroEstado.value.toUpperCase()
    };

    const filas = document.querySelectorAll("table tbody tr");

    filas.forEach(fila => {
        const datos = [...fila.children].map(td => td.textContent.toLowerCase());

        const coincide =
            datos[1].includes(valores.codigo) &&      // columna CODIGO
            datos[2].includes(valores.descripcion) && // columna DESCRIPCION
            datos[3].includes(valores.marca) &&       // columna MARCA
            (valores.estado === "" || datos[6].includes(valores.estado.toLowerCase())); // columna ESTADO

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