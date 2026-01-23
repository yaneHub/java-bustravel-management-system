<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Rutas y Horarios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link  
    rel="stylesheet"
    href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"
/>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    
    <style>
        body { background: #f8f9fa; }
        .card { border-radius: 12px; }
        .titulo { font-weight: 700; color: #0d6efd; }
        .mapa-simulado {
            height: 350px;
            background: url('https://cdn.pixabay.com/photo/2017/01/31/14/51/map-2023518_1280.png') center/cover;
            border-radius: 15px;
            border: 2px solid #0d6efd;
        }
    </style>
</head>
<body>
<div class="container py-5">
    <h2 class="text-center titulo mb-4">Gestión de Rutas y Horarios</h2>

    <!-- FORMULARIO RUTA -->
    <div class="card p-4 mb-4 shadow-sm">
    <h5 class="mb-3">Registrar Nueva Ruta</h5>
    <form id="formRuta">
        <div class="row">
            <div class="col-md-6 mb-3">
                <label>Nombre de la Ruta</label>
                <input type="text" id="nombreRuta" class="form-control" required>
            </div>
            <div class="col-md-6 mb-3">
                <label>Paraderos (separados por coma)</label>
                <input type="text" id="paraderos" class="form-control" required>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4 mb-3">
                <label>Origen</label>
                <input type="text" id="origen" class="form-control" required>
            </div>
            <div class="col-md-4 mb-3">
                <label>Destino</label>
                <input type="text" id="destino" class="form-control" required>
            </div>
            <div class="col-md-2 mb-3">
                <label>Distancia (km)</label>
                <input type="number" id="distancia" class="form-control" required>
            </div>
            <div class="col-md-2 mb-3">
                <label>Duración Estimada</label>
                <input type="time" id="duracion" class="form-control" required>
            </div>
        </div>
        <button type="submit" class="btn btn-primary">Guardar Ruta</button>
    </form>
</div>


    <!-- ASIGNACIÓN RUTA -->
    <div class="card p-4 mb-4 shadow-sm">
        <h5 class="mb-3">Asignar Ruta a Conductor y Vehículo</h5>
        <form id="formAsignacion">
            <div class="row">
                <div class="col-md-3 mb-3">
                    <label>Conductor</label>
                    <select id="conductor" class="form-select"></select>
                </div>
                <div class="col-md-3 mb-3">
                    <label>Vehículo</label>
                    <select id="vehiculo" class="form-select"></select>
                </div>
                <div class="col-md-3 mb-3">
                    <label>Ruta</label>
                    <select id="ruta" class="form-select"></select>
                </div>
                <div class="col-md-3 mb-3">
                    <label>Fecha</label>
                    <input type="date" id="fecha" class="form-control">
                </div>
            </div>
            <div class="row">
                <div class="col-md-3 mb-3">
                    <label>Turno</label>
                    <select id="turno" class="form-select">
                        <option value="Mañana">Mañana</option>
                        <option value="Tarde">Tarde</option>
                        <option value="Noche">Noche</option>
                    </select>
                </div>
            </div>
            <button type="submit" class="btn btn-success">Asignar Ruta</button>
        </form>
    </div>

    <!-- TABLA DE ASIGNACIONES -->
    <div class="card shadow-sm p-4 mb-4">
        <h5 class="mb-3">Asignaciones Actuales</h5>
        <table class="table table-hover align-middle">
            <thead class="table-primary">
            <tr>
                <th>ID</th>
                <th>Conductor</th>
                <th>Vehículo</th>
                <th>Ruta</th>
                <th>Fecha</th>
                <th>Turno</th>
                <th>Estado</th>
            </tr>
            </thead>
            <tbody id="tablaAsignaciones">
            <tr><td colspan="7" class="text-center text-muted">Cargando...</td></tr>
            </tbody>
        </table>
    </div>

    <!-- MAPA -->
    <div class="card shadow-sm p-4">
        <h5 class="mb-3">Ubicación de Conductores</h5>
       <div id="mapConductores" style="
    height: 350px;
    border-radius: 15px;
    border: 2px solid #0d6efd;
"></div>

        <small class="text-muted">Mapa ilustrativo: ubicación de rutas y vehículos</small>
    </div>
</div>

<script type="text/javascript">
    // Variables globales
    let mapConductores = {};
    let mapVehiculos = {};
    let mapRutas = {};

    async function cargarDatos() {
        const conductores = await fetch("http://localhost:8080/Gestion_Transporte/api/Crud/Listado").then(r => r.json());
        const vehiculos = await fetch("http://localhost:8080/Gestion_Transporte/api/Vehiculo/Listar").then(r => r.json());
        const rutas = await fetch("http://localhost:8080/Gestion_Transporte/api/Ruta/Listar").then(r => r.json());

        // Llenar selects
        conductores.forEach(c => {
            document.getElementById("conductor").innerHTML += `<option value="\${c.idConductor}">\${c.nombre}</option>`;
            mapConductores[c.idConductor] = c.nombre;
        });
        vehiculos.forEach(v => {
            document.getElementById("vehiculo").innerHTML += `<option value="\${v.idVehiculo}">\${v.placa}</option>`;
            mapVehiculos[v.idVehiculo] = v.placa;
        });
        rutas.forEach(r => {
            document.getElementById("ruta").innerHTML += `<option value="\${r.idRuta}">\${r.nombreRuta}</option>`;
            mapRutas[r.idRuta] = r.nombreRuta + " (" + r.origen + " → " + r.destino + ")";
        });

        console.log("✅ Conductores:", conductores);
        console.log("✅ Vehiculos:", vehiculos);
        console.log("✅ Rutas:", rutas);
    }
    //
    document.getElementById("formRuta").addEventListener("submit", async (e) => {
    e.preventDefault();

    const ruta = {
        nombreRuta: document.getElementById("nombreRuta").value,
        paraderos: document.getElementById("paraderos").value,
        origen: document.getElementById("origen").value,
        destino: document.getElementById("destino").value,
        distancia: parseFloat(document.getElementById("distancia").value),
        duracionEstimada: document.getElementById("duracion").value
    };

    const res = await fetch("http://localhost:8080/Gestion_Transporte/api/Ruta", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(ruta)
    });

    if (res.ok) {
        alert("Ruta registrada correctamente");
        cargarDatos(); // refresca los selects
    } else {
        alert("Error al registrar ruta");
    }
});


    async function cargarAsignaciones() {
        const res = await fetch("http://localhost:8080/Gestion_Transporte/api/AsignacionRuta/Listar");
        const data = await res.json();
        const tbody = document.getElementById("tablaAsignaciones");
        tbody.innerHTML = "";

        data.forEach(a => {
            console.log("✅ Asignación individual:", a);
            tbody.innerHTML += `
                <tr>
                    <td>\${a.idAsignacion}</td>
                    <td>\${mapConductores[a.idConductor] || ("ID " + a.idConductor)}</td>
                    <td>\${mapVehiculos[a.idVehiculo] || ("ID " + a.idVehiculo)}</td>
                    <td>\${mapRutas[a.idRuta] || ("ID " + a.idRuta)}</td>
                    <td>\${a.fecha}</td>
                    <td>\${a.turno}</td>
                    <td>\${a.estado}</td>
                </tr>
            `;
        });
    }

    // Ejecutar al cargar
    cargarDatos().then(cargarAsignaciones);

    // Formulario asignación
    document.getElementById("formAsignacion").addEventListener("submit", async function(e) {
        e.preventDefault();
        const asignacion = {
            idConductor: parseInt(document.getElementById("conductor").value),
            idVehiculo: parseInt(document.getElementById("vehiculo").value),
            idRuta: parseInt(document.getElementById("ruta").value),
            fecha: document.getElementById("fecha").value,
            turno: document.getElementById("turno").value,
            estado: "Activo"
        };
        const res = await fetch("http://localhost:8080/Gestion_Transporte/api/AsignacionRuta", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(asignacion)
        });
        if(res.ok) {
            alert("Asignación registrada");
            cargarAsignaciones();
        } else {
            alert("Error al registrar asignación");
        }
    });
    
</script>
<script>
document.addEventListener("DOMContentLoaded", function () {

    // 1️⃣ Crear el mapa
    var map = L.map("mapConductores").setView([-12.0464, -77.0428], 13);

    // 2️⃣ Capa base (OpenStreetMap)
    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
        attribution: "&copy; OpenStreetMap contributors"
    }).addTo(map);

    // 3️⃣ Puntos de ejemplo (puedes cambiar luego por datos reales)
    var conductores = [
        { lat: -12.0531, lng: -77.0333, nombre: "Conductor 1 - Plaza San Martín" },
        { lat: -12.0458, lng: -77.0305, nombre: "Conductor 2 - Plaza Mayor" },
        { lat: -12.1200, lng: -77.0300, nombre: "Conductor 3 - Miraflores" }
    ];

    // 4️⃣ Agregar marcadores
    conductores.forEach(c => {
        L.marker([c.lat, c.lng])
            .addTo(map)
            .bindPopup(c.nombre);
    });

});
</script>

</body>
</html>
