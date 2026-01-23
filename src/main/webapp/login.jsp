<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sistema de Transporte - Login</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root {
      --bg-dark: #2c1b10;
      --accent: #d4a373;
      --accent-light: #e6b980;
      --card-bg: rgba(45, 27, 16, 0.9);
      --bg-img: url('https://www.peru.travel/Contenido/Atractivo/Imagen/es/14/1.1/Principal/centro-historico-de-lima.jpg');
    }

    html, body {
      height: 100%;
      margin: 0;
      font-family: 'Poppins', 'Segoe UI', sans-serif;
      background: var(--bg-dark);
      overflow: hidden;
    }

    .split {
      display: flex;
      min-height: 100vh;
      align-items: stretch;
    }

    /* --- IZQUIERDA --- */
    .left {
      flex: 0 0 55%;
      position: relative;
      background-image: var(--bg-img);
      background-size: cover;
      background-position: center;
      animation: zoomIn 25s ease-in-out infinite alternate;
    }

    .left::before {
      content: "";
      position: absolute;
      inset: 0;
      background: linear-gradient(90deg, rgba(44,27,16,0.85), rgba(44,27,16,0.6));
      z-index: 1;
    }

    .left-inner {
      position: relative;
      z-index: 2;
      height: 100%;
      display: flex;
      align-items: center;
      padding-left: 8%;
      animation: fadeSlideIn 1.5s ease forwards;
    }

    .welcome {
      max-width: 560px;
      color: #f5e6d3;
    }

    .welcome h1 {
      font-size: clamp(1.5rem, 4vw, 4rem);
      font-weight: 800;
      margin-bottom: 1rem;
      letter-spacing: -0.4px;
    }

    .welcome p.lead {
      color: rgba(250,240,225,0.9);
      font-size: 1.25rem;
      line-height: 1.6;
    }

    /* --- DERECHA --- */
    .right {
      flex: 0 0 45%;
      display: flex;
      align-items: center;
      justify-content: center;
      background: radial-gradient(circle at 40% 20%, #3b2414, #1e1209);
      padding: 48px;
      position: relative;
    }

    .login-card {
      width: 100%;
      max-width: 480px;
      background: var(--card-bg);
      border-radius: 16px;
      padding: 38px;
      box-shadow: 0 0 25px rgba(180,120,70,0.3);
      color: #fdf5ee;
      transform: translateX(50px);
      opacity: 0;
      animation: slideInRight 1.2s ease forwards .3s;
    }

    .login-card:hover {
      box-shadow: 0 0 35px rgba(200,150,90,0.35);
      transition: box-shadow 0.4s ease;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 20px;
    }

    .brand .mark {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background: linear-gradient(135deg, var(--accent), var(--accent-light));
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 800;
      font-size: 20px;
      color: #2c1b10;
      box-shadow: 0 6px 20px rgba(200,150,90,0.3);
    }

    .brand .title {
      font-size: 1.8rem;
      font-weight: 700;
    }

    label {
      color: rgba(250,240,225,0.9);
      font-weight: 600;
      font-size: 1rem;
    }

    .form-control {
      background: rgba(255,255,255,0.07);
      border: 1px solid rgba(255,255,255,0.08);
      color: #fdf5ee;
      border-radius: 8px;
      padding: .9rem 1rem;
      transition: box-shadow .3s ease;
    }

    .form-control:focus {
      box-shadow: 0 0 8px rgba(230,185,128,0.4);
      border-color: var(--accent);
      outline: none;
    }

    .btn-primary {
      background: linear-gradient(90deg, var(--accent), var(--accent-light));
      border: none;
      padding: .9rem;
      font-weight: 700;
      font-size: 1.2rem;
      border-radius: 10px;
      color: #2c1b10;
      box-shadow: 0 0 15px rgba(212,163,115,0.3);
      transition: transform .3s, box-shadow .3s;
    }

    .btn-primary:hover {
      transform: translateY(-2px);
      box-shadow: 0 0 25px rgba(230,185,128,0.6);
    }

    footer {
      position: absolute;
      bottom: 10px;
      width: 100%;
      text-align: center;
      color: rgba(250,240,225,0.7);
      font-size: 13px;
    }

    @keyframes zoomIn { from { transform: scale(1); } to { transform: scale(1.08); } }
    @keyframes fadeSlideIn { 0% { opacity: 0; transform: translateX(-50px); } 100% { opacity: 1; transform: translateX(0); } }
    @keyframes slideInRight { 0% { opacity: 0; transform: translateX(60px); } 100% { opacity: 1; transform: translateX(0); } }

    @media (max-width: 992px) {
      .left { display: none; }
      .right { flex: 1 1 100%; }
    }
  </style>
</head>
<body>

  <div class="split">
    <!-- SECCIÓN IZQUIERDA -->
    <section class="left">
      <div class="left-inner">
        <div class="welcome">
          <h1>Bienvenido al <strong>Sistema de Transporte</strong></h1>
          <p class="lead">
            Administra rutas, choferes y unidades de manera rápida y segura.
            Accede al sistema para continuar con tus operaciones.
          </p>
        </div>
      </div>
    </section>

    <!-- SECCIÓN DERECHA -->
    <main class="right">
      <div class="login-card">
        <div class="brand">
          <div class="mark">LT</div>
          <div>
            <div class="title">Lima<span style="color:var(--accent-light)">Travel</span></div>
            <div class="subtitle">Acceso al Sistema</div>
          </div>
        </div>

        <form action="LoginServlet" method="post">
          <div class="mb-3">
            <label for="correo">Correo electrónico</label>
            <input id="correo" name="correo" type="email" class="form-control" placeholder="usuario@empresa.com" required>
          </div>

          <div class="mb-3">
            <label for="clave">Contraseña</label>
            <input id="clave" name="clave" type="password" class="form-control" placeholder="Ingrese su contraseña" required>
          </div>

          <div class="mb-3">
            <label for="rol">Rol</label>
            <select id="rol" name="rol" class="form-control" required>
              <option value="">Seleccione rol</option>
              <option value="Administrador">Administrador</option>
              <option value="Conductor">Conductor</option>
            </select>
          </div>

          <div class="d-grid mt-4">
            <button type="submit" class="btn btn-primary">Iniciar sesión</button>
          </div>
        </form>
      </div>
    </main>
  </div>

  <footer>© 2025 Sistema de Transporte - Todos los derechos reservados</footer>

</body>
</html>
