<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lima Bus Turístico - Descubre los Encantos de Lima</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <style>
        :root {
            --primary: #D4A373; /* Dorado elegante */
            --secondary: #8B4513; /* Café */
            --accent: #C44536; /* Rojo terracota */
            --dark: #2C2C2C; /* Texto oscuro */
            --light: #F8F5F0; /* Fondo claro */
            --gray: #6C757D; /* Texto gris */
            --white: #FFFFFF;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            color: var(--dark);
            background-color: var(--white);
            line-height: 1.6;
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        /* Header */
        header {
            background-color: var(--white);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .logo-icon {
            color: var(--primary);
            font-size: 2rem;
        }
        
        .logo-text {
            font-size: 1.8rem;
            font-weight: 700;
        }
        
        .logo-text span {
            color: var(--primary);
        }
        
        nav ul {
            display: flex;
            list-style: none;
            gap: 2rem;
        }
        
        nav ul li a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            position: relative;
        }
        
        nav ul li a:hover {
            color: var(--primary);
        }
        
        nav ul li a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -5px;
            left: 0;
            background-color: var(--primary);
            transition: width 0.3s;
        }
        
        nav ul li a:hover::after {
            width: 100%;
        }
        
        .btn-header {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 0.7rem 1.5rem;
            border-radius: 4px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .btn-header:hover {
            background-color: var(--secondary);
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://ittsabus.com/resources/img/bannerm.jpg?v=20');
            background-size: cover;
            background-position: center;
            color: var(--white);
            padding: 5rem 0;
            text-align: center;
        }
        
        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
            font-weight: 700;
        }
        
        .hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto 2rem;
        }
        
        .btn-hero {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 1rem 2rem;
            border-radius: 4px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .btn-hero:hover {
            background-color: var(--accent);
        }
        
        /* Features Section */
        .features {
            padding: 4rem 0;
            background-color: var(--light);
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 3rem;
        }
        
        .section-title h2 {
            font-size: 2.2rem;
            color: var(--dark);
            margin-bottom: 1rem;
            position: relative;
            display: inline-block;
        }
        
        .section-title h2::after {
            content: '';
            position: absolute;
            width: 70px;
            height: 3px;
            background-color: var(--primary);
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
        }
        
        .section-title p {
            color: var(--gray);
            max-width: 700px;
            margin: 0 auto;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }
        
        .feature-card {
            background-color: var(--white);
            border-radius: 8px;
            padding: 2rem;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
        }
        
        .feature-icon {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1.5rem;
        }
        
        .feature-card h3 {
            font-size: 1.3rem;
            margin-bottom: 1rem;
            color: var(--dark);
        }
        
        .feature-card p {
            color: var(--gray);
        }
        
        /* Tours Section */
        .tours {
            padding: 4rem 0;
        }
        
        .tours-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }
        
        .tour-card {
            background-color: var(--white);
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        
        .tour-card:hover {
            transform: translateY(-5px);
        }
        
        .tour-img {
            height: 200px;
            overflow: hidden;
        }
        
        .tour-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .tour-card:hover .tour-img img {
            transform: scale(1.05);
        }
        
        .tour-info {
            padding: 1.5rem;
        }
        
        .tour-title {
            font-size: 1.3rem;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }
        
        .tour-desc {
            color: var(--gray);
            margin-bottom: 1rem;
            font-size: 0.95rem;
        }
        
        .tour-details {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1.5rem;
        }
        
        .tour-detail {
            display: flex;
            align-items: center;
            gap: 5px;
            color: var(--gray);
            font-size: 0.9rem;
        }
        
        .tour-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1rem;
        }
        
        .btn-tour {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 0.8rem 1.5rem;
            border-radius: 4px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
        }
        
        .btn-tour:hover {
            background-color: var(--secondary);
        }
        
        /* Carrusel */
        .carrusel-section {
            padding: 4rem 0;
            background-color: var(--light);
        }
        
        .carrusel {
            position: relative;
            max-width: 1000px;
            margin: 0 auto;
            overflow: hidden;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .carrusel-inner {
            display: flex;
            transition: transform 0.5s ease;
        }
        
        .carrusel-item {
            min-width: 100%;
            position: relative;
        }
        
        .carrusel-item img {
            width: 100%;
            height: 400px;
            object-fit: cover;
            display: block;
        }
        
        .carrusel-caption {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(0,0,0,0.7));
            color: white;
            padding: 1.5rem;
        }
        
        .carrusel-caption h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }
        
        .carrusel-controls {
            position: absolute;
            top: 50%;
            width: 100%;
            display: flex;
            justify-content: space-between;
            transform: translateY(-50%);
            padding: 0 1rem;
        }
        
        .carrusel-btn {
            background-color: rgba(255,255,255,0.7);
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            font-size: 1.2rem;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .carrusel-btn:hover {
            background-color: white;
        }
        
        .carrusel-indicators {
            display: flex;
            justify-content: center;
            margin-top: 1rem;
            gap: 10px;
        }
        
        .indicator {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background-color: #ccc;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .indicator.active {
            background-color: var(--primary);
        }
        
        /* Map Section */
        .map-section {
            padding: 4rem 0;
        }
        
        .map-container {
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            height: 400px;
        }
        
        #route-map {
            height: 100%;
            width: 100%;
        }
        
        /* WhatsApp Button */
        .whatsapp-btn {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background-color: #25D366;
            color: white;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.8rem;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            z-index: 1000;
            transition: transform 0.3s;
            text-decoration: none;
        }
        
        .whatsapp-btn:hover {
            transform: scale(1.1);
        }
        
        /* Footer */
        footer {
            background-color: var(--dark);
            color: var(--white);
            padding: 3rem 0 1rem;
        }
        
        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }
        
        .footer-column h3 {
            color: var(--primary);
            margin-bottom: 1.5rem;
            font-size: 1.2rem;
        }
        
        .footer-column ul {
            list-style: none;
        }
        
        .footer-column ul li {
            margin-bottom: 0.8rem;
        }
        
        .footer-column ul li a {
            color: #ddd;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-column ul li a:hover {
            color: var(--primary);
        }
        
        .social-icons {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
        }
        
        .social-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: rgba(255,255,255,0.1);
            display: flex;
            justify-content: center;
            align-items: center;
            transition: background-color 0.3s;
        }
        
        .social-icon:hover {
            background-color: var(--primary);
        }
        
        .footer-bottom {
            text-align: center;
            padding-top: 1.5rem;
            border-top: 1px solid rgba(255,255,255,0.1);
            color: #aaa;
            font-size: 0.9rem;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 1rem;
            }
            
            nav ul {
                gap: 1rem;
            }
            
            .hero h1 {
                font-size: 2.2rem;
            }
            
            .carrusel-item img {
                height: 300px;
            }
            
            /* Botón Watson Assistant */
.watson-btn {
    position: fixed;
    bottom: 90px;      /* arriba del botón WhatsApp */
    right: 20px;
    width: 60px;
    height: 60px;
    background-color: #f5c400; /* amarillo */
    color: #000;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    cursor: pointer;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    z-index: 9999;
}

            
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <div class="logo-icon">
                        <i class="fas fa-bus"></i>
                    </div>
                    <div class="logo-text">Lima<span>Travel</span></div>
                </div>
                <nav>
                    <ul>
                     <li><a href="web.jsp">Inicio</a></li>
                     <li><a href="rutas.jsp">Rutas</a></li>
                     <li><a href="contacto.jsp">Contáctanos</a></li>
                   </ul>
                </nav>
                <a href="https://wa.me/51987654321" style="text-decoration: none;"  class="btn-header">Reservar Ahora</a>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Descubre los Encantos de Lima</h1>
            <p>Explora los distritos más emblemáticos de la capital peruana con nuestro servicio de bus turístico. Disfruta de vistas panorámicas y descubre la historia y cultura de Lima de una manera única.</p>
            <a href="rutas.jsp" style="text-decoration: none;" class="btn-hero">Ver Rutas y Precios</a>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <div class="section-title">
                <h2>Por Qué Elegirnos</h2>
                <p>Disfruta de la mejor experiencia turística en Lima con nuestro servicio premium</p>
            </div>
            
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-map-marked-alt"></i>
                    </div>
                    <h3>Rutas Estratégicas</h3>
                    <p>Recorridos cuidadosamente diseñados para mostrar lo mejor de Lima</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-headphones"></i>
                    </div>
                    <h3>Audio Guía</h3>
                    <p>Explicaciones detalladas en múltiples idiomas durante todo el recorrido</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-bus"></i>
                    </div>
                    <h3>Buses Modernos</h3>
                    <p>Vehículos cómodos y seguros con techos panorámicos para mejor vista</p>
                </div>
                
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-ticket-alt"></i>
                    </div>
                    <h3>Flexibilidad</h3>
                    <p>Sube y baja en cualquier parada con tu ticket de 24 o 48 horas</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Tours Section -->
    <section class="tours">
        <div class="container">
            <div class="section-title">
                <h2>Nuestros Recorridos</h2>
                <p>Descubre Lima a través de nuestras rutas cuidadosamente diseñadas</p>
            </div>
            
            <div class="tours-grid">
                <div class="tour-card">
                    <div class="tour-img">
                        <img src="https://andinoperu.b-cdn.net/wp-content/uploads/2024/03/tour-por-lima-colonial-y-moderna-lima-peru-andino-peru-tours-1.webp" alt="Centro Histórico">
                    </div>
                    <div class="tour-info">
                        <h3 class="tour-title">Ruta Centro Histórico</h3>
                        <p class="tour-desc">Descubre la riqueza arquitectónica e histórica del centro de Lima, Patrimonio de la Humanidad.</p>
                        <div class="tour-details">
                            <div class="tour-detail">
                                <i class="far fa-clock"></i>
                                <span>2.5 horas</span>
                            </div>
                            <div class="tour-detail">
                                <i class="fas fa-map-marker-alt"></i>
                                <span>12 paradas</span>
                            </div>
                        </div>
                        <div class="tour-price">S/ 60.00</div>
                      <a href="https://wa.me/51987654321" style="text-decoration: none;"  class="btn-tour">Reservar Ahora</a>

                    </div>
                </div>
                
                <div class="tour-card">
                    <div class="tour-img">
                        <img src="https://media-cdn.tripadvisor.com/media/attractions-splice-spp-674x446/0b/0c/25/d8.jpg" alt="Miraflores y Barranco">
                    </div>
                    <div class="tour-info">
                        <h3 class="tour-title">Ruta Moderna</h3>
                        <p class="tour-desc">Explora los distritos más modernos y bohemios de Lima: Miraflores, Barranco y San Isidro.</p>
                        <div class="tour-details">
                            <div class="tour-detail">
                                <i class="far fa-clock"></i>
                                <span>2 horas</span>
                            </div>
                            <div class="tour-detail">
                                <i class="fas fa-map-marker-alt"></i>
                                <span>10 paradas</span>
                            </div>
                        </div>
                        <div class="tour-price">S/ 55.00</div>
                        <a href="https://wa.me/51987654321" style="text-decoration: none;"  class="btn-tour">Reservar Ahora</a>
                        
                    </div>
                </div>
                
                <div class="tour-card">
                    <div class="tour-img">
                        <img src="https://www.libertrekperutravel.com/wp-content/uploads/2023/10/parque-de-la-reserva-circuito-magico-del-agua.jpg" alt="Circuito Mágico">
                    </div>
                    <div class="tour-info">
                        <h3 class="tour-title">Ruta Nocturna</h3>
                        <p class="tour-desc">Disfruta de Lima iluminada con nuestro recorrido especial que incluye el Circuito Mágico del Agua.</p>
                        <div class="tour-details">
                            <div class="tour-detail">
                                <i class="far fa-clock"></i>
                                <span>3 horas</span>
                            </div>
                            <div class="tour-detail">
                                <i class="fas fa-map-marker-alt"></i>
                                <span>8 paradas</span>
                            </div>
                        </div>
                        <div class="tour-price">S/ 70.00</div>
                         <a href="https://wa.me/51987654321" style="text-decoration: none;"  class="btn-tour">Reservar Ahora</a>

                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Carrusel -->
    <section class="carrusel-section">
        <div class="container">
            <div class="section-title">
                <h2>Lugares Destacados</h2>
                <p>Algunos de los puntos más emblemáticos que visitarás en nuestro recorrido</p>
            </div>
            
            <div class="carrusel">
                <div class="carrusel-inner">
                    <div class="carrusel-item">
                        <img src="https://www.inkanmilkyway.com/wp-content/uploads/2020/05/plaza-de-armas-cusco-main-square-1024x476.png" alt="Plaza de Armas de Lima">
                        <div class="carrusel-caption">
                            <h3>Plaza de Armas de Lima</h3>
                            <p>El corazón histórico de la ciudad, rodeado de impresionante arquitectura colonial</p>
                        </div>
                    </div>
                    <div class="carrusel-item">
                        <img src="https://vt-web-bucket-1.s3.amazonaws.com/uploads/2022/01/13/shutterstock_682350025-2.jpg" alt="Malecón de Miraflores">
                        <div class="carrusel-caption">
                            <h3>Malecón de Miraflores</h3>
                            <p>Impresionantes vistas al Océano Pacífico desde los acantilados</p>
                        </div>
                    </div>
                    <div class="carrusel-item">
                        <img src="https://media-cdn.tripadvisor.com/media/attractions-splice-spp-674x446/07/36/7e/fd.jpg" alt="Circuito Mágico del Agua">
                        <div class="carrusel-caption">
                            <h3>Circuito Mágico del Agua</h3>
                            <p>El complejo de fuentes más grande del mundo en un parque público</p>
                        </div>
                    </div>
                </div>
                
                <div class="carrusel-controls">
                    <button class="carrusel-btn prev">&#10094;</button>
                    <button class="carrusel-btn next">&#10095;</button>
                </div>
                
                <div class="carrusel-indicators">
                    <span class="indicator active"></span>
                    <span class="indicator"></span>
                    <span class="indicator"></span>
                </div>
            </div>
        </div>
    </section>

    <!-- Map Section -->
    <section class="map-section">
        <div class="container">
            <div class="section-title">
                <h2>Mapa del Recorrido</h2>
                <p>Sigue nuestra ruta en el mapa interactivo</p>
            </div>
            
            <div class="map-container">
                <div id="route-map"></div>
            </div>
        </div>
    </section>

    <!-- WhatsApp Button -->
  
    
    <div class="watson-btn" onclick="window.watsonAssistantChatInstance.openWindow()">
    <i class="fas fa-comments"></i>
</div>


    

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <h3>LimaTravel Turístico</h3>
                    <p>Tu mejor opción para descubrir Lima de manera cómoda, segura y divertida. Recorremos los principales atractivos de la ciudad con explicaciones en múltiples idiomas.</p>
                    <div class="social-icons">
                        <a href="#" class="social-icon">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="#" class="social-icon">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="#" class="social-icon">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="#" class="social-icon">
                            <i class="fab fa-youtube"></i>
                        </a>
                    </div>
                </div>
                
                <div class="footer-column">
                    <h3>Enlaces Rápidos</h3>
                    <ul>
                        <li><a href="#">Inicio</a></li>
                        <li><a href="#">Rutas y Paradas</a></li>
                        <li><a href="#">Precios y Tickets</a></li>
                        <li><a href="#">Horarios</a></li>
                        <li><a href="#">Preguntas Frecuentes</a></li>
                    </ul>
                </div>
                
                <div class="footer-column">
                    <h3>Recorridos</h3>
                    <ul>
                        <li><a href="#">Ruta Centro Histórico</a></li>
                        <li><a href="#">Ruta Moderna</a></li>
                        <li><a href="#">Ruta Nocturna</a></li>
                        <li><a href="#">Tour Completo</a></li>
                    </ul>
                </div>
                
                <div class="footer-column">
                    <h3>Contacto</h3>
                    <ul>
                        <li><i class="fas fa-map-marker-alt"></i> Av. José Larco 123, Miraflores</li>
                        <li><i class="fas fa-phone"></i> +51 987 654 321</li>
                        <li><i class="fas fa-envelope"></i> info@limabusturistico.com</li>
                    </ul>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2023 LimaBus Turístico. Todos los derechos reservados.</p>
            </div>
        </div>
    </footer>

    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <script>
        // Inicializar mapa cuando el DOM esté listo
        document.addEventListener('DOMContentLoaded', function() {
            // Inicializar mapa
            var map = L.map('route-map').setView([-12.0464, -77.0428], 13);

            // Capa base
            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                attribution: '&copy; OpenStreetMap contributors'
            }).addTo(map);

            // Marcadores de ruta
            var markers = [
                {lat: -12.0531, lng: -77.0333, title: "Plaza San Martín"},
                {lat: -12.0498, lng: -77.0335, title: "Gran Hotel Bolívar"},
                {lat: -12.0490, lng: -77.0330, title: "Teatro Colón"},
                {lat: -12.0485, lng: -77.0315, title: "Jirón de la Unión"},
                {lat: -12.0492, lng: -77.0320, title: "Iglesia La Merced"},
                {lat: -12.0458, lng: -77.0305, title: "Plaza Mayor de Lima"},
                {lat: -12.0464, lng: -77.0305, title: "Palacio de Gobierno"},
                {lat: -12.0455, lng: -77.0310, title: "Catedral de Lima"},
                {lat: -12.0460, lng: -77.0315, title: "Palacio Municipal"},
                {lat: -12.0445, lng: -77.0320, title: "Iglesia de Santo Domingo"},
                {lat: -12.0440, lng: -77.0285, title: "Iglesia San Francisco"},
                {lat: -12.1200, lng: -77.0300, title: "Parque del Amor"},
                {lat: -12.0630, lng: -77.0365, title: "Circuito Mágico del Agua"}
            ];

            // Agregar marcadores al mapa
            markers.forEach(function(marker) {
                L.marker([marker.lat, marker.lng])
                    .addTo(map)
                    .bindPopup(marker.title);
            });

            // Polyline entre todos los puntos
            var polyline = L.polyline(
                markers.map(m => [m.lat, m.lng]),
                {color: '#D4A373', weight: 5, opacity: 0.7}
            ).addTo(map);

            // Ajustar zoom para mostrar toda la ruta
            map.fitBounds(polyline.getBounds());

            // Carrusel Functionality
            const carruselInner = document.querySelector('.carrusel-inner');
            const carruselItems = document.querySelectorAll('.carrusel-item');
            const prevBtn = document.querySelector('.carrusel-btn.prev');
            const nextBtn = document.querySelector('.carrusel-btn.next');
            const indicators = document.querySelectorAll('.indicator');
            
            let currentIndex = 0;
            const totalItems = carruselItems.length;
            
            function updateCarrusel() {
                carruselInner.style.transform = `translateX(-${currentIndex * 100}%)`;
                
                // Update indicators
                indicators.forEach((indicator, index) => {
                    if (index === currentIndex) {
                        indicator.classList.add('active');
                    } else {
                        indicator.classList.remove('active');
                    }
                });
            }
            
            function nextSlide() {
                currentIndex = (currentIndex + 1) % totalItems;
                updateCarrusel();
            }
            
            function prevSlide() {
                currentIndex = (currentIndex - 1 + totalItems) % totalItems;
                updateCarrusel();
            }
            
            // Event listeners
            nextBtn.addEventListener('click', nextSlide);
            prevBtn.addEventListener('click', prevSlide);
            
            // Add click events to indicators
            indicators.forEach((indicator, index) => {
                indicator.addEventListener('click', () => {
                    currentIndex = index;
                    updateCarrusel();
                });
            });
            
            // Auto slide every 5 seconds
            setInterval(nextSlide, 5000);
        });
    </script>
    <script>
  window.watsonAssistantChatOptions = {
    integrationID: "d045aeb3-add4-4887-b295-30fea3987ac3",
    region: "us-south",
    serviceInstanceID: "3d6e5f6f-bb68-4f91-a81f-d5183b9b1089",
    onLoad: async (instance) => {
        window.watsonAssistantChatInstance = instance;
        await instance.render();
    }
  };

  setTimeout(function(){
    const t = document.createElement('script');
    t.src =
      "https://web-chat.global.assistant.watson.appdomain.cloud/versions/" +
      (window.watsonAssistantChatOptions.clientVersion || "latest") +
      "/WatsonAssistantChatEntry.js";
    document.head.appendChild(t);
  }, 0);
</script>

    
</body>
</html>