<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Mis Rutas y Horarios</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
  <style>
   
    .card {
      border: none;
      border-radius: 1rem;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    .card-header {
      font-weight: 600;
      font-size: 1.1rem;
    }
    h2 {
      font-weight: 700;
      color: #0d6efd;
    }
    .list-group-item strong {
      color: #0d6efd;
    }
    .spinner {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 80px;
    }
  </style>
</head>
<body>

<%
  HttpSession sesion = request.getSession(false);
  if (sesion == null || sesion.getAttribute("idConductor") == null) {
%>
  <div class="container mt-5 text-center">
    <div class="alert alert-danger shadow-sm p-4 rounded-3">
      ⚠️ No tienes sesión activa. <a href="login.jsp" class="alert-link">Inicia sesión aquí</a>.
    </div>
  </div>
<%
    return;
  }
  int idConductor = (int) sesion.getAttribute("idConductor");
%>

<div class="container py-5">
  <div class="text-center mb-5">
    <h2><i class="bi bi-bus-front-fill me-2"></i>Mis Rutas y Horarios</h2>
    <p class="text-muted">Consulta tus rutas asignadas y horarios de trabajo</p>
  </div>

  <div class="row g-4">
    <!-- Rutas -->
    <div class="col-md-6">
      <div class="card">
        <div class="card-header bg-primary text-white">
          <i class="bi bi-geo-alt-fill me-1"></i>Ruta Asignada
        </div>
        <div class="card-body" id="rutasContainer">
          <div class="spinner">
            <div class="spinner-border text-primary" role="status"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Horarios -->
    <div class="col-md-6">
      <div class="card">
        <div class="card-header bg-primary text-white">
          <i class="bi bi-clock-history me-1"></i>Mi Horario
        </div>
        <div class="card-body" id="horariosContainer">
          <div class="spinner">
            <div class="spinner-border text-primary" role="status"></div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", function() {
    const idConductor = <%= idConductor %>;
    console.log("🆔 ID Conductor:", idConductor);

    const rutaContainer = document.getElementById("rutasContainer");
    const horarioContainer = document.getElementById("horariosContainer");

    // 🚌 Cargar Rutas
    fetch(`http://localhost:8080/Gestion_Transporte/api/Ruta/ListarPorConductor/${idConductor}`)
        .then(res => res.json())
        .then(data => {
            console.log("📦 Rutas:", data);
            rutaContainer.innerHTML = "";

            if (!data || data.length === 0) {
                rutaContainer.innerHTML = `<p class="text-danger text-center">No tienes rutas asignadas.</p>`;
                return;
            }

            data.forEach(r => {
                rutaContainer.innerHTML += `
                    <div class="card mb-3 border-0 shadow-sm">
                      <div class="card-body">
                        <h5 class="text-primary fw-bold mb-2"><i class="bi bi-signpost"></i> ${"${r.nombreRuta ? r.nombreRuta : (r.nombre || 'Sin nombre')}"}</h5>
                        <p><i class="bi bi-geo-alt-fill text-primary"></i> <strong>Origen:</strong> ${"${r.origen || 'No definido'}"}</p>
                        <p><i class="bi bi-flag-fill text-success"></i> <strong>Destino:</strong> ${"${r.destino || 'No definido'}"}</p>
                        <p><i class="bi bi-map-fill text-warning"></i> <strong>Paraderos:</strong> ${"${r.paraderos || 'No registrado'}"}</p>
                        <p><i class="bi bi-rulers text-info"></i> <strong>Distancia:</strong> ${"${r.distancia ? r.distancia : 'N/A'}"} km</p>
                        <p><i class="bi bi-clock-history text-danger"></i> <strong>Duración:</strong> ${"${r.duracionEstimada || 'N/A'}"}</p>
                      </div>
                    </div>
                `;
            });
        })
        .catch(err => {
            console.error("❌ Error al cargar rutas:", err);
            rutaContainer.innerHTML = `<p class="text-danger text-center">Error al cargar rutas.</p>`;
        });

    // 🕒 Cargar Horarios
    fetch(`http://localhost:8080/Gestion_Transporte/api/HorarioConductor/ListarPorConductor/${idConductor}`)
        .then(res => res.json())
        .then(data => {
            console.log("📦 Horarios:", data);
            horarioContainer.innerHTML = "";

            if (!data || data.length === 0) {
                horarioContainer.innerHTML = `<p class="text-danger text-center">No tienes horarios asignados.</p>`;
                return;
            }

            data.forEach(h => {
                horarioContainer.innerHTML += `
                    <div class="card mb-3 border-0 shadow-sm">
                      <div class="card-body">
                        <p><i class="bi bi-calendar3 text-primary"></i> <strong>Fecha:</strong> ${"${h.fecha || h.dia || 'N/A'}"}</p>
                        <p><i class="bi bi-clock-fill text-success"></i> <strong>Hora Entrada:</strong> ${"${h.horaEntrada || h.horaInicio || 'N/A'}"}</p>
                        <p><i class="bi bi-clock text-danger"></i> <strong>Hora Salida:</strong> ${"${h.horaSalida || h.horaFin || 'N/A'}"}</p>
                        <p><i class="bi bi-person-workspace text-warning"></i> <strong>Turno:</strong> ${"${h.turno || 'N/A'}"}</p>
                      </div>
                    </div>
                `;
            });
        })
        .catch(err => {
            console.error("❌ Error al cargar horarios:", err);
            horarioContainer.innerHTML = `<p class="text-danger text-center">Error al cargar horarios.</p>`;
        });
});
</script>

</body>
</html>
