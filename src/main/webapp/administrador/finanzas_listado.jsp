<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Finanzas - Listado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
    <style>
        /* Paleta de Colores del Dashboard (Coffee Crush) */
       :root {
        --color-primary-dark: #6F4E37; /* Marrón Oscuro (café fuerte) */
        --color-primary-light: #A08365; /* Marrón Medio */
        --color-background: #F8F4EF; /* Beige Claro/Fondo */
        --color-success: #C19A6B; /* ¡NUEVO! Marrón Caramelo/Beige Oscuro para Ingresos/Balance Positivo */
        --color-danger: #C84630; /* Rojo/Marrón para Egresos */
        /* Nuevo color para el hover de los botones de boleta (similar al primary-light) */
        --color-accent-button: #B28F6B; 
    }
    .card-theme .border-success {
    /* Aseguramos que la tarjeta de Ingresos use el nuevo color de éxito */
    border-color: var(--color-success) !important;
}
.card-balance-positive {
    /* El fondo del Balance General Positivo */
    background-color: var(--color-success);
    color: var(--color-primary-dark); /* ¡NUEVO! Cambia el texto a Marrón Oscuro para contraste */
}
.card-balance-positive h4 {
    color: var(--color-primary-dark) !important; /* Aseguramos que el monto también sea oscuro */
}
.card-balance-negative {
    /* Mantenemos el color Danger para el balance negativo */
    background-color: var(--color-danger);
    color: white;
}
.col-md-4:nth-child(1) h4 {
    color: var(--color-success) !important; /* El texto del Total Ingresos usa el Caramelo */
}
        body {
            background-color: var(--color-background);
        }
        .header-color {
            color: var(--color-primary-dark);
        }
        .btn-theme {
            background-color: var(--color-primary-light);
            border-color: var(--color-primary-light);
            color: white;
        }
        .btn-theme:hover {
            background-color: #8C6A53; /* Tono más oscuro al pasar el ratón */
            border-color: #8C6A53;
            color: white;
        }
        .card-theme {
            border: 1px solid #DED7D0;
            border-radius: 0.75rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }
        .card-balance-positive {
            background-color: var(--color-success);
            color: white;
        }
        .card-balance-negative {
            background-color: var(--color-danger);
            color: white;
        }
        .table-dark-theme {
            background-color: var(--color-primary-dark) !important;
            color: white;
        }
        .table-striped>tbody>tr:nth-of-type(odd)>* {
            background-color: #F0E8DF; /* Rayado más suave */
        }
        .btn-action {
            width: 100%;
            white-space: nowrap; 
        }
        /* AJUSTE PARA GRÁFICOS PEQUEÑOS */
		@media (min-width: 992px) { /* Solo se aplica en pantallas grandes (Laptops/Desktops) */
		    #distribucionChart, #balanceChart {
		        /* Fuerza una fuente más pequeña para que quepa en la columna estrecha */
		        font-size: 10px; 
		    }
		    .col-lg-3 .card h5 {
		        font-size: 0.9rem !important; /* Títulos de gráficos más pequeños */
		    }
		}
		/* Estilos adicionales de paginación para Coffee Crush */
.pagination .page-link {
    color: var(--color-primary-dark); /* Color del texto del enlace */
}

/* Estado activo: debe usar el color primario oscuro */
.pagination .page-item.active .page-link {
    background-color: var(--color-primary-dark);
    border-color: var(--color-primary-dark);
    color: white; /* Texto blanco en el botón activo */
    z-index: 2; /* Para que se vea correctamente */
}

/* Estilos al pasar el ratón (Hover) */
.pagination .page-link:hover {
    color: white; /* Color del texto al hacer hover */
    background-color: var(--color-primary-light); /* Marrón claro al pasar el ratón */
    border-color: var(--color-primary-light);
}
/* Nuevo estilo para el botón de descarga */
.btn-success-theme {
    background-color: var(--color-success); /* Marrón Caramelo */
    border-color: var(--color-success);
    color: var(--color-primary-dark); /* Texto Marrón Oscuro para contraste */
    font-weight: bold;
}
.btn-success-theme:hover {
    background-color: #A08365; /* Tono de hover similar al primary-light */
    border-color: #A08365;
    color: white;
}
    </style>
</head>
<body>
<div class="container mt-5">
    <h1 class="mb-4 text-center header-color">Movimientos Financieros</h1>
    
    <div id="alertContainer" class="mb-3"></div>
    <div class="d-flex justify-content-between mb-3">
        <button type="button" class="btn btn-theme" data-bs-toggle="modal" data-bs-target="#modalRegistroMovimiento">
             Nuevo Movimiento
        </button>
        <button id="btnExportar" class="btn btn-success-theme">Descargar Reporte (CSV)</button>
    </div>
    
    <div class="row mb-4 text-center">
        <div class="col-md-4">
            <div class="card card-theme p-3 border-success shadow-sm">
                <p class="mb-0 text-muted">Total Ingresos:</p>
                <h4 style="color: var(--color-success);" id="totalIngresos">Cargando...</h4>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card card-theme p-3 border-danger shadow-sm">
                <p class="mb-0 text-muted">Total Egresos:</p>
                <h4 style="color: var(--color-danger);" id="totalEgresos">Cargando...</h4>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card card-balance-positive p-3 shadow-lg" id="balanceCard">
                <p class="mb-0">Balance General:</p>
                <h4 id="balanceGeneral" class="fw-bold">Cargando...</h4>
            </div>
        </div>
    </div>
    
    <div class="row mt-4">
        
        <div class="col-lg-9">
            <table class="table table-striped table-hover bg-white card-theme">
                <thead>
                    <tr class="table-dark-theme">
                        <th>ID</th>
                        <th>Fecha</th>
                        <th>Tipo</th>
                        <th>Monto</th>
                        <th>Descripción</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody id="tablaFinanzas">
                    </tbody>
            </table>
<div id="paginationWrapper"></div>

        </div>

<div class="col-lg-3">
            
            <div class="card card-theme p-3 shadow-sm mb-3">
                <h5 class="header-color fs-6 text-center">Distribución</h5>
                <div style="height: 150px;"> 
                    <canvas id="distribucionChart"></canvas>
                </div>
            </div>
            
            <div class="card card-theme p-3 shadow-sm">
                <h5 class="header-color fs-6 text-center">Tendencia Balance</h5>
                <div style="height: 150px;"> 
                    <canvas id="balanceChart"></canvas>
                </div>
            </div>
            
        </div>
        </div> 
   </div>

<div class="modal fade" id="modalRegistroMovimiento" tabindex="-1" aria-labelledby="modalRegistroMovimientoLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header" style="background-color: var(--color-primary-dark); color: white;">
        <h5 class="modal-title" id="modalRegistroMovimientoLabel">📝 Registrar Nuevo Movimiento</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
         <div id="modalAlertContainer" class="mb-3"></div>
        <form id="formRegistroMovimiento" class="needs-validation" novalidate>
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
            <button type="submit" class="btn btn-theme w-100 mt-3"><i class="bi bi-cash-coin me-2"></i> Guardar Movimiento</button>
        </form>
      </div>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const BASE_URL = 'http://localhost:8080/Gestion_Transporte/api/movimientofinanciero'; 
    let registroModalInstance;
    let balanceChartInstance = null;
    let distribucionChartInstance = null;
    
    let currentPage = 1;
    const rowsPerPage = 10; // Muestra 10 elementos por página
    let currentData = [];   // Almacena la lista completa de movimiento

    document.addEventListener('DOMContentLoaded', () => {
        // Inicialización y Listeners
        document.getElementById('btnExportar').addEventListener('click', exportarReporte);
        document.getElementById('formRegistroMovimiento').addEventListener('submit', agregarMovimiento);
        
        const modalElement = document.getElementById('modalRegistroMovimiento');
        registroModalInstance = new bootstrap.Modal(modalElement);
        modalElement.addEventListener('show.bs.modal', () => {
            document.getElementById('fecha').valueAsDate = new Date();
            document.getElementById('formRegistroMovimiento').classList.remove('was-validated');
            document.getElementById('modalAlertContainer').innerHTML = '';
        });
        
        // *** 🔌 Event Listener para Botón Boleta (Solución Definitiva) ***
        document.getElementById('tablaFinanzas').addEventListener('click', (event) => {
            const button = event.target.closest('.js-generar-boleta');
            if (button) {
                const idMovimiento = button.getAttribute('data-id');
                if (idMovimiento) {
                    console.log("ID capturado por listener:", idMovimiento);
                    generarBoletaPDF(idMovimiento);
                }
            }
        });
        
        cargarListado(); // Cargar la tabla al inicio
    });
    

    function displayList(data, wrapper) {
        wrapper.innerHTML = ''; // Limpia la tabla
        
        // Calcular índices de inicio y fin para la paginación
        const start = (currentPage - 1) * rowsPerPage;
        const end = start + rowsPerPage;
        const paginatedItems = data.slice(start, end);
        
        let ingresos = 0;
        let egresos = 0; // Estos cálculos de totales ya no son necesarios aquí si se hacen en cargarListado

        if (paginatedItems.length === 0) {
            wrapper.innerHTML = '<tr><td colspan="6" class="text-center text-secondary py-4"><i class="bi bi-cash-stack fs-3"></i><br>No hay movimientos registrados.</td></tr>';
            return;
        }

        paginatedItems.forEach(fin => {
            // *** TU LÓGICA DE DIBUJAR FILAS DE LA TABLA AQUÍ ***
            const row = wrapper.insertRow();
            const idBoleta = fin.idmovimiento;
            
            row.insertCell().textContent = idBoleta;
            row.insertCell().textContent = fin.fecha;
            row.insertCell().textContent = fin.tipo;  
            
            const montoFormateado = 'S/ ' + fin.monto.toFixed(2);
            const montoCell = row.insertCell();
            
            montoCell.textContent = montoFormateado;               
            const tipoUpper = fin.tipo.toUpperCase();
            
            if (tipoUpper === 'INGRESO') {
                montoCell.style.color = 'var(--color-success)';
                montoCell.classList.add('fw-bold');
                ingresos += fin.monto; // Ya no necesario, pero no afecta
            } else if (tipoUpper === 'EGRESO') {
                montoCell.style.color = 'var(--color-danger)';
                montoCell.classList.add('fw-bold');
                egresos += fin.monto; // Ya no necesario, pero no afecta
            }
            
            row.insertCell().textContent = fin.descripcion;
            
            // Columna de Acciones (Botón Boleta)
            const actionCell = row.insertCell();
            actionCell.classList.add('text-center');
            
            if (idBoleta && idBoleta > 0) {
                actionCell.innerHTML = `
                    <button class="btn btn-sm btn-info btn-action js-generar-boleta" 
                        data-id="${idBoleta}" 
                        style="background-color: var(--color-primary-light); border-color: var(--color-primary-light); color: white;"> 
                        <i class="bi bi-file-earmark-pdf"></i> Boleta PDF
                    </button>`;
            } else {
                actionCell.innerHTML = '<span class="badge bg-secondary">Sin ID</span>';
            }
        });
    }
    function renderPaginationControls() {
        const paginationWrapper = document.getElementById('paginationWrapper');
        if (!paginationWrapper) return;

        paginationWrapper.innerHTML = ''; 
        
        const pageCount = Math.ceil(currentData.length / rowsPerPage);
        
        if (pageCount <= 1) return; 

        // 1. Crear el elemento NAV (Contenedor principal de accesibilidad)
        const nav = document.createElement('nav');
        nav.setAttribute('aria-label', 'Page navigation');

        // 2. Crear el elemento UL (La lista de la paginación)
        const ul = document.createElement('ul');
        ul.classList.add('pagination', 'justify-content-center', 'mt-4');

        // Botón Anterior
        ul.appendChild(createPaginationItem('Anterior', currentPage > 1, () => {
            if (currentPage > 1) {
                currentPage--;
                displayList(currentData, document.getElementById('tablaFinanzas'));
                renderPaginationControls();
            }
        }));

        // Botones de Páginas (1, 2, 3...)
        for (let i = 1; i <= pageCount; i++) {
            const isActive = i === currentPage;
            ul.appendChild(createPaginationItem(i, true, () => {
                currentPage = i;
                displayList(currentData, document.getElementById('tablaFinanzas'));
                renderPaginationControls();
            }, isActive));
        }

        // Botón Siguiente
        ul.appendChild(createPaginationItem('Siguiente', currentPage < pageCount, () => {
            if (currentPage < pageCount) {
                currentPage++;
                displayList(currentData, document.getElementById('tablaFinanzas'));
                renderPaginationControls();
            }
        }));
        
        // Inyectar el UL dentro del NAV
        nav.appendChild(ul);
        // Inyectar el NAV dentro del contenedor en el DOM
        paginationWrapper.appendChild(nav);
    }

    // createPaginationItem sigue siendo igual y funciona con el CSS

    // Función auxiliar para crear un <li> del control de paginación
    function createPaginationItem(text, isEnabled, onClick, isActive = false) {
        const li = document.createElement('li');
        li.classList.add('page-item');
        if (isActive) li.classList.add('active');
        if (!isEnabled) li.classList.add('disabled');
        
        const a = document.createElement('a');
        a.classList.add('page-link');
        a.href = '#';
        a.textContent = text;
        
        if (isEnabled) {
            a.addEventListener('click', (e) => {
                e.preventDefault();
                onClick();
            });
        }
        
        // Estilos Coffee Crush para paginación activa
        if (isActive) {
            li.style.zIndex = 2;
            a.style.backgroundColor = 'var(--color-primary-dark)';
            a.style.borderColor = 'var(--color-primary-dark)';
        } else {
            a.style.color = 'var(--color-primary-dark)';
        }

        li.appendChild(a);
        return li;
    }
    function mostrarAlerta(mensaje, tipo, containerId = 'alertContainer', autoClose = false) {
        const alertContainer = document.getElementById(containerId);
        
        // 1. Limpia cualquier alerta previa en este contenedor
        alertContainer.innerHTML = '';

        const alertElement = createAlertElement(mensaje, tipo);
        
        // 2. Inyecta el nuevo elemento
        alertContainer.appendChild(alertElement);

        // 3. Opcional: Cierre automático
        if (autoClose) {
            setTimeout(() => {
                // Usa la funcionalidad nativa de Bootstrap para cerrar la alerta con animación
                const bsAlert = new bootstrap.Alert(alertElement);
                bsAlert.close(); 
            }, 5000); // 5 segundos
        }
    }

    function dibujarGraficos(lista) {
        // 1. Preprocesar datos para Tendencia Diaria (Balance)
        const datosDiarios = lista.reduce((acc, fin) => {
            const monto = fin.tipo.toUpperCase() === 'INGRESO' ? fin.monto : -fin.monto;
            acc[fin.fecha] = (acc[fin.fecha] || 0) + monto;
            return acc;
        }, {});

        const fechas = Object.keys(datosDiarios).sort();
        const balances = fechas.map(fecha => datosDiarios[fecha]);

        // 2. Preprocesar datos para Distribución (Dona)
        let totalIngreso = 0;
        let totalEgreso = 0;
        lista.forEach(fin => {
            if (fin.tipo.toUpperCase() === 'INGRESO') {
                totalIngreso += fin.monto;
            } else {
                totalEgreso += fin.monto;
            }
        });

        // Destruir gráficos anteriores si existen
        if (balanceChartInstance) balanceChartInstance.destroy();
        if (distribucionChartInstance) distribucionChartInstance.destroy();
        
        // Obtener los estilos computados para usar las variables CSS en JS
        const style = getComputedStyle(document.body);
        const colorPrimaryDark = style.getPropertyValue('--color-primary-dark').trim();
        const colorSuccess = style.getPropertyValue('--color-success').trim();
        const colorDanger = style.getPropertyValue('--color-danger').trim();
        const colorBackground = style.getPropertyValue('--color-background').trim(); // Para el fondo del gráfico si es necesario

        // 3. Dibujar Gráfico de Línea (Tendencia de Balance)
        const ctxBalance = document.getElementById('balanceChart').getContext('2d');
        balanceChartInstance = new Chart(ctxBalance, {
            type: 'line',
            data: {
                labels: fechas,
                datasets: [{
                    label: 'Balance Diario',
                    data: balances,
                    // ✅ Color de línea: Marrón Oscuro de tu tema
                    borderColor: colorPrimaryDark,
                    // ✅ Color de fondo bajo la línea: Marrón Oscuro con transparencia
                    backgroundColor: colorPrimaryDark + '33', // Añade '33' para 20% de opacidad
                    tension: 0.3,
                    fill: true // Rellenar el área bajo la línea
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: (context) => `Balance: S/ ${context.parsed.toFixed(2)}`
                        }
                    }
                },
                scales: {
                    x: {
                        grid: { color: '#E0E0E0' } // Ligeramente más claro
                    },
                    y: {
                        beginAtZero: false,
                        grid: { color: '#E0E0E0' } // Ligeramente más claro
                    }
                }
            }
        });

        // 4. Dibujar Gráfico de Dona (Distribución)
        const ctxDistribucion = document.getElementById('distribucionChart').getContext('2d');
        distribucionChartInstance = new Chart(ctxDistribucion, {
            type: 'doughnut',
            data: {
                labels: ['Ingresos', 'Egresos'],
                datasets: [{
                    data: [totalIngreso, totalEgreso],
                    // ✅ Colores de las secciones: Verde para Ingresos, Rojo para Egresos
                    backgroundColor: [colorSuccess, colorDanger],
                    hoverOffset: 8, // Aumenta el efecto hover
                    borderColor: colorBackground, // Borde blanco alrededor de las secciones
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            color: colorPrimaryDark // Color de texto para la leyenda
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: (context) => {
                                const label = context.label || '';
                                if (label) {
                                    return label + ': S/ ' + context.parsed.toFixed(2);
                                }
                                return 'S/ ' + context.parsed.toFixed(2);
                            }
                        }
                    }
                }
            }
        });
    }
    
    /**
     * Crea el elemento de alerta del DOM.
     * (Función auxiliar para mantener la limpieza)
     */
    function createAlertElement(mensaje, tipo) {
        const div = document.createElement('div');
        div.classList.add('alert', `alert-${tipo}`, 'alert-dismissible', 'fade', 'show');
        div.setAttribute('role', 'alert');
        div.innerHTML = `
            ${mensaje}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        `;
        return div;
    }
    
    // Carga los movimientos y calcula el balance
    async function cargarListado() {
        try {
            const response = await fetch(BASE_URL + '/listar');
            if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
            const lista = await response.json();  
            console.log("Datos de la lista recibidos:", lista); // Muestra toda la lista
            if (lista.length > 0) {
                console.log("Propiedades del primer elemento:", Object.keys(lista[0]));
            }
            const tbody = document.getElementById('tablaFinanzas');
            tbody.innerHTML = ''; 
            let ingresos = 0;
            let egresos = 0;
            lista.forEach(fin => {
                const row = tbody.insertRow();
                row.insertCell().textContent = fin.idmovimiento;
                row.insertCell().textContent = fin.fecha;
                row.insertCell().textContent = fin.tipo;  
                
                const montoFormateado = 'S/ ' + fin.monto.toFixed(2);
                const montoCell = row.insertCell();
                
                montoCell.textContent = montoFormateado;               
                const tipoUpper = fin.tipo.toUpperCase();
                if (tipoUpper === 'INGRESO') {
                    montoCell.classList.add('text-success', 'fw-bold');
                    ingresos += fin.monto;
                } else if (tipoUpper === 'EGRESO') {
                    montoCell.classList.add('text-danger', 'fw-bold');
                    egresos += fin.monto;
                }
                row.insertCell().textContent = fin.descripcion;
                // NUEVA COLUMNA DE ACCIONES GENERADA DINÁMICAMENTE
                const actionCell = row.insertCell();
                actionCell.classList.add('text-center');
                if (fin.idmovimiento && fin.idmovimiento > 0) {
                	actionCell.innerHTML =
                	    '<button class="btn btn-sm btn-info btn-action" ' +
                	    'onclick="generarBoletaPDF(' + fin.idmovimiento + ')"'+
                	    'style="background-color: var(--color-primary-light); border-color: var(--color-primary-light); color: white;">' +
                	    '<i class="bi bi-file-earmark-pdf"></i> Boleta PDF</button>';
                } else {
                    // Mostrar un mensaje si no se puede generar la boleta por falta de ID
                    actionCell.innerHTML = '<span class="badge bg-secondary">Sin ID</span>';
                }
            });
            // Actualizar la sección de balance
            const balance = ingresos - egresos;
            document.getElementById('totalIngresos').textContent = 'S/ ' + ingresos.toFixed(2);
            document.getElementById('totalEgresos').textContent = 'S/ ' + egresos.toFixed(2);
          
            const balanceGeneralElement = document.getElementById('balanceGeneral');
            balanceGeneralElement.textContent = 'S/ ' + balance.toFixed(2);
            // Actualizar color del card de balance
           if (balance >= 0) {
                balanceCard.className = 'card p-3 shadow-lg card-balance-positive';
            } else {
                balanceCard.className = 'card p-3 shadow-lg card-balance-negative';
            }
            if (lista.length === 0) {
                 // La columna colspan ahora debe ser 6 para incluir "Acciones"
                 tbody.innerHTML = '<tr><td colspan="6" class="text-center text-secondary py-4"><i class="bi bi-cash-stack fs-3"></i><br>No hay movimientos registrados.</td></tr>';
            } dibujarGraficos(lista);
        } catch (error) {
            console.error('Error al cargar el listado:', error);
            mostrarAlerta('Error al conectar o cargar datos del servicio REST.', 'danger');
            // La columna colspan ahora debe ser 6
            document.getElementById('tablaFinanzas').innerHTML = '<tr><td colspan="6" class="text-center text-danger">Error al cargar el listado.</td></tr>';
        }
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
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(movimiento)
            });
            const resultado = await response.json(); 
            if (response.status === 201 || response.ok) {
                mostrarAlerta(`✅ ${resultado.mensaje || 'Movimiento registrado con éxito.'}`, 'success', 'alertContainer');
                form.reset(); 
                form.classList.remove('was-validated');
                registroModalInstance.hide();
                cargarListado(); 
            } else { 
                const mensajeError = resultado.error || 'Error desconocido al registrar el movimiento.';
                mostrarAlerta(`❌ Error: ${mensajeError}`, 'danger', 'modalAlertContainer');
            }
        } catch (error) {
            console.error('Error de red/conexión:', error);
            mostrarAlerta('Error de conexión con el servidor. Verifique la URL del servicio.', 'danger', 'modalAlertContainer');
        } finally {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-cash-coin me-2"></i> Guardar Movimiento';
        }
    }
    
    // Función para la descarga directa del reporte CSV
    function exportarReporte() {
        const fecha = new Date().toISOString().slice(0, 10).replace(/-/g, '');
        const nombreArchivo = 'reporte_finanzas_' + fecha + '.csv'; 
        const btn = document.getElementById('btnExportar');
   
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Generando...';     
        const descargaUrl = BASE_URL + '/descargarCSV/' + nombreArchivo;        
        window.location.href = descargaUrl;
        setTimeout(() => {
            btn.disabled = false;
            btn.textContent = 'Descargar Reporte (CSV)';
            mostrarAlerta('Descarga solicitada. Revisa la carpeta de descargas de tu navegador.', 'info', 'alertContainer');
        }, 1500); 
    }
    
    // Función para generar Boleta PDF (Usando FETCH)
	function generarBoletaPDF(idmovimiento) {
    console.log("🧾 ID recibido en generarBoletaPDF:", idmovimiento);
    if (!idmovimiento || isNaN(idmovimiento)) {
        Swal.fire("Error", "No se encontró el ID del movimiento.", "error");
        return;
    }
    const url = "http://localhost:8080/Gestion_Transporte/api/movimientofinanciero/generarBoleta/" + Number(idmovimiento);
    console.log("📄 URL generada:", url);
    Swal.fire({
        title: 'Generando boleta...',
        text: 'Por favor espere...',
        allowOutsideClick: false,
        didOpen: () => Swal.showLoading()
    });
    fetch(url)
        .then(response => {
            if (response.status === 404) {
                throw new Error("Movimiento ID " + idmovimiento + " no encontrado.");
            }
            if (!response.ok) {
                // Intenta leer el JSON de error del servidor si es posible
                return response.json().then(errorData => {
                    throw new Error(errorData.error || "Error interno del servidor.");
                }).catch(() => {
                    // Si no es JSON, lanza el error genérico
                    throw new Error("Error " + response.status + ": Fallo en el servicio REST.");
                });
            }
            return response.blob();
        })
        .then(blob => {
            const urlBlob = window.URL.createObjectURL(blob);
            const a = document.createElement("a");
            a.href = urlBlob;
            a.download = "boleta_" + idmovimiento + ".pdf";
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
            Swal.fire("Éxito", "Boleta descargada correctamente", "success");
        })
        .catch(error => {
            console.error("❌ Error:", error);
            Swal.fire("Error", error.message || "No se pudo generar la boleta", "error");
        });
}
</script>
</body>
</html>