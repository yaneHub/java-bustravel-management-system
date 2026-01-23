<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Mantenimientos</title>

    <!-- Bootstrap y jQuery -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

    <style>
        body {
            background-color: #fff;
            font-family: "Segoe UI", Arial, sans-serif;
        }
        h2 {
            color: #1976D2;
            font-weight: 600;
            text-align: center;
            margin: 2rem 0 1.5rem;
        }
        .card {
            border-radius: 1rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            max-width: 95%;
            margin: 0 auto;
            padding: 1.5rem;
        }
        thead {
            background: #1976D2;
            color: white;
        }
        tr:hover {
            background-color: #f3f8ff;
        }
    </style>
</head>

<body>
    <h2>Gestión de Mantenimientos</h2>

    <div class="container mb-3">
        <input type="text" id="busqueda" class="form-control"
               placeholder="Buscar por tipo o estado...">
    </div>

    <div class="text-center mb-3">
        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalMantenimiento" onclick="limpiarModal()">
            ➕ Registrar Mantenimiento
        </button>
    </div>

    <div class="card">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>ID Vehículo</th>
                        <th>Fecha</th>
                        <th>Tipo</th>
                        <th>Descripción</th>
                        <th>Costo</th>
                        <th>Estado</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody id="tbodyMantenimientos">
                    <tr>
                        <td colspan="8" class="text-center text-muted">Cargando mantenimientos...</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal Registrar / Editar -->
    <div class="modal fade" id="modalMantenimiento" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

          <div class="modal-header bg-primary text-white">
            <h5 class="modal-title">Registrar Mantenimiento</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>

          <div class="modal-body">
            <form id="formMantenimiento">
              <input type="hidden" id="idMantenimiento">

              <div class="mb-3">
                <label class="form-label">ID Vehículo:</label>
                <input type="number" class="form-control" id="idVehiculo" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Fecha:</label>
                <input type="date" class="form-control" id="fecha" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Tipo:</label>
                <input type="text" class="form-control" id="tipo" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Descripción:</label>
                <textarea class="form-control" id="descripcion" rows="3"></textarea>
              </div>

              <div class="mb-3">
                <label class="form-label">Costo (S/):</label>
                <input type="number" class="form-control" id="costo" step="0.01" required>
              </div>

              <div class="mb-3">
                <label class="form-label">Estado:</label>
                <select class="form-select" id="estado">
                  <option value="Pendiente">Pendiente</option>
                  <option value="En proceso">En proceso</option>
                  <option value="Finalizado">Finalizado</option>
                </select>
              </div>
            </form>
          </div>

          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
            <button type="button" class="btn btn-success" onclick="guardar()">Guardar ✅</button>
          </div>
        </div>
      </div>
    </div>

    <script>
    let todosMantenimientos = [];

    $(document).ready(function () {
        cargarMantenimientos();

        $("#busqueda").on("keyup", function () {
            let texto = $(this).val().trim().toLowerCase();

            if (texto === "") {
                mostrarMantenimientos(todosMantenimientos);
                return;
            }

            let filtrado = todosMantenimientos.filter(m =>
                (m.tipo || "").toLowerCase().includes(texto) ||
                (m.estado || "").toLowerCase().includes(texto)
            );

            mostrarMantenimientos(filtrado);
        });
    });

    function mostrarMantenimientos(lista) {
        if (!Array.isArray(lista) || lista.length === 0) {
            $("#tbodyMantenimientos").html(`
                <tr><td colspan="8" class="text-center text-muted">No hay mantenimientos.</td></tr>
            `);
            return;
        }

        let filas = "";
        lista.forEach(m => {
        	filas += '<tr>' +
            '<td>' + m.idMantenimiento + '</td>' +
            '<td>' + m.idVehiculo + '</td>' +
            '<td>' + m.fecha + '</td>' +
            '<td>' + m.tipo + '</td>' +
            '<td>' + m.descripcion + '</td>' +
            '<td>' + m.costo + '</td>' +
            '<td>' + m.estado + '</td>' +
            '<td class="text-center">' +
                '<button class="btn btn-sm btn-warning me-1" onclick="editar(' + m.idMantenimiento + ')">Editar</button>' +
                '<button class="btn btn-sm btn-danger" onclick="eliminar(' + m.idMantenimiento + ')">Eliminar</button>' +
            '</td>' +
        '</tr>';
        });

        console.log("HTML generado corregido:", filas);
        $("#tbodyMantenimientos").html(filas);
    }

    function limpiarModal() {
        $("#formMantenimiento")[0].reset();
        $("#idMantenimiento").val("");
        $(".modal-title").text("Registrar Mantenimiento");
    }

    function cargarMantenimientos() {
        $.ajax({
            url: "http://localhost:8080/Gestion_Transporte/api/Mantenimiento/Listar",
            type: "GET",
            dataType: "json",
            success: function (data) {
                console.log("✅ Mantenimientos recibidos:", data);
                todosMantenimientos = Array.isArray(data) ? data : [];
                mostrarMantenimientos(todosMantenimientos);
            },
            error: function (xhr, status, error) {
                console.error("❌ Error al listar mantenimientos:", error);
                console.log("HTML generado:", filas)
                $("#tbodyMantenimientos").html(`
                    <tr><td colspan="8" class="text-center text-danger">Error al cargar los mantenimientos.</td></tr>
                `);
            }
        });
    }

    function guardar() {
        let mantenimiento = {
            idMantenimiento: $("#idMantenimiento").val() || null,
            idVehiculo: parseInt($("#idVehiculo").val()),
            fecha: $("#fecha").val(), // yyyy-MM-dd
            tipo: $("#tipo").val(),
            descripcion: $("#descripcion").val(),
            costo: parseFloat($("#costo").val()),
            estado: $("#estado").val()
        };

        // Determinar URL y método
        let url = mantenimiento.idMantenimiento
            ? "http://localhost:8080/Gestion_Transporte/api/Mantenimiento/" + mantenimiento.idMantenimiento
            : "http://localhost:8080/Gestion_Transporte/api/Mantenimiento";

        let tipo = mantenimiento.idMantenimiento ? "PUT" : "POST";

        $.ajax({
            url: url,
            type: tipo,
            contentType: "application/json",
            data: JSON.stringify(mantenimiento),
            success: function () {
                alert(mantenimiento.idMantenimiento ? "✅ Mantenimiento actualizado" : "✅ Mantenimiento registrado");
                const modal = bootstrap.Modal.getInstance(document.getElementById("modalMantenimiento"));
                if (modal) modal.hide();
                $("#formMantenimiento")[0].reset();
                cargarMantenimientos();
            },
            error: function (xhr, status, error) {
                console.error("❌ Error al guardar mantenimiento:", error);
                alert("Error al guardar el mantenimiento.");
            }
        });
    }

    function editar(id) {
        $.ajax({
            url: "http://localhost:8080/Gestion_Transporte/api/Mantenimiento/" + id,
            type: "GET",
            dataType: "json",
            success: function (m) {
                $("#idMantenimiento").val(m.idMantenimiento);
                $("#idVehiculo").val(m.idVehiculo);
                $("#fecha").val(m.fecha);
                $("#tipo").val(m.tipo);
                $("#descripcion").val(m.descripcion);
                $("#costo").val(m.costo);
                $("#estado").val(m.estado);
                $(".modal-title").text("Editar Mantenimiento");
                let modal = new bootstrap.Modal(document.getElementById("modalMantenimiento"));
                modal.show();
            },
            error: function (xhr, status, error) {
                console.error("❌ Error al obtener mantenimiento:", error);
                alert("Error al cargar los datos del mantenimiento.");
            }
        });
    }

    function eliminar(id) {
        if (!confirm("¿Seguro de eliminar este mantenimiento?")) return;
        $.ajax({
            url: "http://localhost:8080/Gestion_Transporte/api/Mantenimiento/" + id,
            type: "DELETE",
            success: function () {
                alert("✅ Mantenimiento eliminado correctamente");
                cargarMantenimientos();
            },
            error: function (xhr, status, error) {
                console.error("❌ Error al eliminar mantenimiento:", error);
                alert("Error al eliminar el mantenimiento.");
            }
        });
    }
</script>
    

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
