<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
HttpSession sesion = request.getSession(false);
if (sesion == null || sesion.getAttribute("rol") == null) {
    response.sendRedirect("login.jsp");
    return;
}
String rol = (String) sesion.getAttribute("rol");
String correo = (String) sesion.getAttribute("correo");
String vista = request.getParameter("view");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<title>Panel Principal - TransporteApp</title>
<link href="./assets/img/brand/favicon.png" rel="icon" type="image/png">
<link href="https://fonts.googleapis.com/css?family=Open+Sans:300,400,600,700" rel="stylesheet">
<link href="./assets/js/plugins/nucleo/css/nucleo.css" rel="stylesheet" />
<link href="./assets/js/plugins/@fortawesome/fontawesome-free/css/all.min.css" rel="stylesheet" />
<link href="./assets/css/argon-dashboard.css?v=1.1.2" rel="stylesheet" />
<style>
    /* Paleta de colores inspirada en la imagen */
    :root {
        --bg-beige: #FCFBF5;
        --light-brown: #F7E3CD;
        --medium-brown: #a1887f;
        --dark-brown: #6d4c41;
        --accent: #8d6e63;
        --accent-light: #bcaaa4;
        --card-bg: #ffffff;
        --text-dark: #4e342e;
        --text-light: #8d6e63;
        --success: #66bb6a;
        --warning: #ffa726;
        --info: #42a5f5;
    }
    
    body {
        background-color: var(--bg-beige);
        color: var(--text-dark);
        font-family: 'Open Sans', sans-serif;
    }
    
    /* Sidebar con marrón claro */
    .navbar-light.bg-white {
        background: linear-gradient(180deg, var(--light-brown), #d7ccc8) !important;
        border-right: 1px solid rgba(109, 76, 65, 0.2);
        box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
    }
    
    .navbar-brand {
        color: var(--dark-brown) !important;
        font-weight: bold;
        font-size: 1.5rem;
        padding: 10px 0;
    }
    
    .nav-link.active {
        background-color: rgba(141, 110, 99, 0.1) !important;
        color: var(--dark-brown) !important;
        border-left: 3px solid var(--dark-brown);
        border-radius: 0 8px 8px 0;
    }
    
    .nav-link {
        color: var(--text-light) !important;
        transition: all 0.3s ease;
        margin: 2px 0;
        border-radius: 0 8px 8px 0;
    }
    
    .nav-link:hover {
        color: var(--dark-brown) !important;
        background-color: rgba(141, 110, 99, 0.05);
    }
    
    .ni-tv-2.text-primary:before,
    .ni-circle-08.text-info:before,
    .ni-bus-front-12.text-blue:before,
    .ni-delivery-fast.text-orange:before,
    .ni-calendar-grid-58.text-green:before,
    .ni-pin-3.text-red:before,
    .ni-credit-card.text-purple:before,
    .ni-map-big.text-blue:before,
    .ni-check-bold.text-green:before,
    .ni-single-02.text-orange:before {
        color: var(--dark-brown) !important;
    }
    
    .text-danger {
        color: var(--dark-brown) !important;
    }
    
    .main-content {
        background: transparent;
        padding: 20px;
    }
    
    .container-fluid {
        background: transparent;
        padding: 0;
    }
    
    hr.my-3 {
        border-top: 1px solid rgba(109, 76, 65, 0.3);
    }
    
    /* Estilos para el logo personalizado */
    .brand {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 10px;
        padding: 10px;
        background: rgba(255, 255, 255, 0.7);
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
    }
    
    .brand .mark {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--dark-brown), var(--medium-brown));
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 800;
        font-size: 18px;
        color: white;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    
    .brand .title {
        font-size: 1.5rem;
        font-weight: 700;
        color: var(--dark-brown);
    }
    
    .brand .subtitle {
        font-size: 0.8rem;
        color: var(--text-light);
    }
    
    /* ===== ESTILOS DEL DASHBOARD NUEVO ===== */
    .dashboard-header {
        margin-bottom: 30px;
    }
    
    .dashboard-header h1 {
        color: var(--dark-brown);
        font-weight: 700;
        margin-bottom: 5px;
    }
    
    .dashboard-header p {
        color: var(--text-light);
        margin: 0;
    }
    
    .dashboard-card {
        background: var(--card-bg);
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        padding: 20px;
        margin-bottom: 24px;
        border: 1px solid rgba(0, 0, 0, 0.05);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .dashboard-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    }
    
    .card-title {
        font-size: 14px;
        color: var(--text-light);
        font-weight: 600;
        margin-bottom: 15px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .card-value {
        font-size: 24px;
        font-weight: 700;
        color: var(--dark-brown);
        margin-bottom: 5px;
    }
    
    .card-subtitle {
        font-size: 12px;
        color: var(--text-light);
        margin-bottom: 10px;
    }
    
    .card-compare {
        font-size: 12px;
        color: var(--success);
        font-weight: 600;
    }
    
    .card-divider {
        height: 1px;
        background: rgba(0, 0, 0, 0.1);
        margin: 15px 0;
    }
    
    .stats-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 12px;
    }
    
    .stats-label {
        font-size: 13px;
        color: var(--text-light);
    }
    
    .stats-value {
        font-size: 14px;
        font-weight: 600;
        color: var(--dark-brown);
    }
    
    .progress-bar {
        height: 6px;
        background: #e0e0e0;
        border-radius: 3px;
        margin-top: 5px;
        overflow: hidden;
    }
    
    .progress-fill {
        height: 100%;
        border-radius: 3px;
    }
    
    .progress-attention {
        background: var(--warning);
        width: 40%;
    }
    
    .progress-evening {
        background: var(--info);
        width: 33%;
    }
    
    .progress-worling {
        background: var(--success);
        width: 26%;
    }
    
    .rating-item {
        display: flex;
        align-items: center;
        margin-bottom: 15px;
    }
    
    .rating-percent {
        font-size: 16px;
        font-weight: 700;
        color: var(--dark-brown);
        width: 40px;
    }
    
    .rating-name {
        font-size: 14px;
        color: var(--text-dark);
        margin-left: 10px;
    }
    
    .food-table {
        width: 100%;
        border-collapse: collapse;
    }
    
    .food-table tr {
        border-bottom: 1px solid rgba(0, 0, 0, 0.05);
    }
    
    .food-table tr:last-child {
        border-bottom: none;
    }
    
    .food-table td {
        padding: 8px 0;
        font-size: 14px;
    }
    
    .food-name {
        color: var(--text-dark);
    }
    
    .food-price {
        color: var(--text-light);
        text-align: right;
        font-weight: 600;
    }
    
    .time-filter {
        display: flex;
        gap: 10px;
        margin-top: 15px;
    }
    
    .time-btn {
        padding: 6px 12px;
        background: transparent;
        border: 1px solid rgba(0, 0, 0, 0.1);
        border-radius: 6px;
        font-size: 12px;
        color: var(--text-light);
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .time-btn.active {
        background: var(--dark-brown);
        color: white;
        border-color: var(--dark-brown);
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .dashboard-card {
            margin-bottom: 15px;
        }
    }
</style>
</head>
<body>
<nav class="navbar navbar-vertical fixed-left navbar-expand-md navbar-light bg-white" id="sidenav-main">
<div class="container-fluid">
<a class="navbar-brand pt-0" href="./index.jsp">
    <div class="brand">
        <div class="mark">LT</div>
        <div>
            <div class="title">Lima<span style="color:var(--accent)">Travel</span></div>
            <div class="subtitle">Panel de Control</div>
        </div>
    </div>
</a>
<div class="collapse navbar-collapse" id="sidenav-collapse-main">
<ul class="navbar-nav">
<li class="nav-item active">
<a class="nav-link active" href="index.jsp">
<i class="ni ni-tv-2 text-primary"></i> Dashboard
</a>
</li>
<% if ("admin".equalsIgnoreCase(rol) || "Administrador".equalsIgnoreCase(rol)) { %>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/CrudUsu.jsp"><i class="ni ni-circle-08 text-info"></i> Usuarios</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/NuevoConductor.jsp"><i class="ni ni-bus-front-12 text-blue"></i> Conductores</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/Vehiculo.jsp"><i class="ni ni-delivery-fast text-orange"></i> Vehículos</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/registroasistencia.jsp"><i class="ni ni-calendar-grid-58 text-green"></i> Reporte Asistencia</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/rutasHorarios.jsp"><i class="ni ni-pin-3 text-red"></i> Rutas & Horarios</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/miRuta.jsp"><i class="ni ni-pin-3 text-red"></i> Ver Rutas</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=administrador/finanzas_listado.jsp"><i class="ni ni-credit-card text-purple"></i> Finanzas</a></li>
<% } else if ("Conductor".equals(rol)) { %>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=conductor/rutaConductor.jsp"><i class="ni ni-map-big text-blue"></i> Mi Ruta</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=conductor/asistencia.jsp"><i class="ni ni-check-bold text-green"></i> Asistencia</a></li>
<li class="nav-item"><a class="nav-link" href="index.jsp?view=conductor/perfil.jsp"><i class="ni ni-single-02 text-orange"></i> Perfil</a></li>
<% } %>
<hr class="my-3">
<li class="nav-item">
<a class="nav-link text-danger" href="LogoutServlet">
<i class="ni ni-user-run"></i> Cerrar sesión
</a>
</li>
</ul>
</div>
</div>
</nav>
<div class="main-content">
<div class="container-fluid mt-4">
<%
if (vista != null) {
%>
    <jsp:include page="<%= vista %>" />
<%
} else {
%>
    <div class="dashboard-header">
        <h1>Dashboard</h1>
        <p>Resumen general del sistema de transporte</p>
    </div>
    
    <div class="row">
        <div class="col-lg-8">
            <div class="row">
                <div class="col-md-6">
                    <div class="dashboard-card">
                        <div class="card-title">Ingresos</div>
                        <div class="card-value">IDR 30,254.00</div>
                        <div class="card-compare">$ 2,000 vs semana anterior</div>
                        <div class="card-subtitle">Ventas desde 12:18 Dic. 2021</div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="dashboard-card">
                        <div class="card-title">Órdenes</div>
                        <div class="card-value">2,568</div>
                        <div class="card-compare">$ 3,888 vs semana anterior</div>
                        <div class="card-subtitle">Ventas desde 12:18 Dic. 2021</div>
                    </div>
                </div>
            </div>
            
            <div class="dashboard-card">
                <div class="card-title">Reporte Anual</div>
                
                <div class="stats-item">
                    <div class="stats-label">Tiempo de Orden</div>
                    <div class="stats-value">Desde 12:19 Dic. 2021</div>
                </div>
                
                <div class="stats-item">
                    <div class="stats-label">Ver Reporte</div>
                    <div class="stats-value"></div>
                </div>
                
                <div class="card-divider"></div>
                
                <div class="stats-item">
                    <div class="stats-label">Direcciones:</div>
                    <div class="stats-value"></div>
                </div>
                
                <div class="stats-item">
                    <div class="stats-label">Tom - John</div>
                    <div class="stats-value">112 órdenes</div>
                </div>
                
                <div class="card-divider"></div>
                
                <div class="stats-item">
                    <div class="stats-label">Atención:</div>
                    <div class="stats-value">40%</div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill progress-attention"></div>
                </div>
                
                <div class="stats-item">
                    <div class="stats-label">Tarde:</div>
                    <div class="stats-value">33%</div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill progress-evening"></div>
                </div>
                
                <div class="stats-item">
                    <div class="stats-label">Trabajo:</div>
                    <div class="stats-value">26%</div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill progress-worling"></div>
                </div>
            </div>
        </div>
        
        <div class="col-lg-4">
            <div class="dashboard-card">
                <div class="card-title">Calificación Anual</div>
                <div class="card-subtitle">Lo que la gente siente y comenta</div>
                
                <div class="rating-item">
                    <div class="rating-percent">85%</div>
                    <div class="rating-name">Yepenix</div>
                </div>
                
                <div class="rating-item">
                    <div class="rating-percent">95%</div>
                    <div class="rating-name">Focal Ferris</div>
                </div>
                
                <div class="rating-item">
                    <div class="rating-percent">92%</div>
                    <div class="rating-name">Peccepito</div>
                </div>
            </div>
            
            <div class="dashboard-card">
                <div class="card-title">Rutas más solicitadas</div>
                <div class="card-subtitle">Modelo especializado y optimizado</div>
                
                <table class="food-table">
                    <tr>
                        <td class="food-name">Ruta Norte</td>
                        <td class="food-price">IDR 300.00</td>
                    </tr>
                    <tr>
                        <td class="food-name">Ruta Sur</td>
                        <td class="food-price">IDR 100.00</td>
                    </tr>
                    <tr>
                        <td class="food-name">Ruta Este</td>
                        <td class="food-price">IDR 200.00</td>
                    </tr>
                    <tr>
                        <td class="food-name">Ruta Oeste</td>
                        <td class="food-price">IDR 210.00</td>
                    </tr>
                </table>
            </div>
            
            <div class="dashboard-card">
                <div class="card-title">Filtro de Tiempo</div>
                <div class="card-divider"></div>
                
                <div class="time-filter">
                    <button class="time-btn active">Últimos 6 días</button>
                    <button class="time-btn">Semana Pasada</button>
                </div>
            </div>
        </div>
    </div>
<%
}
%>
</div>
</div>
<script src="./assets/js/plugins/jquery/dist/jquery.min.js"></script>
<script src="./assets/js/plugins/bootstrap/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="./assets/js/argon-dashboard.min.js?v=1.1.2"></script>
<script>
    // Activar botones de filtro de tiempo
    document.querySelectorAll('.time-btn').forEach(button => {
        button.addEventListener('click', function() {
            document.querySelectorAll('.time-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            this.classList.add('active');
        });
    });
</script>

<script>
  window.watsonAssistantChatOptions = {
    integrationID: "4e4218d7-0cce-4035-9684-fdf875c83a09", 
    region: "au-syd", 
    serviceInstanceID: "46bf425a-2ff4-4746-83e5-277da32dd1c0", 
    onLoad: async (instance) => { await instance.render(); }
  };
  setTimeout(function(){
    const t=document.createElement('script');
    t.src="https://web-chat.global.assistant.watson.appdomain.cloud/versions/" + (window.watsonAssistantChatOptions.clientVersion || 'latest') + "/WatsonAssistantChatEntry.js";
    document.head.appendChild(t);
  });
</script>

</body>
</html>