<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    Integer idConductor = (Integer) session.getAttribute("idConductor");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Asistencias por Conductor</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background-color: #f0f4f8; 
            margin:0; padding:20px; 
        }
        h2 { 
            text-align:center; 
            color:#13293E; 
            margin-bottom:25px; 
        }
        table { 
            width:100%; 
            border-collapse:collapse; 
            border-radius:10px; 
            overflow:hidden; 
            box-shadow:0 2px 10px rgba(0,0,0,0.1); 
            background-color:white; 
        }
        thead { 
            background-color:#5A2E0B; 
            color:white; 
        }
        th, td { 
            padding:12px; 
            text-align:center; 
        }
        tbody tr:nth-child(even) { background-color:#f9f9f9; }
        tbody tr:hover { background-color:#d9e4f5; transition:0.3s; }
        .estado-presente { color:green; font-weight:bold; }
        .estado-tarde { color:orange; font-weight:bold; }
        .estado-falta { color:red; font-weight:bold; }
        .cargando { text-align:center; font-style:italic; color:#555; }
        
        .boton-crear { 
            background-color:#5A2E0B; 
            color:white; 
            padding:10px 18px; 
            border:none; 
            border-radius:5px; 
            cursor:pointer; 
            font-weight:bold;
            transition:0.3s; 
        }
        .boton-crear:hover { background-color:#5A2E0B; }

        .contenedor-botones {
            display:flex; 
            justify-content: space-between;
            margin-bottom:20px; 
        }

        .modal { 
            display:none; 
            position:fixed; 
            z-index:1000; 
            left:0; top:0; 
            width:100%; height:100%; 
            overflow:auto; 
            background-color:rgba(0,0,0,0.5); 
        }
        .modal-content { 
            background-color:#fefefe; 
            margin:8% auto; 
            padding:25px; 
            border-radius:10px; 
            width:400px; 
            box-shadow:0 4px 12px rgba(0,0,0,0.3); 
        }
        .modal-header { 
            display:flex; 
            justify-content:space-between; 
            align-items:center; 
            margin-bottom:15px; 
        }
        .close { cursor:pointer; font-size:22px; font-weight:bold; }
        .modal input, .modal textarea { 
            width:100%; padding:10px; margin-bottom:12px; 
            border-radius:5px; border:1px solid #ccc; 
            font-size:14px;
        }
        .modal button { width:100%; }
    </style>

    <script>
        const idConductor = <%= idConductor %>;

        async function cargarAsistencias() {
            try {
                const respuesta = await fetch('http://localhost:8080/Gestion_Transporte/api/Asistencia/Listar/' + idConductor);
                const datos = await respuesta.json();

                const tabla = document.getElementById('tablaAsistencia').getElementsByTagName('tbody')[0];
                tabla.innerHTML = '';

                if(datos.length === 0) {
                    tabla.innerHTML = '<tr><td colspan="6" class="cargando">No hay registros de asistencias.</td></tr>';
                }

                datos.forEach(a => {
                    const fila = tabla.insertRow();
                    fila.insertCell(0).textContent = a.idAsistencia;
                    fila.insertCell(1).textContent = a.fecha || '';
                    fila.insertCell(2).textContent = a.horaEntrada || '';
                    fila.insertCell(3).textContent = a.horaSalida || '';
                    
                    const estadoCell = fila.insertCell(4);
                    estadoCell.textContent = a.estadoAsistencia || '';
                    if(a.estadoAsistencia === 'Presente') estadoCell.className = 'estado-presente';
                    else if(a.estadoAsistencia === 'Tarde') estadoCell.className = 'estado-tarde';
                    else if(a.estadoAsistencia === 'Falta') estadoCell.className = 'estado-falta';

                    fila.insertCell(5).textContent = a.observacion || '';
                });

            } catch (error) {
                console.error('Error al cargar asistencias:', error);
                const tabla = document.getElementById('tablaAsistencia').getElementsByTagName('tbody')[0];
                tabla.innerHTML = '<tr><td colspan="6" class="cargando">Error al cargar los datos.</td></tr>';
            }
        }

        function abrirModal() { document.getElementById('modalCrear').style.display = 'block'; }
        function cerrarModal() { document.getElementById('modalCrear').style.display = 'none'; }

        async function registrarAsistencia() {
            const asistencia = {
                idConductor: idConductor,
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

                if(respuesta.ok) {
                    const data = await respuesta.json().catch(() => ({}));
                    alert(data.mensaje || "Asistencia registrada correctamente");
                    cerrarModal();
                    cargarAsistencias();
                } else {
                    const errorText = await respuesta.text();
                    throw new Error(errorText);
                }
            } catch(error) {
                console.error("Error al registrar asistencia:", error);
                alert("⚠️ Error al registrar asistencia");
            }
        }

        function exportarExcel() {
            let tabla = document.getElementById('tablaAsistencia');
            let filas = tabla.querySelectorAll('tbody tr');
            let csv = [];

            for(let i = 0; i < filas.length; i++){
                if(filas[i].style.display === 'none') continue;
                let celdas = filas[i].cells;
                let filaDatos = [];
                for(let j = 0; j < celdas.length; j++){
                    filaDatos.push('"' + celdas[j].innerText + '"');
                }
                csv.push(filaDatos.join(','));
            }

            let csvString = csv.join("\n");
            let a = document.createElement('a');
            a.href = 'data:text/csv;charset=utf-8,' + encodeURIComponent(csvString);
            a.download = 'asistencias_conductor.csv';
            a.click();
        }

        window.onload = () => cargarAsistencias();
    </script>
</head>
<body>
<h2>Asistencias por Conductor</h2>

<div class="contenedor-botones">
    <button class="boton-crear" onclick="abrirModal()">Crear Asistencia</button>
    <button class="boton-crear" onclick="exportarExcel()">Exportar a Excel</button>
</div>

<div id="modalCrear" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Registrar Asistencia</h3>
            <span class="close" onclick="cerrarModal()">&times;</span>
        </div>
        <input type="date" id="fecha" required>
        <input type="time" id="horaEntrada" required>
        <input type="time" id="horaSalida">
        <textarea id="observacion" placeholder="Observación"></textarea>
        <button class="boton-crear" onclick="registrarAsistencia()">Guardar</button>
    </div>
</div>

<table id="tablaAsistencia">
    <thead>
        <tr>
            <th>ID Asistencia</th>
            <th>Fecha</th>
            <th>Hora Entrada</th>
            <th>Hora Salida</th>
            <th>Estado</th>
            <th>Observación</th>
        </tr>
    </thead>
    <tbody>
        <tr><td colspan="6" class="cargando">Cargando datos...</td></tr>
    </tbody>
</table>
</body>
</html>
