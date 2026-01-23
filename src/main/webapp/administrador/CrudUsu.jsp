<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background-color: #fff;
            font-family: "Segoe UI", sans-serif;
        }
        h2 {
            font-weight: 600;
            margin-bottom: 1.5rem;
        }
        .table {
            border-radius: 0.75rem;
            overflow: hidden;
        }
        .table thead {
            background-color: #f8f9fa;
            font-weight: 600;
        }
        .btn {
            border-radius: 0.5rem;
        }
        .btn-warning {
            color: #fff;
        }
        .card {
            border-radius: 1rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>
<div class="container py-5">
    <div class="card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2 class="mb-0">Gestión de Usuarios</h2>
            <button class="btn btn-primary" id="btnNuevo">Nuevo Usuario</button>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>ID</th>
                    <th>Correo</th>
                    <th>Rol</th>
                    <th>Estado</th>
                    <th class="text-center">Acciones</th>
                </tr>
                </thead>
                <tbody id="tablaUsuarios">
                    <tr>
                        <td colspan="5" class="text-center text-muted">Cargando usuarios...</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="modalUsuario" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Registrar / Editar Usuario</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
      </div>
      <div class="modal-body">
        <form id="formUsuario">
          <input type="hidden" id="idUsuario">
          
          <div class="mb-3">
            <label for="correo" class="form-label">Correo</label>
            <input type="email" class="form-control" id="correo" required>
          </div>

          <div class="mb-3">
            <label for="clave" class="form-label">Clave</label>
            <input type="password" class="form-control" id="clave" placeholder="••••••••" required>
          </div>

          <div class="mb-3">
            <label for="rol" class="form-label">Rol</label>
            <select class="form-select" id="rol" required>
              <option value="">Seleccione</option>
              <option value="Administrador">Administrador</option>
              <option value="Conductor">Conductor</option>
            </select>
          </div>

          <div class="mb-3">
            <label for="estado" class="form-label">Estado</label>
            <select class="form-select" id="estado" required>
              <option value="Activo">Activo</option>
              <option value="Inactivo">Inactivo</option>
            </select>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="button" class="btn btn-primary" id="btnGuardar">Guardar</button>
      </div>
    </div>
  </div>
</div>

<!-- Script principal -->
<script>
$(document).ready(function () {
    listarUsuarios();

    $("#btnNuevo").click(function() {
        $("#idUsuario").val("");
        $("#formUsuario")[0].reset();
        $("#modalUsuario .modal-title").text("Registrar Usuario");
        $("#modalUsuario").modal("show");
    });

    $("#btnGuardar").click(function() {
        guardarUsuario();
    });
});

function listarUsuarios() {
    $.ajax({
        url: "http://localhost:8080/Gestion_Transporte/api/Usuario/Listar",
        type: "GET",
        dataType: "json",
        success: function (data) {
            console.log("✅ Datos recibidos del servidor:", data);

            if (!Array.isArray(data) || data.length === 0) {
                $("#tablaUsuarios").html(`
                    <tr>
                        <td colspan="5" class="text-center text-muted">
                            No hay usuarios registrados.
                        </td>
                    </tr>
                `);
                return;
            }

            let filas = "";

            data.forEach(function(u) {
                filas += "<tr>" +
                    "<td>" + (u.idUsuario ?? '') + "</td>" +
                    "<td>" + (u.correo ?? '') + "</td>" +
                    "<td>" + (u.rol ?? '') + "</td>" +
                    "<td>" + (u.estado ?? '') + "</td>" +
                    "<td class='text-center'>" +
                        "<button class='btn btn-sm btn-warning me-1' " +
                            "onclick='editarUsuario(" + u.idUsuario + ", \"" + u.correo + "\", \"" + u.rol + "\", \"" + u.estado + "\")'>Editar</button>" +
                        "<button class='btn btn-sm btn-danger' " +
                            "onclick='eliminarUsuario(" + u.idUsuario + ")'>Eliminar</button>" +
                    "</td>" +
                "</tr>";
            });

            $("#tablaUsuarios").html(filas);
        },
        error: function (xhr, status, error) {
            console.error("❌ Error al listar usuarios:", error);
            $("#tablaUsuarios").html(`
                <tr>
                    <td colspan="5" class="text-center text-danger">
                        Error al cargar usuarios. Verifica la conexión con el servidor.
                    </td>
                </tr>
            `);
        }
    });
}

$("#btnNuevo").click(function () {
    limpiarFormulario();
    $("#modalUsuario").modal("show");
});

$("#btnGuardar").click(function () {
    guardarUsuario();
});

function editarUsuario(id, correo, rol, estado) {
    $("#idUsuario").val(id);
    $("#correo").val(correo);
    $("#rol").val(rol);
    $("#estado").val(estado);
    $("#clave").val(""); // 🔒 no mostramos la clave existente
    $("#modalUsuario").modal("show");
}

function guardarUsuario() {
    const usuario = {
        idUsuario: $("#idUsuario").val() || null,
        correo: $("#correo").val(),
        clave: $("#clave").val(), // ✅ se envía al backend
        rol: $("#rol").val(),
        estado: $("#estado").val()
    };

    const metodo = usuario.idUsuario ? "PUT" : "POST";
    const url = usuario.idUsuario
        ? "http://localhost:8080/Gestion_Transporte/api/Usuario/" + usuario.idUsuario
        : "http://localhost:8080/Gestion_Transporte/api/Usuario";

    $.ajax({
        url: url,
        type: metodo,
        contentType: "application/json",
        data: JSON.stringify(usuario),
        success: function () {
            $("#modalUsuario").modal("hide");
            listarUsuarios();
        },
        error: function (xhr) {
            console.error("❌ Error al guardar usuario:", xhr.responseText);
            alert("Error al guardar usuario");
        }
    });
}

function eliminarUsuario(id) {
    if (!confirm("¿Deseas eliminar este usuario?")) return;

    $.ajax({
        url: "http://localhost:8080/Gestion_Transporte/api/Usuario/" + id,
        type: "DELETE",
        success: function () {
            listarUsuarios();
        },
        error: function (xhr) {
            console.error("❌ Error al eliminar usuario:", xhr.responseText);
            alert("Error al eliminar usuario");
        }
    });
}

function limpiarFormulario() {
    $("#formUsuario")[0].reset();
    $("#idUsuario").val("");
}
</script>

</body>
</html>
