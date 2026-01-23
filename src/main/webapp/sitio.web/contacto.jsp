<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contáctanos - Lima Bus Turístico</title>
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
        .contact-hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('https://www.isouthamerica.com/wp-content/uploads/2024/06/city-tour-lima1.jpg');
            background-size: cover;
            background-position: center;
            color: var(--white);
            padding: 13rem 0;
            text-align: center;
        }
        
        .contact-hero h1 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            font-weight: 700;
        }
        
        .contact-hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto;
        }
        
        /* Contact Section */
        .contact-section {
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
        
        .section-title p {
            color: var(--gray);
            max-width: 700px;
            margin: 0 auto;
        }
        
        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
        }
        
        /* Contact Form */
        .contact-form {
            background-color: var(--light);
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--dark);
        }
        
        .form-control {
            width: 100%;
            padding: 0.8rem 1rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
        }
        
        textarea.form-control {
            min-height: 150px;
            resize: vertical;
        }
        
        .btn-submit {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 1rem 2rem;
            border-radius: 4px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
        }
        
        .btn-submit:hover {
            background-color: var(--secondary);
        }
        
        /* Contact Info */
        .contact-info {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }
        
        .info-card {
            background-color: var(--light);
            padding: 1.5rem;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .info-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        
        .info-icon {
            width: 50px;
            height: 50px;
            background-color: var(--primary);
            color: var(--white);
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.2rem;
        }
        
        .info-title {
            font-size: 1.3rem;
            color: var(--dark);
        }
        
        .info-content p {
            margin-bottom: 0.5rem;
            color: var(--gray);
        }
        
        .info-content a {
            color: var(--primary);
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .info-content a:hover {
            color: var(--secondary);
        }
        
        /* FAQ Section */
        .faq-section {
            padding: 4rem 0;
            background-color: var(--light);
        }
        
        .faq-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .faq-item {
            margin-bottom: 1rem;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }
        
        .faq-question {
            background-color: var(--white);
            padding: 1.5rem;
            cursor: pointer;
            display: flex;
            justify-content: between;
            align-items: center;
            font-weight: 600;
            transition: background-color 0.3s;
        }
        
        .faq-question:hover {
            background-color: #f9f9f9;
        }
        
        .faq-question i {
            margin-left: auto;
            transition: transform 0.3s;
        }
        
        .faq-answer {
            background-color: var(--white);
            padding: 0 1.5rem;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s, padding 0.3s;
        }
        
        .faq-item.active .faq-answer {
            padding: 1.5rem;
            max-height: 500px;
        }
        
        .faq-item.active .faq-question i {
            transform: rotate(180deg);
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
        
        #contact-map {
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
            
            .contact-hero h1 {
                font-size: 2rem;
            }
            
            .contact-container {
                grid-template-columns: 1fr;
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
    <section class="contact-hero">
        <div class="container">
            <h1>Contáctanos</h1>
            <p>Estamos aquí para ayudarte. Ponte en contacto con nosotros para cualquier consulta, reserva o información adicional.</p>
        </div>
    </section>

    <!-- Contact Section -->
    <section class="contact-section">
        <div class="container">
            <div class="section-title">
                <h2>Ponte en Contacto</h2>
                <p>No dudes en escribirnos, estamos disponibles para responder todas tus preguntas</p>
            </div>
            
            <div class="contact-container">
                <!-- Contact Form -->
                <div class="contact-form">
                    <h3 style="margin-bottom: 1.5rem; color: var(--dark);">Envíanos un Mensaje</h3>
                    <form id="contactForm">
                        <div class="form-group">
                            <label for="name">Nombre Completo</label>
                            <input type="text" id="name" class="form-control" placeholder="Tu nombre completo" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Correo Electrónico</label>
                            <input type="email" id="email" class="form-control" placeholder="tu@email.com" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="phone">Teléfono</label>
                            <input type="tel" id="phone" class="form-control" placeholder="+51 987 654 321">
                        </div>
                        
                        <div class="form-group">
                            <label for="subject">Asunto</label>
                            <select id="subject" class="form-control" required>
                                <option value="" disabled selected>Selecciona un asunto</option>
                                <option value="reserva">Reserva de Tour</option>
                                <option value="informacion">Información General</option>
                                <option value="queja">Queja o Reclamo</option>
                                <option value="sugerencia">Sugerencia</option>
                                <option value="otros">Otros</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="message">Mensaje</label>
                            <textarea id="message" class="form-control" placeholder="Escribe tu mensaje aquí..." required></textarea>
                        </div>
                        
                        <button type="submit" class="btn-submit">Enviar Mensaje</button>
                    </form>
                </div>
                
                <!-- Contact Info -->
                <div class="contact-info">
                    <div class="info-card">
                        <div class="info-header">
                            <div class="info-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <h3 class="info-title">Nuestra Oficina</h3>
                        </div>
                        <div class="info-content">
                            <p>Av. José Larco 123, Miraflores</p>
                            <p>Lima, Perú</p>
                            <p><strong>Horario de atención:</strong></p>
                            <p>Lunes a Viernes: 8:00 AM - 7:00 PM</p>
                            <p>Sábados: 9:00 AM - 2:00 PM</p>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-header">
                            <div class="info-icon">
                                <i class="fas fa-phone-alt"></i>
                            </div>
                            <h3 class="info-title">Teléfonos</h3>
                        </div>
                        <div class="info-content">
                            <p><strong>Ventas y Reservas:</strong></p>
                            <p><a href="tel:+51123456789">+51 123 456 789</a></p>
                            <p><strong>Atención al Cliente:</strong></p>
                            <p><a href="tel:+51987654321">+51 987 654 321</a></p>
                            <p><strong>Emergencias:</strong></p>
                            <p><a href="tel:+51987654322">+51 987 654 322</a></p>
                        </div>
                    </div>
                    
                    <div class="info-card">
                        <div class="info-header">
                            <div class="info-icon">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <h3 class="info-title">Correo Electrónico</h3>
                        </div>
                        <div class="info-content">
                            <p><strong>Información General:</strong></p>
                            <p><a href="mailto:info@limabusturistico.com">info@limabusturistico.com</a></p>
                            <p><strong>Reservas:</strong></p>
                            <p><a href="mailto:reservas@limabusturistico.com">reservas@limabusturistico.com</a></p>
                            <p><strong>Soporte:</strong></p>
                            <p><a href="mailto:soporte@limabusturistico.com">soporte@limabusturistico.com</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- FAQ Section -->
    <section class="faq-section">
        <div class="container">
            <div class="section-title">
                <h2>Preguntas Frecuentes</h2>
                <p>Respuestas a las consultas más comunes de nuestros clientes</p>
            </div>
            
            <div class="faq-container">
                <div class="faq-item">
                    <div class="faq-question">
                        <span>¿Cómo puedo reservar un tour?</span>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Puedes reservar un tour de tres formas: a través de nuestro sitio web completando el formulario de reserva, llamando a nuestro número de ventas (+51 123 456 789), o visitando nuestra oficina en Av. José Larco 123, Miraflores.</p>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question">
                        <span>¿Cuáles son los métodos de pago aceptados?</span>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Aceptamos pagos en efectivo, tarjetas de crédito y débito (Visa, MasterCard, American Express), transferencias bancarias y también pagos a través de Yape y Plin.</p>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question">
                        <span>¿Puedo cancelar o modificar mi reserva?</span>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Sí, puedes cancelar o modificar tu reserva hasta 24 horas antes del tour sin ningún costo. Después de ese plazo, se aplicará un cargo por cancelación. Para modificaciones, contáctanos directamente.</p>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question">
                        <span>¿Los tours incluyen guía turístico?</span>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Sí, todos nuestros tours incluyen guía turístico profesional que habla español e inglés. También ofrecemos servicio de audio guía en otros idiomas como portugués, francés y alemán.</p>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question">
                        <span>¿Qué medidas de seguridad tienen implementadas?</span>
                        <i class="fas fa-chevron-down"></i>
                    </div>
                    <div class="faq-answer">
                        <p>Implementamos estrictos protocolos de seguridad: buses con mantenimiento regular, conductores certificados, seguros de viaje, y medidas sanitarias como desinfección constante de los vehículos.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Map Section -->
    <section class="map-section">
        <div class="container">
            <div class="section-title">
                <h2>Encuéntranos</h2>
                <p>Visita nuestra oficina principal en Miraflores</p>
            </div>
            
            <div class="map-container">
                <div id="contact-map"></div>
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
                        <li><a href="contactanos.html">Contáctanos</a></li>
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
        var map = L.map('contact-map').setView([-12.1200, -77.0300], 15);
        
        // Add tile layer
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        }).addTo(map);
        
        // Add marker for office location
        var officeMarker = L.marker([-12.1200, -77.0300]).addTo(map);
        officeMarker.bindPopup("<b>Oficina Principal LimaBus</b><br>Av. José Larco 123, Miraflores").openPopup();
        
        // FAQ functionality
        document.addEventListener('DOMContentLoaded', function() {
            const faqItems = document.querySelectorAll('.faq-item');
            
            faqItems.forEach(item => {
                const question = item.querySelector('.faq-question');
                
                question.addEventListener('click', () => {
                    // Close all other items
                    faqItems.forEach(otherItem => {
                        if (otherItem !== item) {
                            otherItem.classList.remove('active');
                        }
                    });
                    
                    // Toggle current item
                    item.classList.toggle('active');
                });
            });
            
            // Form submission
            const contactForm = document.getElementById('contactForm');
            
            contactForm.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // Get form data
                const name = document.getElementById('name').value;
                const email = document.getElementById('email').value;
                const subject = document.getElementById('subject').value;
                
                // In a real application, you would send this data to a server
                // For this example, we'll just show an alert
                alert(`¡Gracias ${name}! Hemos recibido tu mensaje sobre "${subject}". Te contactaremos pronto a ${email}.`);
                
                // Reset form
                contactForm.reset();
            });
        });
    </script>
</body>
</html>