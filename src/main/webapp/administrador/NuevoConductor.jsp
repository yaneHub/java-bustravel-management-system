<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Listado de Conductores</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script> 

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
        table {
            width: 100%;
            border-collapse: collapse;
        }
        thead {
            background: #1976D2;
            color: white;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        tr:hover {
            background-color: #f3f8ff;
        }
        .btn-danger {
            border-radius: 6px;
        }
        .text-muted {
            color: #888;
        }
    </style>
</head>

<body>
    <h2>Listado de Conductores</h2>
    
    <div class="container mb-3">
        <input type="text" id="busqueda" class="form-control"
               placeholder="Buscar por DNI o Licencia...">
    </div>
    
    <div class="text-center mb-3">
        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalAgregar" onclick="limpiarModal()">
            ➕ Registrar Conductor
        </button>
    </div>

    <div class="card">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>ID Usuario</th>
                        <th>Nombre</th>
                        <th>DNI</th>
                        <th>Licencia</th>
                        <th>Teléfono</th>
                        <th>Estado</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody id="tbodyConductores">
                    <tr>
                        <td colspan="8" class="text-center text-muted">Cargando conductores...</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    
    
    <div class="modal fade" id="modalAgregar" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">Registrar Conductor</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <form id="formRegistrar">

          <input type="hidden" id="idConductor">

          <div class="mb-3">
            <label class="form-label">ID Usuario:</label>
            <input type="number" class="form-control" id="idUsuario" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Nombre:</label>
            <input type="text" class="form-control" id="nombre" required>
          </div>

          <div class="mb-3">
            <label class="form-label">DNI:</label>
            <input type="text" class="form-control" id="dni" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Licencia:</label>
            <input type="text" class="form-control" id="licencia" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Teléfono:</label>
            <input type="text" class="form-control" id="telefono" required>
          </div>

          <div class="mb-3">
            <label class="form-label">Estado:</label>
            <select class="form-select" id="estado">
              <option value="Activo" selected>Activo</option>
              <option value="Inactivo">Inactivo</option>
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
    let todosConductores = [];

    $(document).ready(function () {
        cargarConductores();

        $("#busqueda").on("keyup", function () {
            let texto = $(this).val().trim().toLowerCase();

            if (texto === "") {
                mostrarConductores(todosConductores);
                return;
            }

            let filtrado = todosConductores.filter(c =>
                (c.dni || "").toString().toLowerCase().includes(texto) ||
                (c.licencia || "").toString().toLowerCase().includes(texto)
            );

            mostrarConductores(filtrado);
        });
    });


        function mostrarConductores(lista) {
            if (!Array.isArray(lista) || lista.length === 0) {
                $("#tbodyConductores").html(`
                    <tr>
                        <td colspan="8" class="text-center text-muted">No hay conductores.</td>
                    </tr>
                `);
                return;
            }

            let filas = "";

            lista.forEach(function(c) {
                filas += "<tr>" +
                    "<td>" + (c.idConductor ?? '') + "</td>" +
                    "<td>" + (c.idUsuario ?? '') + "</td>" +
                    "<td>" + (c.nombre ?? '') + "</td>" +
                    "<td>" + (c.dni ?? '') + "</td>" +
                    "<td>" + (c.licencia ?? '') + "</td>" +
                    "<td>" + (c.telefono ?? '') + "</td>" +
                    "<td>" + (c.estado ?? '') + "</td>" +
                    "<td class='text-center'>" +
                        "<button class='btn btn-sm btn-warning me-1' onclick='editar(" + c.idConductor + ")'>Editar</button>" +
                        "<button class='btn btn-sm btn-danger' onclick='eliminar(" + c.idConductor + ")'>Eliminar</button>" +
                    "</td>" +
                "</tr>";
            });

            $("#tbodyConductores").html(filas);
        }

        
        function limpiarModal(){
            $("#formRegistrar")[0].reset();
            $("#idConductor").val("");
            $(".modal-title").text("Registrar Conductor");
        }

        function cargarConductores() {
            $.ajax({
                url: "http://localhost:8080/Gestion_Transporte/api/Crud/Listado",
                type: "GET",
                dataType: "json",
                success: function (data) {
                    todosConductores = data;
                    mostrarConductores(todosConductores);
                },
                error: function (xhr, status, error) {
                    console.error("❌ Error al listar conductores:", error);
                    $("#tbodyConductores").html(`
                        <tr>
                            <td colspan="8" class="text-center text-danger">
                                Error al cargar la lista de conductores.
                            </td>
                        </tr>
                    `);
                    Swal.fire('Error de Carga', 'No se pudieron cargar los conductores.', 'error');
                }
            });
        }

        
        function guardar() {
             // 💡 PASO 1: Validar el formulario
            if (!$("#formRegistrar")[0].checkValidity()) {
                $("#formRegistrar")[0].reportValidity();
                return;
            }

            let idConductorVal = $("#idConductor").val();
            let isEdit = !!idConductorVal; // true si idConductor tiene valor
            let action = isEdit ? 'actualizado' : 'registrado';
            let successMessage = `El conductor ha sido ${action} correctamente.`;

            let conductor = {
                idConductor: isEdit ? parseInt(idConductorVal) : null,
                idUsuario: $("#idUsuario").val() || null,
                nombre: $("#nombre").val(),
                dni: $("#dni").val(),
                licencia: $("#licencia").val(),
                telefono: $("#telefono").val(),
                estado: $("#estado").val()
            };

            let url = isEdit
                ? "http://localhost:8080/Gestion_Transporte/api/Crud/Actualizar"
                : "http://localhost:8080/Gestion_Transporte/api/Crud/Registrar";

            let tipo = isEdit ? "PUT" : "POST";

            $.ajax({
                url: url,
                type: tipo,
                contentType: "application/json",
                data: JSON.stringify(conductor),
                
                // 1. Manejo de Éxito (Status 200/201)
                success: function () {
                    // ✅ Éxito: Registro/Actualización Correcta
                    
                    // 🛑 CORRECCIÓN CLAVE: CERRAR EL MODAL USANDO JQUERY
                    $('#modalAgregar').modal('hide'); 
                    
                    $("#formRegistrar")[0].reset();
                    cargarConductores();
                    
                    // Notificación de éxito con SweetAlert
                    Swal.fire({
                        icon: 'success',
                        title: '¡Éxito!',
                        text: successMessage,
                        timer: 1500,
                        showConfirmButton: false
                    });
                },
                
                // 2. Manejo de Errores (Cualquier Status de Error)
                error: function (xhr) { 
                    console.error("❌ Error al guardar. Estado HTTP:", xhr.status);

                    let title = 'Error al guardar';
                    let errorMessage = `Ocurrió un error al intentar ${action} el conductor.`;
                    let responseText = xhr.responseText || "";
                    
                    // 🚨 LÓGICA DE DUPLICIDAD: BUSCAR DNI y LICENCIA en la respuesta del 500
                    if (responseText.includes("Duplicate entry") && responseText.includes("'DNI'")) {
                        title = '¡DNI Duplicado!';
                        errorMessage = `El DNI **${conductor.dni}** ya se encuentra registrado.`;
                    } else if (responseText.includes("Duplicate entry") && responseText.includes("'Licencia'")) {
                        title = '¡Licencia Duplicada!';
                        errorMessage = `La Licencia **${conductor.licencia}** ya se encuentra registrada.`;
                    } else if (xhr.status === 400 || xhr.status === 409) {
                         // Si el backend se actualizara para enviar 400/409 sin mensaje de BD
                         errorMessage = `Conflicto de datos: DNI o Licencia ya existen.`;
                    }
                    
                    // Notificación de error con SweetAlert
                    Swal.fire({
                        icon: 'error',
                        title: title,
                        html: errorMessage
                    });
                    
                    // 🛑 El modal NO se cierra si hay error.
                }
            });
        }
        
        function eliminar(id) {
            Swal.fire({
                title: '¿Estás seguro?',
                text: "¡No podrás revertir esto!",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                cancelButtonColor: '#3085d6',
                confirmButtonText: 'Sí, eliminar',
                cancelButtonText: 'Cancelar'
            }).then((result) => {
                if (result.isConfirmed) {
                    $.ajax({
                        url: "http://localhost:8080/Gestion_Transporte/api/Crud/Eliminar/" + id,
                        type: "DELETE",
                        success: function () {
                            Swal.fire(
                                '¡Eliminado!',
                                'El conductor ha sido eliminado.',
                                'success'
                            )
                            cargarConductores();
                        },
                        error: function (xhr, status, error) {
                            console.error("❌ Error al eliminar conductor:", error);
                            Swal.fire('Error', 'Ocurrió un error al intentar eliminar el conductor.', 'error');
                        }
                    });
                }
            });
        }
        
        function editar(id) {
            $.ajax({
                url: "http://localhost:8080/Gestion_Transporte/api/Crud/Buscar/" + id,
                type: "GET",
                dataType: "json",
                success: function(c) {
                    $("#idConductor").val(c.idConductor);
                    $("#idUsuario").val(c.idUsuario);
                    $("#nombre").val(c.nombre);
                    $("#dni").val(c.dni);
                    $("#licencia").val(c.licencia);
                    $("#telefono").val(c.telefono);
                    $("#estado").val(c.estado);

                    $(".modal-title").text("Actualizar Conductor");

                    // Mostrar el modal
                    $('#modalAgregar').modal('show');
                },
                error: function(xhr, status, error){
                    console.error("❌ Error al obtener conductor:", error);
                    Swal.fire('Error', 'Error al obtener datos del conductor.', 'error');
                }
            });
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>