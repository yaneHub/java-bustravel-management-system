<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registro de Asistencias</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f0f4f8; margin:0; padding:20px; }
        h2 { text-align:center; color:#13293E; margin-bottom:20px; }
        .dashboard { display:flex; justify-content:space-around; margin-bottom:30px; flex-wrap:wrap; gap:20px; }
        .card { background-color:white; border-radius:10px; padding:20px; flex:1 1 200px; box-shadow:0 2px 10px rgba(0,0,0,0.1); text-align:center; }
        .card h3 { margin:0; font-size:14px; color:#888; }
        .card p { margin:10px 0 0; font-size:24px; font-weight:bold; color:#13293E; }
        table { width:100%; border-collapse:collapse; border-radius:10px; overflow:hidden; box-shadow:0 2px 10px rgba(0,0,0,0.1); background-color:white; }
        thead { background-color:#13293E; color:white; }
        th, td { padding:12px; text-align:center; }
        tbody tr:nth-child(even) { background-color:#f9f9f9; }
        tbody tr:hover { background-color:#d9e4f5; transition:0.3s; }
        .estado-presente { color:green; font-weight:bold; }
        .estado-tarde { color:orange; font-weight:bold; }
        .estado-falta { color:red; font-weight:bold; }
        .cargando { text-align:center; font-style:italic; color:#555; }
        .boton-crear { background-color:#13293E; color:white; padding:10px 15px; border:none; border-radius:5px; cursor:pointer; margin-bottom:15px; }
        .boton-crear:hover { background-color:#0f1f2e; }
        .modal { display:none; position:fixed; z-index:1000; left:0; top:0; width:100%; height:100%; overflow:auto; background-color:rgba(0,0,0,0.5); }
        .modal-content { background-color:#fefefe; margin:10% auto; padding:20px; border-radius:10px; width:400px; box-shadow:0 4px 12px rgba(0,0,0,0.3); }
        .modal-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:15px; }
        .close { cursor:pointer; font-size:20px; font-weight:bold; }
        .modal input, .modal textarea { width:100%; padding:8px; margin-bottom:10px; border-radius:5px; border:1px solid #ccc; }
        .modal button { background-color:#13293E; color:white; border:none; padding:10px 15px; border-radius:5px; cursor:pointer; }
        .modal button:hover { background-color:#0f1f2e; }
    </style>

    <script>
        async function cargarAsistencias() {
            try {
                const respuesta = await fetch('http://localhost:8080/Gestion_Transporte/api/Asistencia/Listar');
                const datos = await respuesta.json();

                const tabla = document.getElementById('tablaAsistencia').getElementsByTagName('tbody')[0];
                tabla.innerHTML = '';

                let total = datos.length;
                let presentes = datos.filter(a => a.estadoAsistencia === 'Presente').length;
                let tardanzas = datos.filter(a => a.estadoAsistencia === 'Tarde').length;
                let faltas = datos.filter(a => a.estadoAsistencia === 'Falta').length;

                document.getElementById('total').textContent = total;
                document.getElementById('presentes').textContent = presentes;
                document.getElementById('tardanzas').textContent = tardanzas;
                document.getElementById('faltas').textContent = faltas;

                if (datos.length === 0) {
                    tabla.innerHTML = '<tr><td colspan="7" class="cargando">No hay registros de asistencias.</td></tr>';
                }

                datos.forEach(a => {
                    const fila = tabla.insertRow();
                    fila.insertCell(0).textContent = a.idAsistencia;
                    fila.insertCell(1).textContent = a.idConductor;
                    fila.insertCell(2).textContent = a.fecha || '';
                    fila.insertCell(3).textContent = a.horaEntrada || '';
                    fila.insertCell(4).textContent = a.horaSalida || '';

                    const estadoCell = fila.insertCell(5);
                    estadoCell.textContent = a.estadoAsistencia || '';
                    if(a.estadoAsistencia === 'Presente') estadoCell.className = 'estado-presente';
                    else if(a.estadoAsistencia === 'Tarde') estadoCell.className = 'estado-tarde';
                    else if(a.estadoAsistencia === 'Falta') estadoCell.className = 'estado-falta';

                    fila.insertCell(6).textContent = a.observacion || '';
                });

            } catch (error) {
                console.error('Error al cargar asistencias:', error);
                const tabla = document.getElementById('tablaAsistencia').getElementsByTagName('tbody')[0];
                tabla.innerHTML = '<tr><td colspan="7" class="cargando">Error al cargar los datos.</td></tr>';
            }
        }

        window.onload = cargarAsistencias;

        function abrirModal() { document.getElementById('modalCrear').style.display = 'block'; }
        function cerrarModal() { document.getElementById('modalCrear').style.display = 'none'; }

        async function registrarAsistencia() {
            const asistencia = {
                idConductor: parseInt(document.getElementById('idConductor').value),
                fecha: document.getElementById('fecha').value,
                horaEntrada: document.getElementById('horaEntrada').value + ":00",
                horaSalida: document.getElementById('horaSalida').value ? document.getElementById('horaSalida').value + ":00" : null,
                observacion: document.getElementById('observacion').value
            };

            try {
                const respuesta = await fetch("http://localhost:8080/Gestion_Transporte/api/Asistencia", {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify(asistencia)
                });

                if (respuesta.ok) {
                    const data = await respuesta.json().catch(() => ({}));
                    alert(data.mensaje || "Asistencia registrada correctamente");
                    cerrarModal();
                    cargarAsistencias();
                } else {
                    const errorText = await respuesta.text();
                    throw new Error(errorText);
                }
            } catch (error) {
                console.error("Error al registrar asistencia:", error);
                alert("⚠️ Error al registrar asistencia");
            }
        }

        // --- Búsqueda solo por ID Conductor ---
        function buscarPorId() {
            const valor = document.getElementById('buscarId').value.trim();
            const filas = document.querySelectorAll('#tablaAsistencia tbody tr');
            filas.forEach(fila => {
                const id = fila.cells[1].textContent;
                fila.style.display = (id === valor || valor === '') ? '' : 'none';
            });
        }

        // --- Exportar tabla a Excel (CSV) ---
        // --- Exportar tabla a Excel (CSV) solo registros visibles ---
function exportarExcel() {
    let tabla = document.getElementById('tablaAsistencia');
    let csv = [];
    // Define el delimitador como punto y coma, compatible con la mayoría de Excels en español
    const DELIMITADOR = ';'; 
    
    // 1. EXTRAER Y AÑADIR LOS ENCABEZADOS (THEAD)
    let encabezados = tabla.querySelector('thead tr');
    if (encabezados) {
        let headerData = [];
        let thCells = encabezados.querySelectorAll('th');
        // Usamos .slice(0, -1) para omitir la última columna (Acciones)
        thCells.forEach((th, index) => {
             // OMITIR la columna 'Acciones' (la última) para no exportar el texto 'Boleta PDF'
            if (index < thCells.length - 1) { 
                headerData.push('"' + th.innerText.trim() + '"');
            }
        });
        csv.push(headerData.join(DELIMITADOR));
    }

    // 2. EXTRAER DATOS DE FILAS (TBODY)
    let filas = tabla.querySelectorAll('tbody tr');
    
    for (let i = 0; i < filas.length; i++) {
        if (filas[i].style.display === 'none') continue; 
        
        let celdas = filas[i].cells;
        let filaDatos = [];
        
        // El bucle va hasta celdas.length - 1 para OMITIR la última columna (Acciones)
        for (let j = 0; j < celdas.length - 1; j++) {
            // Asegurarse de que cada valor esté en comillas y limpio
            filaDatos.push('"' + celdas[j].innerText.trim() + '"');
        }
        csv.push(filaDatos.join(DELIMITADOR));
    }

    // 3. GENERAR Y DESCARGAR CSV CON CODIFICACIÓN UTF-8 (BOM)
    let csvString = csv.join("\n");
    let a = document.createElement('a');
    
    // Usar Blob para incluir el BOM (\uFEFF) para la correcta codificación UTF-8
    let blob = new Blob(["\uFEFF" + csvString], { type: 'text/csv;charset=utf-8;' });
    a.href = URL.createObjectURL(blob);
    
    a.download = 'asistencias.csv';
    
    // Disparar la descarga
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
}
    </script>
</head>
<body>
<h2>Registro de Asistencias</h2>

<div class="dashboard">
    <div class="card"><h3>Total de Asistencias</h3><p id="total">0</p></div>
    <div class="card"><h3>Presentes</h3><p id="presentes">0</p></div>
    <div class="card"><h3>Tardanzas</h3><p id="tardanzas">0</p></div>
    <div class="card"><h3>Faltas</h3><p id="faltas">0</p></div>
</div>

<button class="boton-crear" onclick="abrirModal()">Crear Asistencia</button>

<div style="display:flex; gap:10px; margin-bottom:10px;">
    <input type="number" id="buscarId" placeholder="Buscar por ID Conductor" style="padding:8px; border-radius:5px; border:1px solid #ccc;">
    <button class="boton-crear" onclick="buscarPorId()">Buscar</button>
    <button class="boton-crear" onclick="exportarExcel()">Exportar a Excel</button>
</div>

<div id="modalCrear" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Registrar Asistencia</h3>
            <span class="close" onclick="cerrarModal()">&times;</span>
        </div>
        <input type="number" id="idConductor" placeholder="ID Conductor" required>
        <input type="date" id="fecha" required>
        <input type="time" id="horaEntrada" required>
        <input type="time" id="horaSalida">
        <textarea id="observacion" placeholder="Observación"></textarea>
        <button onclick="registrarAsistencia()">Guardar</button>
    </div>
</div>

<table id="tablaAsistencia">
    <thead>
        <tr>
            <th>ID Asistencia</th>
            <th>ID Conductor</th>
            <th>Fecha</th>
            <th>Hora Entrada</th>
            <th>Hora Salida</th>
            <th>Estado</th>
            <th>Observación</th>
        </tr>
    </thead>
    <tbody>
        <tr><td colspan="7" class="cargando">Cargando datos...</td></tr>
    </tbody>
</table>
</body>
</html>
