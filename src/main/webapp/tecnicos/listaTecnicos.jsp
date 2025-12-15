<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.essalud.proyecto.beans.Tecnico"%>

<!DOCTYPE html>
<html>
<head>
<%
String url = request.getContextPath() + "/";
%>
<meta charset="UTF-8">
<title>Gestión de Técnicos</title>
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
</style>
<!-- Bootstrap + FontAwesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
body { background-color: #f8f9fa; }

/* Tabla */
.table-hover tbody tr:hover { background-color: rgba(0,123,255,0.08); }

/* Tarjetas Dashboard */
.card-fullcolor {
    border: none;
    border-radius: 15px;
    color: white !important;
    padding: 25px 10px;
    height: 100%;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    transition: .3s;
}
.card-fullcolor:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 22px rgba(0,0,0,0.25);
}
.card-fullcolor i { font-size: 40px; margin-bottom: 10px; }
.number { font-size: 36px; font-weight: bold; }
.label { font-size: 14px; opacity: 0.9; }
.bg-blue { background: #0d6efd; }
.bg-green { background: #198754; }
.bg-yellow { background: #ffc107; color:#000!important; }
.bg-red { background: #dc3545; }

/* Filtros */
#filtroBox { transition: .3s; display: none; box-shadow: 0 0 10px rgba(0,0,0,.05); }

.modal-header { border-bottom: none; }
</style>
</head>
<body>

<!-- NAVBAR -->
<jsp:include page="../components/navbar.jsp" />

<div class="container mt-4">

    <h2 class="mb-4 text-primary">
        <i class="fas fa-user-tie"></i> Gestión de Técnicos – Red de Salud Ucayali
    </h2>

    <!-- DASHBOARD -->
    <div class="row g-3 mb-4">

        <div class="col-lg-3 col-md-6">
            <div class="card-fullcolor bg-blue text-center">
                <i class="fas fa-users"></i>
                <div class="label">TOTAL TÉCNICOS</div>
                <div class="number"><%= request.getAttribute("totalTecnicos") %></div>
                
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card-fullcolor bg-green text-center">
                <i class="fas fa-check-circle"></i>
                <div class="label">ACTIVOS</div>
                <div class="number"><%= request.getAttribute("totalActivos") %></div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card-fullcolor bg-yellow text-center">
                <i class="fas fa-user-clock"></i>
                <div class="label">EN CAPACITACIÓN</div>
                <div class="number"><%= request.getAttribute("totalCapacitacion") %></div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card-fullcolor bg-red text-center">
                <i class="fas fa-user-slash"></i>
                <div class="label">INACTIVOS</div>
                <div class="number"><%= request.getAttribute("totalInactivos") %></div>
            </div>
        </div>

    </div>
    <!-- FIN DASHBOARD -->
<%
String mensaje = (String) session.getAttribute("mensaje");
if (mensaje != null) {
%>
<div class="alert alert-info alert-dismissible fade show">
    <i class="fas fa-info-circle"></i> <%=mensaje%>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<%
    session.removeAttribute("mensaje"); // Borra el mensaje después de mostrarlo
}
%>




    <!-- BOTONES PRINCIPALES -->
    <button class="btn btn-primary mb-3" onclick="modalTecnico.abrir('nuevo')">
        <i class="fas fa-plus"></i> Nuevo Técnico
    </button>

    <button class="btn btn-secondary mb-3" onclick="toggleFiltro()">
        <i class="fas fa-filter"></i> Filtrar búsqueda
    </button>

<!-- CAJA DE FILTROS -->
<div id="filtroBox" class="card p-3 mb-3">
    <div class="row g-2">
        <div class="col-md-3"><input id="filtroCodigo" class="form-control" placeholder="Código"></div>
        <div class="col-md-3"><input id="filtroDni" class="form-control" placeholder="DNI"></div>  <!-- ⬅️ AGREGADO -->
        <div class="col-md-3"><input id="filtroPila" class="form-control" placeholder="Nombre Pila"></div>
        <div class="col-md-3"><input id="filtroCompleto" class="form-control" placeholder="Nombre Completo"></div>

        <div class="col-md-3 mt-2"><input id="filtroEspecialidad" class="form-control" placeholder="Especialidad"></div>
        <div class="col-md-3 mt-2"><input id="filtroTelefono" class="form-control" placeholder="Teléfono"></div>
        <div class="col-md-3 mt-2"><input id="filtroEmail" class="form-control" placeholder="Email"></div>
        <div class="col-md-3 mt-2"><input id="filtroEstado" class="form-control" placeholder="Estado"></div>

        <div class="col-md-3 mt-2">
            <button class="btn btn-danger w-100" onclick="limpiarFiltros()">
                <i class="fas fa-times"></i> Limpiar
            </button>
        </div>
    </div>
</div>

<!-- TABLA -->
<div class="table-responsive shadow-sm">
    <table class="table table-hover table-bordered align-middle">
        <thead class="table-dark text-center">
            <tr>
    <th><i class="fas fa-barcode"></i> Código</th>
    <th><i class="far fa-id-card"></i> DNI</th>
    <th><i class="fas fa-user"></i> Nombre Pila</th>
    <th><i class="fas fa-user-circle"></i> Nombre Completo</th>
    <th><i class="fas fa-tools"></i> Especialidad</th>
    <th><i class="fas fa-phone"></i> Teléfono</th>
    <th><i class="fas fa-envelope"></i> Email</th>
    <th><i class="fas fa-toggle-on"></i> Estado</th>
    <th><i class="fas fa-calendar-alt"></i> Fecha Registro</th>
    <th><i class="fas fa-cogs"></i> Operaciones</th>
</tr>

        </thead>

        <tbody>
            <%
            List<Tecnico> lista = (List<Tecnico>) request.getAttribute("listaTecnicos");
            if (lista != null && !lista.isEmpty()) {
                for (Tecnico t : lista) {
            %>

            <tr class="text-center">
                <td><code><%=t.getCodigoTecnico()%></code></td>
                <td><%=t.getDni()%></td>  <!-- ⬅️ AGREGADO -->
                <td><%=t.getNombrePila()%></td>
                <td><%=t.getNombreCompleto()%></td>
                <td><%=t.getEspecialidad()%></td>
                <td><%=t.getTelefono()%></td>
                <td><%=t.getEmail()%></td>

                <td>
                    <% String est = t.getEstado(); %>
                    <% if ("ACTIVO".equals(est)) { %>
                        <span class="badge bg-success">ACTIVO</span>
                    <% } else if ("EN CAPACITACION".equals(est)) { %>
                        <span class="badge bg-warning text-dark">EN CAPACITACIÓN</span>
                    <% } else { %>
                        <span class="badge bg-danger">INACTIVO</span>
                    <% } %>
                </td>

                <td><%=t.getFechaRegistro()%></td>

                <td>
                    <button class="btn btn-warning btn-sm"
                            onclick="modalTecnico.abrir('editar', <%=t.getIdTecnico()%>)">
                        <i class="fas fa-edit"></i>
                    </button>

                    <button class="btn btn-danger btn-sm"
        onclick="if(confirm('¿Eliminar técnico?')) location.href='TecnicosController?op=eliminar&id=<%=t.getIdTecnico()%>';">
    <i class="fas fa-trash"></i>
</button>

                </td>
            </tr>

            <% } } else { %>

            <tr>
                <td colspan="10" class="text-center text-muted">  <!-- ⬅️ CAMBIO: 9 → 10 -->
                    <i class="fas fa-inbox"></i> No hay técnicos registrados
                </td>
            </tr>

            <% } %>

        </tbody>
    </table>
</div>
</div>

<!-- MODAL -->
<div class="modal fade" id="modalTecnico" tabindex="-1" data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="modalTecnicoLabel"></h5>
                <button type="button" class="btn-close btn-close-white"
                        id="btnCerrarModal" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div id="loadingSpinner" class="text-center py-4">
                    <div class="spinner-border text-primary"></div>
                    <p class="mt-2 text-muted">Cargando formulario...</p>
                </div>

                <div id="mensajeModal" class="alert d-none" role="alert"></div>
                <div id="contenidoModal" style="display:none;"></div>
            </div>

        </div>
    </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script>
/* ===== MODAL CORREGIDO ===== */
const modalTecnico = {
    instance: null,
    procesando: false,

    init() {
        this.instance = new bootstrap.Modal(document.getElementById('modalTecnico'));
    },

    abrir(tipo, id = null) {
        this.resetear();
        document.getElementById('modalTecnicoLabel').innerHTML =
            tipo === "nuevo" ? "Nuevo Técnico" : "Editar Técnico";

        this.mostrarSpinner();
        this.instance.show();

        let fetchUrl = "<%=url%>TecnicosController?op=" + tipo + "&modal=true";
        if (id) fetchUrl += "&id=" + id;

        fetch(fetchUrl)
            .then(r => r.text())
            .then(html => {
                this.cargarContenido(html);
                this.enlazarFormulario();
            })
            .catch(err => this.mostrarMensaje("Error cargando: " + err, "danger"));
    },

    resetear() {
        this.ocultarMensaje();
        this.procesando = false;
        this.habilitarBotones();
        document.getElementById("contenidoModal").style.display = "none";
    },

    mostrarSpinner() { document.getElementById("loadingSpinner").style.display = "block"; },
    ocultarSpinner() { document.getElementById("loadingSpinner").style.display = "none"; },

    cargarContenido(html) {
        const cont = document.getElementById("contenidoModal");
        cont.innerHTML = html;
        this.ocultarSpinner();
        cont.style.display = "block";
    },

    enlazarFormulario() {
        const form = document.querySelector("#contenidoModal form");
        if (!form) return;

        form.onsubmit = (e) => {
            e.preventDefault();
            this.enviarFormulario(form);
        };
    },

    enviarFormulario(form) {
        if (this.procesando) return;
        if (!form.checkValidity()) return form.reportValidity();

        this.procesando = true;
        this.deshabilitarBotones();

        const fd = new FormData(form);
        
        // 🔍 DEBUG: Ver qué contiene el FormData
        console.log("=== FormData antes de enviar ===");
        for (let pair of fd.entries()) {
            console.log(pair[0] + ': ' + pair[1]);
        }
        console.log("================================");

        // ✅ CRÍTICO: Usar la URL del action del form
        const url = form.action;

        fetch(url, {
            method: "POST",
            body: fd,
            headers: { 
                "X-Requested-With": "XMLHttpRequest"
                // ⚠️ NO agregues Content-Type, FormData lo maneja automáticamente
            }
        })
        .then(response => {
            console.log("Status:", response.status);
            console.log("Content-Type:", response.headers.get("content-type"));
            
            return response.text().then(text => {
                console.log("Respuesta raw:", text.substring(0, 500));
                
                try {
                    return JSON.parse(text);
                } catch (e) {
                    console.error("No es JSON:", text);
                    throw new Error("El servidor no devolvió JSON válido");
                }
            });
        })
        .then(data => {
            if (data.success) {
                this.mostrarMensaje(data.mensaje, "success");
                setTimeout(() => location.reload(), 1200);
            } else {
                this.mostrarMensaje(data.mensaje, "danger");
                this.habilitarBotones();
                this.procesando = false;
            }
        })
        .catch(err => {
            console.error("Error:", err);
            this.mostrarMensaje("Error: " + err.message, "danger");
            this.habilitarBotones();
            this.procesando = false;
        });
    },

    deshabilitarBotones() {
        const btn = document.querySelector("#contenidoModal input[type=submit]");
        const cerrar = document.getElementById("btnCerrarModal");
        if (btn) { btn.disabled = true; btn.value = "Guardando..."; }
        if (cerrar) cerrar.disabled = true;
    },

    habilitarBotones() {
        const btn = document.querySelector("#contenidoModal input[type=submit]");
        const cerrar = document.getElementById("btnCerrarModal");
        if (btn) { btn.disabled = false; btn.value = "Guardar"; }
        if (cerrar) cerrar.disabled = false;
    },

    mostrarMensaje(msg, tipo) {
        const div = document.getElementById("mensajeModal");
        div.className = "alert alert-" + tipo;
        div.textContent = msg;
        div.classList.remove("d-none");
    },

    ocultarMensaje() { document.getElementById("mensajeModal").classList.add("d-none"); }
};

/* ===== ELIMINAR ===== */
function eliminar(id) {
    if (confirm("¿Eliminar técnico?")) {
        location.href = "<%=url%>TecnicosController?op=eliminar&id=" + id;
    }
}


/* ===== FILTROS ===== */
function toggleFiltro() {
    const box = document.getElementById("filtroBox");
    const visible = getComputedStyle(box).display !== "none";
    box.style.display = visible ? "none" : "block";
}


function aplicarFiltros() {
    const valores = {
        codigo:     filtroCodigo.value.toLowerCase(),
        dni:        filtroDni.value.toLowerCase(),
        pila:       filtroPila.value.toLowerCase(),
        completo:   filtroCompleto.value.toLowerCase(),
        especialidad:filtroEspecialidad.value.toLowerCase(),
        telefono:   filtroTelefono.value.toLowerCase(),
        email:      filtroEmail.value.toLowerCase(),
        estado:     filtroEstado.value.toLowerCase()
    };

    const filas = document.querySelectorAll("table tbody tr");

    filas.forEach(fila => {
        const datos = [...fila.children].map(td => td.textContent.toLowerCase());
        const coincide =
            datos[0].includes(valores.codigo) &&
            datos[1].includes(valores.dni) &&
            datos[2].includes(valores.pila) &&
            datos[3].includes(valores.completo) &&
            datos[4].includes(valores.especialidad) &&
            datos[5].includes(valores.telefono) &&
            datos[6].includes(valores.email) &&
            datos[7].includes(valores.estado);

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

document.addEventListener("DOMContentLoaded", () => modalTecnico.init());

</script>
</body>
</html>
