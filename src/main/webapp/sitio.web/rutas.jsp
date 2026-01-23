<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rutas - Lima Bus Turístico</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.7.1/dist/leaflet.css" />
    <style>
        :root {
            --primary: #D4A373;
            --secondary: #8B4513;
            --accent: #C44536;
            --dark: #2C2C2C;
            --light: #F8F5F0;
            --gray: #6C757D;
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
        
        nav ul li a.active {
            color: var(--primary);
        }
        
        nav ul li a.active::after {
            content: '';
            position: absolute;
            width: 100%;
            height: 2px;
            bottom: -5px;
            left: 0;
            background-color: var(--primary);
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
        .route-hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://cdn.city-sightseeing.it/Destination/6/ef39dc01-f23b-43c9-afb7-d5ff31075ef1.jpg');
            background-size: cover;
            background-position: center;
            color: var(--white);
            padding: 11rem 0;
            text-align: center;
        }
        
        .route-hero h1 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            font-weight: 700;
        }
        
        .route-hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto;
        }
        
        /* Route Info */
        .route-info {
            padding: 3rem 0;
            background-color: var(--light);
        }
        
        .info-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }
        
        .info-card {
            background-color: var(--white);
            border-radius: 8px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .info-icon {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }
        
        .info-card h3 {
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }
        
        .info-card p {
            color: var(--gray);
        }
        
        /* Timeline Section */
        .timeline-section {
            padding: 4rem 0;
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
        
        .timeline {
            position: relative;
            max-width: 800px;
            margin: 0 auto;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            width: 4px;
            background-color: var(--primary);
            top: 0;
            bottom: 0;
            left: 50%;
            margin-left: -2px;
        }
        
        .timeline-item {
            padding: 10px 40px;
            position: relative;
            width: 50%;
            box-sizing: border-box;
        }
        
        .timeline-item:nth-child(odd) {
            left: 0;
        }
        
        .timeline-item:nth-child(even) {
            left: 50%;
        }
        
        .timeline-content {
            padding: 20px;
            background-color: var(--white);
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            position: relative;
        }
        
        .timeline-item:nth-child(odd) .timeline-content::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            right: -10px;
            top: 20px;
            background-color: var(--white);
            transform: rotate(45deg);
            box-shadow: 2px -2px 2px rgba(0,0,0,0.1);
        }
        
        .timeline-item:nth-child(even) .timeline-content::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            left: -10px;
            top: 20px;
            background-color: var(--white);
            transform: rotate(45deg);
            box-shadow: -2px 2px 2px rgba(0,0,0,0.1);
        }
        
        .timeline-time {
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .timeline-title {
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: var(--dark);
        }
        
        .timeline-desc {
            color: var(--gray);
            font-size: 0.95rem;
        }
        
        .timeline-icon {
            position: absolute;
            width: 40px;
            height: 40px;
            background-color: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            right: -20px;
            top: 15px;
            z-index: 10;
        }
        
        .timeline-item:nth-child(even) .timeline-icon {
            left: -20px;
            right: auto;
        }
        
        /* Map Section */
        .map-section {
            padding: 3rem 0;
            background-color: var(--light);
        }
        
        .map-container {
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            height: 500px;
        }
        
        #route-map {
            height: 100%;
            width: 100%;
        }
        
        /* Booking Section */
        .booking-section {
            padding: 4rem 0;
            text-align: center;
        }
        
        .booking-card {
            background-color: var(--white);
            border-radius: 8px;
            padding: 2.5rem;
            max-width: 600px;
            margin: 0 auto;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .booking-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: var(--dark);
        }
        
        .price {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1.5rem;
        }
        
        .price span {
            font-size: 1rem;
            color: var(--gray);
        }
        
        .features-list {
            list-style: none;
            margin-bottom: 2rem;
            text-align: left;
        }
        
        .features-list li {
            padding: 0.5rem 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .features-list li i {
            color: var(--primary);
        }
        
        .btn-booking {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 1rem 2rem;
            border-radius: 4px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
        }
        
        .btn-booking:hover {
            background-color: var(--secondary);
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
            
            .route-hero h1 {
                font-size: 2rem;
            }
            
            .timeline::before {
                left: 31px;
            }
            
            .timeline-item {
                width: 100%;
                padding-left: 70px;
                padding-right: 25px;
            }
            
            .timeline-item:nth-child(even) {
                left: 0;
            }
            
            .timeline-icon {
                left: 11px !important;
                right: auto !important;
            }
            
            .timeline-item:nth-child(odd) .timeline-content::after,
            .timeline-item:nth-child(even) .timeline-content::after {
                left: -10px;
                right: auto;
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
    <section class="route-hero">
        <div class="container">
            <h1>Nuestro Itinerario</h1>
            <p>Descubre los encantos de Lima a través de nuestro recorrido más completo que combina historia, cultura y diversión</p>
        </div>
    </section>

    <!-- Route Info -->
    <section class="route-info">
        <div class="container">
            <div class="info-cards">
                <div class="info-card">
                    <div class="info-icon">
                        <i class="far fa-clock"></i>
                    </div>
                    <h3>Duración</h3>
                    <p>4.5 horas aproximadamente</p>
                </div>
                
                <div class="info-card">
                    <div class="info-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <h3>Paradas</h3>
                    <p>12 puntos de interés</p>
                </div>
                
                <div class="info-card">
                    <div class="info-icon">
                        <i class="fas fa-language"></i>
                    </div>
                    <h3>Idiomas</h3>
                    <p>Español, inglés, portugués</p>
                </div>
                
                <div class="info-card">
                    <div class="info-icon">
                        <i class="fas fa-bus"></i>
                    </div>
                    <h3>Frecuencia</h3>
                    <p>Salidas cada 30 minutos</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Timeline Section -->
    <section class="timeline-section">
        <div class="container">
            <div class="section-title">
                <h2>Itinerario del Recorrido</h2>
                <p>Sigue nuestro itinerario paso a paso para no perderte ningún detalle</p>
            </div>
            
            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 09:00 AM</div>
                        <h3 class="timeline-title">Plaza San Martín</h3>
                        <p class="timeline-desc">Punto de encuentro y inicio del recorrido. Conoce la historia de esta importante plaza dedicada al libertador José de San Martín.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 09:15 AM</div>
                        <h3 class="timeline-title">Gran Hotel Bolívar</h3>
                        <p class="timeline-desc">Admira la arquitectura de este emblemático hotel que ha alojado a personalidades importantes desde 1924.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-hotel"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 09:30 AM</div>
                        <h3 class="timeline-title">Teatro Colón</h3>
                        <p class="timeline-desc">Vista exterior de este histórico teatro que ha sido escenario de importantes eventos culturales desde 1914.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-theater-masks"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 09:45 AM</div>
                        <h3 class="timeline-title">Jirón de la Unión</h3>
                        <p class="timeline-desc">Paseo por esta tradicional calle peatonal, corazón comercial y social del Lima antiguo.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-walking"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 10:00 AM</div>
                        <h3 class="timeline-title">Iglesia La Merced</h3>
                        <p class="timeline-desc">Visita a esta histórica iglesia que alberga valiosas obras de arte religioso y arquitectura colonial.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-church"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 10:30 AM</div>
                        <h3 class="timeline-title">Plaza Mayor de Lima</h3>
                        <p class="timeline-desc">Corazón histórico de la ciudad, fundada por Francisco Pizarro en 1535.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-monument"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 10:45 AM</div>
                        <h3 class="timeline-title">Palacio de Gobierno</h3>
                        <p class="timeline-desc">Vista exterior de la sede del poder ejecutivo peruano y residencia oficial del Presidente.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-landmark"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 11:00 AM</div>
                        <h3 class="timeline-title">Catedral de Lima</h3>
                        <p class="timeline-desc">Vista exterior de la principal iglesia de Perú, construida en el siglo XVI y reconstruida tras terremotos.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-cross"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 11:15 AM</div>
                        <h3 class="timeline-title">Palacio Municipal</h3>
                        <p class="timeline-desc">Vista exterior del edificio que alberga la Municipalidad de Lima, con su imponente arquitectura.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-building"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 11:30 AM</div>
                        <h3 class="timeline-title">Iglesia de Santo Domingo</h3>
                        <p class="timeline-desc">Visita a este complejo religioso que alberga los restos de Santa Rosa de Lima y San Martín de Porres.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-place-of-worship"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 11:45 AM</div>
                        <h3 class="timeline-title">Iglesia San Francisco</h3>
                        <p class="timeline-desc">Vista exterior del conjunto arquitectónico que incluye la iglesia y el convento de San Francisco.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-church"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 12:15 PM</div>
                        <h3 class="timeline-title">Degustación de Pisco</h3>
                        <p class="timeline-desc">Parada para degustar el pisco, bebida bandera de Perú, en un establecimiento tradicional.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-wine-glass-alt"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 01:00 PM</div>
                        <h3 class="timeline-title">Parque del Amor</h3>
                        <p class="timeline-desc">Visita exterior a este emblemático parque en Miraflores, con impresionantes vistas al Océano Pacífico.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-heart"></i>
                    </div>
                </div>
                
                <div class="timeline-item">
                    <div class="timeline-content">
                        <div class="timeline-time"><i class="far fa-clock"></i> 01:30 PM</div>
                        <h3 class="timeline-title">Circuito Mágico del Agua</h3>
                        <p class="timeline-desc">Vista exterior del famoso parque de las aguas, considerado el complejo de fuentes más grande del mundo.</p>
                    </div>
                    <div class="timeline-icon">
                        <i class="fas fa-tint"></i>
                    </div>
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

    <!-- Booking Section -->
    <section class="booking-section">
        <div class="container">
            <div class="booking-card">
                <h3>Reserva tu Tour Ahora</h3>
                <div class="price">S/ 75.00 <span>por persona</span></div>
                
                <ul class="features-list">
                    <li><i class="fas fa-check"></i> Recorrido completo de 4.5 horas</li>
                    <li><i class="fas fa-check"></i> Guía turístico en varios idiomas</li>
                    <li><i class="fas fa-check"></i> Degustación de pisco incluida</li>
                    <li><i class="fas fa-check"></i> Transporte en bus panorámico</li>
                    <li><i class="fas fa-check"></i> Cancelación gratuita hasta 24h antes</li>
                </ul>
                
                <button class="btn-booking">Reservar Ahora</button>
            </div>
        </div>
    </section>

    <!-- WhatsApp Button -->
    <a href="https://wa.me/51987654321" class="whatsapp-btn" target="_blank">
        <i class="fab fa-whatsapp"></i>
    </a>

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
                        <li><a href="index.html">Inicio</a></li>
                        <li><a href="rutas.html">Rutas y Paradas</a></li>
                        <li><a href="precios.html">Precios y Tickets</a></li>
                        <li><a href="horarios.html">Horarios</a></li>
                        <li><a href="faq.html">Preguntas Frecuentes</a></li>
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

    <script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
    <script>
        // Initialize map
        var map = L.map('route-map').setView([-12.0464, -77.0428], 13);
        
        // Add tile layer
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        }).addTo(map);
        
        // Add route markers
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
        
        // Add markers to map
        markers.forEach(function(marker) {
            L.marker([marker.lat, marker.lng])
                .addTo(map)
                .bindPopup(marker.title);
        });
        
        // Add polyline for route
        var polyline = L.polyline(
            markers.map(m => [m.lat, m.lng]),
            {color: '#D4AF37', weight: 5, opacity: 0.7}
        ).addTo(map);
        
        // Fit map to show all markers
        map.fitBounds(polyline.getBounds());
        
        // Timeline animation
        document.addEventListener('DOMContentLoaded', function() {
            const timelineItems = document.querySelectorAll('.timeline-item');
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });
            
            timelineItems.forEach(item => {
                item.style.opacity = '0';
                item.style.transform = 'translateY(20px)';
                item.style.transition = 'opacity 0.5s, transform 0.5s';
                observer.observe(item);
            });
        });
    </script>
</body>
</html>