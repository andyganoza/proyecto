<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.essalud.proyecto.beans.Usuario"%>

<!DOCTYPE html>

<html>
<head>
<%
String url = request.getContextPath() + "/";
%>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet" crossorigin="anonymous">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<meta charset="UTF-8">
<title>Gestión de Usuarios</title>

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

.bg-blue {
	background-color: #007BFF;
}

.bg-gray {
	background-color: #6C757D;
}

.bg-yellow {
	background-color: #FFC107;
	color: #000;
}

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

/* Hero gradient animado */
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

@
keyframes moveGradient { 0% {
	background-position: 0% 50%;
}
50
%
{
background-position
:
100%
50%;
}
100
%
{
background-position
:
0%
50%;
}
}
</style>

</head>
<body>
	<jsp:include page="/components/navbar.jsp" />

<!-- ========== DEBUG COMPLETO ========== -->
<% 
System.out.println("\n========== JSP: DEBUG COMPLETO ==========");
System.out.println("Request URI: " + request.getRequestURI());

Object attrLista = request.getAttribute("listaUsuarios");
Object attrTotal = request.getAttribute("totalUsuarios");
Object attrAdmins = request.getAttribute("totalAdmins");
Object attrUsuarios = request.getAttribute("totalUsuariosRol");

System.out.println("Atributo listaUsuarios: " + (attrLista == null ? "NULL" : attrLista.getClass().getName()));
System.out.println("Atributo totalUsuarios: " + attrTotal);
System.out.println("Atributo totalAdmins: " + attrAdmins);
System.out.println("Atributo totalUsuariosRol: " + attrUsuarios);

if(attrLista != null) {
    List<Usuario> listaDebug = (List<Usuario>) attrLista;
    System.out.println("Tamaño de lista en JSP: " + listaDebug.size());
}
System.out.println("========================================\n");
%>

<div class="container mt-4">

	
<div class="container mt-4">
	<h2 class="mb-4">
	<i class="fas fa-user-tie"></i> Gestión de Usuarios
</h2>

<!-- DEBUG: Muestra los valores en consola -->
<% 
System.out.println("=== DEBUG TARJETAS ===");
System.out.println("totalUsuarios: " + request.getAttribute("totalUsuarios"));
System.out.println("totalAdmins: " + request.getAttribute("totalAdmins"));
System.out.println("totalUsuariosRol: " + request.getAttribute("totalUsuariosRol"));
System.out.println("======================");
%>
	<%
if (request.getAttribute("listaUsuarios") == null) {
    response.sendRedirect(request.getContextPath() + "/UsuariosController?op=listar");
    return;
}
%>
<!-- Buscador -->




		<!-- Mensajes de sesión -->
		<%
		String mensaje = (String) session.getAttribute("mensaje");
		if (mensaje != null) {
		%>
		<div class="alert alert-info alert-dismissible fade show" role="alert">
			<i class="fas fa-info-circle"></i>
			<%=mensaje%>
			<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		</div>
		<%
		session.removeAttribute("mensaje");
		}
		%>

		<!-- Botón Nuevo Usuario -->
		<button class="btn btn-primary mb-3"
			onclick="modalUsuario.abrir('nuevo')">
			<i class="fas fa-plus"></i> Nuevo Usuario
		</button>

<button class="btn btn-secondary mb-3" onclick="toggleFiltro()">
    <i class="fas fa-filter"></i> Filtrar búsqueda
</button>
<!-- CAJA DE FILTROS -->
<div id="filtroBox" class="card p-3 mb-3" style="display:none;">
    <div class="row g-2">

        <div class="col-md-4">
            <input id="filtroUsuario" class="form-control" placeholder="Usuario">
        </div>

        <div class="col-md-4">
            <input id="filtroNombre" class="form-control" placeholder="Nombre Completo">
        </div>

        <div class="col-md-4">
            <input id="filtroEmail" class="form-control" placeholder="Email">
        </div>

        <div class="col-md-3 mt-2">
            <button class="btn btn-danger w-100" onclick="limpiarFiltros()">
                <i class="fas fa-times"></i> Limpiar
            </button>
        </div>

    </div>
</div>

		<!-- Tabla de Usuarios -->
		<div class="table-responsive">
			<table class="table table-striped table-hover table-bordered">
				<thead class="table-dark">
					<tr>
						<th><i class="fas fa-hashtag"></i> ID</th>
						<th><i class="fas fa-user"></i> Usuario</th>
						<th><i class="fas fa-id-card"></i> Nombre Completo</th>
						<th><i class="fas fa-envelope"></i> Email</th>
						<th><i class="fas fa-shield-alt"></i> Rol</th>
						<th><i class="fas fa-toggle-on"></i> Estado</th>
						<th class="text-center"><i class="fas fa-cog"></i>
							Operaciones</th>
					</tr>
				</thead>
				<tbody>
					<%
					List<Usuario> listaUsuarios = (List<Usuario>) request.getAttribute("listaUsuarios");
					if (listaUsuarios != null && !listaUsuarios.isEmpty()) {
						for (Usuario usuario : listaUsuarios) {
							String badgeEstado = "ACTIVO".equals(usuario.getEstado()) ? "bg-success" : "bg-danger";
							String badgeRol = "ADMIN".equals(usuario.getRol()) ? "bg-warning text-dark" : "bg-secondary";
					%>
					<tr>
						<td><code><%=usuario.getIdUsuario()%></code></td>
						<td><strong><%=usuario.getNombreUsuario()%></strong></td>
						<td><%=usuario.getNombreCompleto()%></td>
						<td><%=usuario.getEmail() != null ? usuario.getEmail() : "-"%></td>
						<td><span class="badge <%=badgeRol%>"><%=usuario.getRol()%></span></td>
						<td><span class="badge <%=badgeEstado%>"><%=usuario.getEstado()%></span></td>
						<td class="text-center">
							<div class="btn-group" role="group">
								<button class="btn btn-warning btn-sm"
									onclick="modalUsuario.abrir('editar', <%=usuario.getIdUsuario()%>)"
									title="Modificar usuario">
									<i class="fas fa-edit"></i>
								</button>
								<button class="btn btn-info btn-sm"
									onclick="modalUsuario.abrir('cambiarPassword', <%=usuario.getIdUsuario()%>)"
									title="Cambiar contraseña">
									<i class="fas fa-key"></i>
								</button>
								<button class="btn btn-danger btn-sm"
									onclick="eliminar(<%=usuario.getIdUsuario()%>)"
									title="Eliminar usuario">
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
						<td colspan="7" class="text-center text-muted"><i
							class="fas fa-inbox"></i> No hay usuarios registrados</td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>
		</div>
	</div>

	<!-- Modal Universal para Usuarios -->
	<div class="modal fade" id="modalUsuario" tabindex="-1"
		aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		<div class="modal-dialog modal-dialog-centered modal-lg">
			<div class="modal-content">
				<div class="modal-header bg-primary text-white">
					<h5 class="modal-title" id="modalUsuarioLabel">
						<i class="fas fa-user-edit"></i> Usuario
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

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
	<script>
const modalUsuario = {
	instance: null,
	procesando: false,
	init() { this.instance = new bootstrap.Modal(document.getElementById('modalUsuario')); },
	abrir(tipo, id = null) {
		this.resetear();
		let titulo = tipo === 'nuevo' ? 'Nuevo Usuario' : tipo === 'editar' ? 'Editar Usuario' : 'Cambiar Contraseña';
		document.getElementById('modalUsuarioLabel').innerHTML = '<i class="fas fa-user-edit"></i> ' + titulo;
		this.mostrarSpinner(); this.instance.show();
		let fetchUrl = '<%=url%>UsuariosController?op=' + tipo + '&modal=true';
		if(id) fetchUrl += '&id=' + id;
		fetch(fetchUrl).then(r => r.text()).then(html => { this.cargarContenido(html); this.interceptarFormulario(); })
			.catch(err => { this.ocultarSpinner(); this.mostrarMensaje('Error: ' + err.message, 'danger'); });
	},
	resetear() { this.procesando = false; this.ocultarMensaje(); document.getElementById('contenidoModal').style.display='none'; this.habilitarBotones(); },
	mostrarSpinner() { document.getElementById('loadingSpinner').style.display='block'; },
	ocultarSpinner() { document.getElementById('loadingSpinner').style.display='none'; },
	cargarContenido(html) { document.getElementById('contenidoModal').innerHTML=html; this.ocultarSpinner(); document.getElementById('contenidoModal').style.display='block'; },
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
		this.procesando=true; this.deshabilitarBotones();
		const formData = new FormData(form);
		let operacion = formData.get('op');
		if(!operacion.endsWith('Ajax')) formData.set('op', operacion + 'Ajax');
		fetch('<%=url%>UsuariosController',{method:'POST',headers:{'X-Requested-With':'XMLHttpRequest'},body:formData})
		.then(r=>r.text()).then(text=>{ if(text.trim().startsWith('<')) throw new Error('Servidor devolvió HTML'); return JSON.parse(text); })
		.then(data=>{
			this.procesando=false;
			if(data.success){ this.mostrarMensaje(data.mensaje,'success'); setTimeout(()=>{ this.instance.hide(); location.href='<%=url%>UsuariosController?op=listar'; },1500); }
			else{ this.mostrarMensaje(data.mensaje,'danger'); this.habilitarBotones(); }
		})
		.catch(err=>{ this.procesando=false; this.mostrarMensaje('Error: '+err.message,'danger'); this.habilitarBotones(); });
	},
	deshabilitarBotones() {
		const btnGuardar = document.querySelector('#contenidoModal input[type="submit"], #contenidoModal button[type="submit"]');
		const btnCerrar = document.getElementById('btnCerrarModal');
		if(btnGuardar){ btnGuardar.disabled=true; if(btnGuardar.tagName==='BUTTON') btnGuardar.innerHTML='<i class="fas fa-spinner fa-spin"></i> Guardando...'; else btnGuardar.value='Guardando...'; }
		if(btnCerrar) btnCerrar.disabled=true;
	},
	habilitarBotones() {
		const btnGuardar = document.querySelector('#contenidoModal input[type="submit"], #contenidoModal button[type="submit"]');
		const btnCerrar = document.getElementById('btnCerrarModal');
		if(btnGuardar){ btnGuardar.disabled=false; if(btnGuardar.tagName==='BUTTON') btnGuardar.innerHTML='<i class="fas fa-save"></i> Guardar'; else btnGuardar.value='Guardar'; }
		if(btnCerrar) btnCerrar.disabled=false;
	},
	mostrarMensaje(msg,tipo){ const d=document.getElementById('mensajeModal'); d.className='alert alert-'+tipo; d.textContent=msg; d.classList.remove('d-none'); },
	ocultarMensaje(){ document.getElementById('mensajeModal').classList.add('d-none'); }
};
function eliminar(id){ if(confirm('¿Está seguro de eliminar este usuario?')) window.location.href='<%=url%>UsuariosController?op=eliminar&id='+id; }
document.addEventListener('DOMContentLoaded', ()=>modalUsuario.init());

/* ===== FILTROS USUARIOS ===== */
function toggleFiltro() {
    const box = document.getElementById("filtroBox");
    box.style.display = (box.style.display === "none" || box.style.display === "") ? "block" : "none";
}

function aplicarFiltros() {
    const valores = {
        usuario:   filtroUsuario.value.toLowerCase(),
        nombre:    filtroNombre.value.toLowerCase(),
        email:     filtroEmail.value.toLowerCase()
    };

    const filas = document.querySelectorAll("table tbody tr");

    filas.forEach(fila => {
        const datos = [...fila.children].map(td => td.textContent.toLowerCase());

        // Ajusta según el orden de columnas de tu tabla:
        const coincide =
            datos[1].includes(valores.usuario) &&   // columna USUARIO
            datos[2].includes(valores.nombre)  &&   // columna NOMBRE COMPLETO
            datos[3].includes(valores.email);        // columna EMAIL

        fila.style.display = coincide ? "" : "none";
    });
}

document.querySelectorAll("#filtroBox input").forEach(input =>
    input.addEventListener("input", aplicarFiltros)
);

function limpiarFiltros() {
    document.querySelectorAll("#filtroBox input").forEach(i => i.value = "");
    aplicarFiltros();
}


</script>
	

</body>
</html>
