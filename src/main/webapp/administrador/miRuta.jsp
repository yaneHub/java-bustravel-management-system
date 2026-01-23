<%@ page contentType="text/html; charset=UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Listado de Rutas y Horarios</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4">
  <h2 class="text-center mb-4 text-primary">Listado de Rutas y Horarios</h2>

  <div class="row">
    <div class="col-md-6">
      <div class="card mb-3">
        <div class="card-header bg-primary text-white">Rutas</div>
        <div class="card-body">
          <ul id="listaRutas" class="list-group">
            <li class="list-group-item text-muted">Cargando rutas...</li>
          </ul>
        </div>
      </div>
    </div>

    <div class="col-md-6">
      <div class="card mb-3">
        <div class="card-header bg-primary text-white">Horarios</div>
        <div class="card-body">
          <ul id="listaHorarios" class="list-group">
            <li class="list-group-item text-muted">Cargando horarios...</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
const URL_RUTAS = "http://localhost:8080/Gestion_Transporte/api/Ruta/Listar";
const URL_HORARIOS = "http://localhost:8080/Gestion_Transporte/api/HorarioConductor/Listar";

Promise.all([
  fetch(URL_RUTAS).then(r => r.json()),
  fetch(URL_HORARIOS).then(r => r.json())
])
.then(([rutas, horarios]) => {
  console.log("✅ Rutas cargadas:", rutas);
  console.log("✅ Horarios cargados:", horarios);

  const listaRutas = document.getElementById("listaRutas");
  const listaHorarios = document.getElementById("listaHorarios");

  listaRutas.innerHTML = "";
  rutas.forEach(r => {
    const li = document.createElement("li");
    li.className = "list-group-item";
    li.innerHTML = `
      <strong>${r.nombreRuta}</strong><br>
      Origen: ${r.origen}<br>
      Destino: ${r.destino}<br>
      Paraderos: ${r.paraderos}<br>
      Distancia: ${r.distancia} km<br>
      Duración: ${r.duracionEstimada}
    `;
    listaRutas.appendChild(li);
  });

  listaHorarios.innerHTML = "";
  horarios.forEach(h => {
    const li = document.createElement("li");
    li.className = "list-group-item";
    li.innerHTML = `
      <strong>Conductor ID:</strong> ${h.idConductor}<br>
      Fecha: ${h.fecha}<br>
      Entrada: ${h.horaEntrada}<br>
      Salida: ${h.horaSalida}<br>
      Turno: ${h.turno}
    `;
    listaHorarios.appendChild(li);
  });
})
.catch(err => {
  console.error("❌ Error al cargar datos:", err);
});
</script>
</body>
</html>
