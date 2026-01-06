<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String url = request.getContextPath() + "/";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reporte: Mantenimientos por Técnico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        
        .card-reporte {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .card-header-reporte {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 20px;
        }
        
        .table thead {
            background: #343a40;
            color: white;
        }
        
        .badge-preventivo { background-color: #17a2b8; color: white; }
        .badge-correctivo { background-color: #ffc107; color: #000; }
        .badge-pendiente { background-color: #dc3545; color: white; }
        .badge-completado { background-color: #28a745; color: white; }
        
        .chart-container {
            position: relative;
            height: 350px;
            margin-bottom: 20px;
        }
        
        .loading-spinner {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 200px;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<jsp:include page="/components/navbar.jsp" />

<div class="container mt-4">
    
    <!-- Título -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-primary">
            <i class="fas fa-chart-pie me-2"></i> Reporte: Mantenimientos por Técnico
        </h2>
        <div>
            <button class="btn btn-success" onclick="exportarExcel()">
                <i class="fas fa-file-excel"></i> Exportar Excel
            </button>
            <button class="btn btn-danger" onclick="window.print()">
                <i class="fas fa-print"></i> Imprimir
            </button>
        </div>
    </div>

    <!-- Tarjetas de Resumen -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card text-white bg-primary">
                <div class="card-body text-center">
                    <i class="fas fa-wrench fa-2x mb-2"></i>
                    <h5>Total Mantenimientos</h5>
                    <h2 id="totalMantenimientos">0</h2>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-info">
                <div class="card-body text-center">
                    <i class="fas fa-desktop fa-2x mb-2"></i>
                    <h5>Software</h5>
                    <h2 id="totalPreventivos">0</h2>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-dark bg-warning">
                <div class="card-body text-center">
                    <i class="fas fa-tools fa-2x mb-2"></i>
                    <h5>Hardware</h5>
                    <h2 id="totalCorrectivos">0</h2>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-success">
                <div class="card-body text-center">
                    <i class="fas fa-check-circle fa-2x mb-2"></i>
                    <h5>Completados</h5>
                    <h2 id="totalCompletados">0</h2>
                </div>
            </div>
        </div>
    </div>

    <!-- Gráficos -->
    <div class="row mb-4">
        <div class="col-md-8">
            <div class="card card-reporte">
                <div class="card-header card-header-reporte">
                    <h5 class="mb-0"><i class="fas fa-chart-bar me-2"></i> Mantenimientos por Técnico</h5>
                </div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="graficoBarras"></canvas>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card card-reporte">
                <div class="card-header card-header-reporte">
                    <h5 class="mb-0"><i class="fas fa-chart-pie me-2"></i> Distribución por Tipo</h5>
                </div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="graficoPie"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Tabla de Datos -->
    <div class="card card-reporte">
        <div class="card-header card-header-reporte">
            <h5 class="mb-0"><i class="fas fa-table me-2"></i> Detalle por Técnico</h5>
        </div>
        <div class="card-body">
            <div id="loadingTabla" class="loading-spinner">
                <div class="spinner-border text-primary" role="status">
                    <span class="visually-hidden">Cargando...</span>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table table-hover table-bordered" id="tablaReporte" style="display:none;">
                    <thead>
                        <tr class="text-center">
                            <th><i class="fas fa-user"></i> Técnico</th>
                            <th><i class="fas fa-id-badge"></i> Código</th>
                            <th><i class="fas fa-clipboard-list"></i> Total</th>
                            <th><i class="fas fa-desktop"></i> Software</th>
                            <th><i class="fas fa-tools"></i> Hardware</th>
                            <th><i class="fas fa-clock"></i> Pendientes</th>
                            <th><i class="fas fa-check"></i> Completados</th>
                            <th><i class="fas fa-percentage"></i> % Completado</th>
                        </tr>
                    </thead>
                    <tbody id="tablaDatos"></tbody>
                    <tfoot class="table-dark">
                        <tr class="text-center fw-bold">
                            <td colspan="2">TOTALES</td>
                            <td id="footTotal">0</td>
                            <td id="footPreventivos">0</td>
                            <td id="footCorrectivos">0</td>
                            <td id="footPendientes">0</td>
                            <td id="footCompletados">0</td>
                            <td id="footPorcentaje">0%</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>

</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
let datosReporte = [];

document.addEventListener('DOMContentLoaded', function() {
    cargarReporte();
});

function cargarReporte() {
    fetch("<%=url%>TecnicosController?op=reporteMantenimientos")
        .then(function(response) {
            return response.json();
        })
        .then(function(data) {
            datosReporte = data;
            actualizarResumen(data);
            llenarTabla(data);
            crearGraficoBarras(data);
            crearGraficoPie(data);
        })
        .catch(function(error) {
            console.error("Error:", error);
            document.getElementById("loadingTabla").innerHTML = 
                '<div class="alert alert-danger">Error al cargar los datos</div>';
        });
}

function actualizarResumen(data) {
    var totales = {
        mantenimientos: 0,
        preventivos: 0,
        correctivos: 0,
        completados: 0
    };
    
    for (var i = 0; i < data.length; i++) {
        totales.mantenimientos += data[i].totalMantenimientos || 0;
        totales.preventivos += data[i].preventivos || 0;
        totales.correctivos += data[i].correctivos || 0;
        totales.completados += data[i].completados || 0;
    }
    
    document.getElementById("totalMantenimientos").textContent = totales.mantenimientos;
    document.getElementById("totalPreventivos").textContent = totales.preventivos;
    document.getElementById("totalCorrectivos").textContent = totales.correctivos;
    document.getElementById("totalCompletados").textContent = totales.completados;
}

function llenarTabla(data) {
    var tbody = document.getElementById("tablaDatos");
    tbody.innerHTML = "";
    
    var totales = { total: 0, preventivos: 0, correctivos: 0, pendientes: 0, completados: 0 };
    
    for (var i = 0; i < data.length; i++) {
        var row = data[i];
        var porcentaje = row.totalMantenimientos > 0 
            ? Math.round((row.completados / row.totalMantenimientos) * 100) 
            : 0;
        
        var badgePorcentaje = porcentaje >= 80 ? 'bg-success' : 
                             porcentaje >= 50 ? 'bg-warning text-dark' : 'bg-danger';
        
        var fila = '<tr class="text-center">' +
            '<td class="text-start"><strong>' + (row.tecnico || 'N/A') + '</strong></td>' +
            '<td><code>' + (row.codigoTecnico || '-') + '</code></td>' +
            '<td><span class="badge bg-primary">' + (row.totalMantenimientos || 0) + '</span></td>' +
            '<td><span class="badge badge-preventivo">' + (row.preventivos || 0) + '</span></td>' +
            '<td><span class="badge badge-correctivo">' + (row.correctivos || 0) + '</span></td>' +
            '<td><span class="badge badge-pendiente">' + (row.pendientes || 0) + '</span></td>' +
            '<td><span class="badge badge-completado">' + (row.completados || 0) + '</span></td>' +
            '<td><span class="badge ' + badgePorcentaje + '">' + porcentaje + '%</span></td>' +
            '</tr>';
        
        tbody.innerHTML += fila;
        
        totales.total += row.totalMantenimientos || 0;
        totales.preventivos += row.preventivos || 0;
        totales.correctivos += row.correctivos || 0;
        totales.pendientes += row.pendientes || 0;
        totales.completados += row.completados || 0;
    }
    
    document.getElementById("footTotal").textContent = totales.total;
    document.getElementById("footPreventivos").textContent = totales.preventivos;
    document.getElementById("footCorrectivos").textContent = totales.correctivos;
    document.getElementById("footPendientes").textContent = totales.pendientes;
    document.getElementById("footCompletados").textContent = totales.completados;
    document.getElementById("footPorcentaje").textContent = 
        totales.total > 0 ? Math.round((totales.completados / totales.total) * 100) + "%" : "0%";
    
    document.getElementById("loadingTabla").style.display = "none";
    document.getElementById("tablaReporte").style.display = "table";
}

function crearGraficoBarras(data) {
    var ctx = document.getElementById("graficoBarras").getContext("2d");
    
    var labels = [];
    var dataSoftware = [];
    var dataHardware = [];
    var dataCompletados = [];
    
    for (var i = 0; i < data.length; i++) {
        labels.push(data[i].tecnico || 'Sin nombre');
        dataSoftware.push(data[i].preventivos || 0);
        dataHardware.push(data[i].correctivos || 0);
        dataCompletados.push(data[i].completados || 0);
    }
    
    new Chart(ctx, {
        type: "bar",
        data: {
            labels: labels,
            datasets: [
                {
                    label: "Software",
                    data: dataSoftware,
                    backgroundColor: "rgba(23, 162, 184, 0.7)",
                    borderColor: "rgba(23, 162, 184, 1)",
                    borderWidth: 1
                },
                {
                    label: "Hardware",
                    data: dataHardware,
                    backgroundColor: "rgba(255, 193, 7, 0.7)",
                    borderColor: "rgba(255, 193, 7, 1)",
                    borderWidth: 1
                },
                {
                    label: "Completados",
                    data: dataCompletados,
                    backgroundColor: "rgba(40, 167, 69, 0.7)",
                    borderColor: "rgba(40, 167, 69, 1)",
                    borderWidth: 1
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: "top" }
            },
            scales: {
                y: { beginAtZero: true }
            }
        }
    });
}

function crearGraficoPie(data) {
    var ctx = document.getElementById("graficoPie").getContext("2d");
    
    var software = 0;
    var hardware = 0;
    
    for (var i = 0; i < data.length; i++) {
        software += data[i].preventivos || 0;
        hardware += data[i].correctivos || 0;
    }
    
    new Chart(ctx, {
        type: "doughnut",
        data: {
            labels: ["Software", "Hardware"],
            datasets: [{
                data: [software, hardware],
                backgroundColor: [
                    "rgba(23, 162, 184, 0.8)",
                    "rgba(255, 193, 7, 0.8)"
                ],
                borderColor: [
                    "rgba(23, 162, 184, 1)",
                    "rgba(255, 193, 7, 1)"
                ],
                borderWidth: 2
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: "bottom" }
            }
        }
    });
}

function exportarExcel() {
    var csv = "Técnico,Código,Total,Software,Hardware,Pendientes,Completados\n";
    for (var i = 0; i < datosReporte.length; i++) {
        var row = datosReporte[i];
        csv += '"' + row.tecnico + '","' + row.codigoTecnico + '",' + 
               row.totalMantenimientos + ',' + row.preventivos + ',' + 
               row.correctivos + ',' + row.pendientes + ',' + row.completados + '\n';
    }
    
    var blob = new Blob([csv], { type: "text/csv;charset=utf-8;" });
    var link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = "reporte_mantenimientos_tecnico.csv";
    link.click();
}
</script>

</body>
</html>