	<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	<!DOCTYPE html>
	<html lang="es">
	<head>
	    <meta charset="UTF-8">
	    <title>Listado de Vehículos</title>
	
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
	    </style>
	</head>
	
	<body>
	    <h2>Listado de Vehículos</h2>
	
	    <div class="container mb-3">
	        <input type="text" id="busqueda" class="form-control"
	               placeholder="Buscar por placa o marca...">
	    </div>
	
	    <div class="text-center mb-3">
	        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalVehiculo" onclick="limpiarModal()">
	            ➕ Registrar Vehículo
	        </button>
	    </div>
	
	    <div class="card">
	        <div class="table-responsive">
	            <table class="table table-hover align-middle">
	                <thead>
	                    <tr>
	                        <th>ID</th>
	                        <th>Placa</th>
	                        <th>Marca</th>
	                        <th>Modelo</th>
	                        <th>Año</th>
	                        <th>Estado</th>
	                        <th class="text-center">Acciones</th>
	                    </tr>
	                </thead>
	                <tbody id="tbodyVehiculos">
	                    <tr>
	                        <td colspan="7" class="text-center text-muted">Cargando vehículos...</td>
	                    </tr>
	                </tbody>
	            </table>
	        </div>
	    </div>
	
	    <div class="modal fade" id="modalVehiculo" tabindex="-1" aria-hidden="true">
	      <div class="modal-dialog modal-dialog-centered">
	        <div class="modal-content">
	
	          <div class="modal-header bg-primary text-white">
	            <h5 class="modal-title">Registrar Vehículo</h5>
	            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
	          </div>
	
	          <div class="modal-body">
	            <form id="formVehiculo">
	
	              <input type="hidden" id="idVehiculo">
	
	              <div class="mb-3">
	                <label class="form-label">Placa:</label>
	                <input type="text" class="form-control" id="placa" required>
	              </div>
	
	              <div class="mb-3">
	                <label class="form-label">Marca:</label>
	                <input type="text" class="form-control" id="marca" required>
	              </div>
	
	              <div class="mb-3">
	                <label class="form-label">Modelo:</label>
	                <input type="text" class="form-control" id="modelo" required>
	              </div>
	
	              <div class="mb-3">
	                <label class="form-label">Año:</label>
	                <input type="number" class="form-control" id="anio" required>
	              </div>
	
	              <div class="mb-3">
	                <label class="form-label">Estado:</label>
	                <select class="form-select" id="estado">
	                  <option value="Disponible">Disponible</option>
	                  <option value="Ocupado">Ocupado</option>
	                  <option value="En mantenimiento">En mantenimiento</option>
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
	        let todosVehiculos = [];
	
	        $(document).ready(function () {
	            cargarVehiculos();
	
	            $("#busqueda").on("keyup", function () {
	                let texto = $(this).val().trim().toLowerCase();
	
	                if (texto === "") {
	                    mostrarVehiculos(todosVehiculos);
	                    return;
	                }
	
	                let filtrado = todosVehiculos.filter(v =>
	                    (v.placa || "").toLowerCase().includes(texto) ||
	                    (v.marca || "").toLowerCase().includes(texto)
	                );
	
	                mostrarVehiculos(filtrado);
	            });
	        });
	
	        function mostrarVehiculos(lista) {
	            if (!Array.isArray(lista) || lista.length === 0) {
	                $("#tbodyVehiculos").html(`
	                    <tr><td colspan="7" class="text-center text-muted">No hay vehículos.</td></tr>
	                `);
	                return;
	            }
	
	            let filas = "";
	            lista.forEach(v => {
	            	filas += `
	            	    <tr>
	            	        <td>\${v.idVehiculo}</td>
	            	        <td>\${v.placa}</td>
	            	        <td>\${v.marca}</td>
	            	        <td>\${v.modelo}</td>
	            	        <td>\${v.anio}</td>
	            	        <td>\${v.estado}</td>
	            	        <td class="text-center">
	            	            <button class="btn btn-sm btn-warning me-1" onclick="editar(\${v.idVehiculo})">Editar</button>
	            	            <button class="btn btn-sm btn-danger" onclick="eliminar(\${v.idVehiculo})">Eliminar</button>
	            	        </td>
	            	    </tr>`;
	            });
	
	            $("#tbodyVehiculos").html(filas);
	        }
	
	        function limpiarModal() {
	            $("#formVehiculo")[0].reset();
	            $("#idVehiculo").val("");
	            $(".modal-title").text("Registrar Vehículo");
	        }
	
	        function cargarVehiculos() {
	            $.ajax({
	                url: "http://localhost:8080/Gestion_Transporte/api/Vehiculo/Listar",
	                type: "GET",
	                dataType: "json",
	                success: function (data) {
	                    todosVehiculos = data;
	                    mostrarVehiculos(todosVehiculos);
	                },
	                error: function (xhr, status, error) {
	                    console.error("❌ Error al listar vehículos:", error);
	                    $("#tbodyVehiculos").html(`
	                        <tr><td colspan="7" class="text-center text-danger">Error al cargar los vehículos.</td></tr>
	                    `);
	                    // Notificación de error con SweetAlert
	                    Swal.fire('Error', 'No se pudieron cargar los vehículos. Revisa la consola.', 'error');
	                }
	            });
	        }
	
	       // FUNCIÓN GUARDAR MODIFICADA PARA USAR SWEETALERT2
	        function guardar() {
	            // 💡 PASO 1: Validar el formulario antes de enviar el AJAX
	            if (!$("#formVehiculo")[0].checkValidity()) {
	                $("#formVehiculo")[0].reportValidity(); 
	                return;
	            }
	
	            let isEdit = $("#idVehiculo").val();
	            let action = isEdit ? 'actualizado' : 'registrado';
	
	            let vehiculo = {
	                idVehiculo: isEdit || null,
	                placa: $("#placa").val(),
	                marca: $("#marca").val(),
	                modelo: $("#modelo").val(),
	                anio: parseInt($("#anio").val()),
	                estado: $("#estado").val()
	            };
	
	            let url = isEdit
	                ? "http://localhost:8080/Gestion_Transporte/api/Vehiculo/" + vehiculo.idVehiculo
	                : "http://localhost:8080/Gestion_Transporte/api/Vehiculo";
	
	            let tipo = isEdit ? "PUT" : "POST";
	
	            $.ajax({
	                url: url,
	                type: tipo,
	                contentType: "application/json",
	                data: JSON.stringify(vehiculo),
	                success: function () {
	                    
	                    // CERRAR EL MODAL
	                    $('#modalVehiculo').modal('hide'); 
	                    
	                    $("#formVehiculo")[0].reset();
	                    cargarVehiculos();
	                    
	                    // Notificación de éxito con SweetAlert
	                    Swal.fire({
	                      icon: 'success',
	                      title: '¡Éxito!',
	                      text: `El vehículo ha sido ${action} correctamente.`,
	                      timer: 1500,
	                      showConfirmButton: false
	                    });
	                },
	                error: function (xhr, status, error) {
	                    console.error("❌ Error al guardar:", error);
	                    // Notificación de error con SweetAlert
	                    Swal.fire('Error', `Ocurrió un error al intentar ${action} el vehículo.`, 'error');
	                }
	            });
	        }
	       
	       // FUNCIÓN EDITAR SIN CAMBIOS FUNCIONALES
	        function editar(id) {
	            $.ajax({
	                url: "http://localhost:8080/Gestion_Transporte/api/Vehiculo/id/" + id,
	                type: "GET",
	                dataType: "json",
	                success: function(v) {
	                    $("#idVehiculo").val(v.idVehiculo);
	                    $("#placa").val(v.placa);
	                    $("#marca").val(v.marca);
	                    $("#modelo").val(v.modelo);
	                    $("#anio").val(v.anio);
	                    $("#estado").val(v.estado);
	                    $(".modal-title").text("Editar Vehículo");
	                    
	                    // Mostrar el modal
	                    $('#modalVehiculo').modal('show'); 
	                },
	                error: function (xhr, status, error) {
	                    console.error("❌ Error al obtener vehículo:", error);
	                    Swal.fire('Error', 'Error al cargar los datos del vehículo para edición.', 'error');
	                }
	            });
	        }
	
	        // FUNCIÓN ELIMINAR MODIFICADA PARA USAR SWEETALERT2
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
	                        url: "http://localhost:8080/Gestion_Transporte/api/Vehiculo/" + id,
	                        type: "DELETE",
	                        success: function () {
	                            // Notificación de éxito con SweetAlert
	                            Swal.fire(
	                                '¡Eliminado!',
	                                'El vehículo ha sido eliminado.',
	                                'success'
	                            )
	                            cargarVehiculos();
	                        },
	                        error: function (xhr, status, error) {
	                            console.error("❌ Error al eliminar vehículo:", error);
	                            // Notificación de error con SweetAlert
	                            Swal.fire('Error', 'Ocurrió un error al intentar eliminar el vehículo.', 'error');
	                        }
	                    });
	                }
	            });
	        }
	    </script>
	
	    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	</body>
	</html>