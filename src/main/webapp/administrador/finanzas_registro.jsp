<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Finanzas - Registrar Movimiento</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <h1 class="mb-4 text-center">📝 Registrar Nuevo Movimiento</h1>
    
    <div class="d-flex justify-content-start mb-4">
        <a href="finanzas_listado.jsp" class="btn btn-secondary"><i class="bi bi-arrow-left me-2"></i> Volver al Listado</a>
    </div>

    <div id="alertContainer" class="mb-3"></div>

    <div class="card p-4 shadow">
        <form id="formRegistroMovimiento">

            <div class="mb-3">
                <label for="fecha" class="form-label fw-bold">Fecha del Movimiento:</label>
                <input type="date" class="form-control" id="fecha" name="fecha" required>
            </div>

            <div class="mb-3">
                <label for="tipo" class="form-label fw-bold">Tipo:</label>
                <select class="form-select" id="tipo" name="tipo" required>
                    <option value="" disabled selected>Seleccione el tipo</option>
                    <option value="INGRESO">INGRESO 🟢</option>
                    <option value="EGRESO">EGRESO 🔴</option>
                </select>
            </div>

            <div class="mb-3">
                <label for="monto" class="form-label fw-bold">Monto (S/):</label>
                <input type="number" step="0.01" min="0.01" class="form-control" id="monto" name="monto" required>
                <div class="invalid-feedback">Ingrese un monto válido mayor a 0.</div>
            </div>

            <div class="mb-3">
                <label for="descripcion" class="form-label fw-bold">Descripción:</label>
                <textarea class="form-control" id="descripcion" name="descripcion" rows="3" maxlength="250" required placeholder="Ej. Pago de combustible, Venta de pasajes..."></textarea>
                <div class="invalid-feedback">La descripción es obligatoria.</div>
            </div>

            <button type="submit" class="btn btn-success w-100 mt-3"><i class="bi bi-cash-coin me-2"></i> Guardar Movimiento</button>
        </form>
    </div>
</div>

<script>
    // **MODIFICA ESTA RUTA**
    const BASE_URL = 'http://localhost:8080/Gestion_Transporte/api/movimientofinanciero'; 

    document.addEventListener('DOMContentLoaded', () => {
        document.getElementById('formRegistroMovimiento').addEventListener('submit', agregarMovimiento);
        // Establecer la fecha de hoy por defecto
        document.getElementById('fecha').valueAsDate = new Date();
    });

    function mostrarAlerta(mensaje, tipo) {
        const alertContainer = document.getElementById('alertContainer');
        const alertHtml = `
            <div class="alert alert-${tipo} alert-dismissible fade show" role="alert">
                ${mensaje}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        `;
        alertContainer.innerHTML = alertHtml;
    }

    // Envía los datos al endpoint POST /agregar
    async function agregarMovimiento(event) {
        event.preventDefault();

        const form = event.target;
        if (!form.checkValidity()) {
             form.classList.add('was-validated');
             return;
        }

        const formData = new FormData(form);
        
        const movimiento = {
            fecha: formData.get('fecha'),
            tipo: formData.get('tipo'),
            monto: parseFloat(formData.get('monto')),
            descripcion: formData.get('descripcion')
        };

        const btn = form.querySelector('button[type="submit"]');
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Guardando...';

        try {
            const response = await fetch(BASE_URL + '/agregar', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(movimiento)
            });

            const resultado = await response.json();
            
            if (response.status === 201 || response.ok) { // 201 Created o 200 OK
                mostrarAlerta(`✅ ${resultado.mensaje || 'Movimiento registrado con éxito.'}`, 'success');
                form.reset(); 
                document.getElementById('fecha').valueAsDate = new Date();
                form.classList.remove('was-validated');
            } else { 
                const mensajeError = resultado.error || 'Error desconocido al registrar el movimiento.';
                mostrarAlerta(`❌ Error: ${mensajeError}`, 'danger');
            }

        } catch (error) {
            console.error('Error de red/conexión:', error);
            mostrarAlerta('Error de conexión con el servidor. Verifique la URL del servicio.', 'danger');
        } finally {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-cash-coin me-2"></i> Guardar Movimiento';
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>