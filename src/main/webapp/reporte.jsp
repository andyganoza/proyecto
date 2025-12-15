<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
String url = request.getContextPath() + "/";
%>

<h3 class="mb-3"><i class="fas fa-chart-bar me-1"></i> Reporte: Equipos por Técnico</h3>

<canvas id="grafico" height="120"></canvas>

<table class="table table-bordered mt-4">
    <thead class="table-dark">
        <tr>
            <th>Técnico</th>
            <th>Total de Equipos</th>
        </tr>
    </thead>
    <tbody id="tablaDatos"></tbody>
</table>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
fetch("<%=url%>EquiposController?op=reporteEquiposTecnico")
    .then(r => r.json())
    .then(data => {
        // llenar tabla
        let tbody = document.getElementById("tablaDatos");
        data.forEach(row => {
            tbody.innerHTML += `
                <tr>
                    <td>${row.tecnico}</td>
                    <td>${row.total}</td>
                </tr>`;
        });

        // gráfico
        new Chart(document.getElementById("grafico"), {
            type: "bar",
            data: {
                labels: data.map(x => x.tecnico),
                datasets: [{
                    label: "Equipos asignados",
                    data: data.map(x => x.total)
                }]
            }
        });
    });
</script>
