<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Perfil del Conductor</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <style>
    body {
      background: linear-gradient(135deg, #f0e4d7, #d8c3a5);
      font-family: 'Poppins', sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      margin: 0;
    }

    .perfil-card {
      background-color: #fff;
      width: 420px;
      border-radius: 20px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
      padding: 35px;
      text-align: center;
      border-top: 6px solid #a67b5b;
    }

    .perfil-foto {
      width: 110px;
      height: 110px;
      border-radius: 50%;
      border: 5px solid #f0e4d7;
      object-fit: cover;
      margin-bottom: 10px;
      background-color: #eee;
    }

    .perfil-nombre {
      font-size: 1.4rem;
      font-weight: 600;
      color: #5c4033;
    }

    .perfil-sub {
      color: #9c7b5f;
      font-size: 0.9rem;
      margin-bottom: 25px;
    }

    label {
      text-align: left;
      display: block;
      color: #5c4033;
      font-weight: 500;
      margin-top: 10px;
    }

    input {
      width: 100%;
      padding: 10px 12px;
      border-radius: 10px;
      border: 1px solid #d8c3a5;
      background-color: #faf7f3;
      color: #4a3728;
      margin-top: 4px;
      font-size: 0.95rem;
      transition: all 0.2s ease-in-out;
    }

    input:focus {
      border-color: #a67b5b;
      box-shadow: 0 0 5px rgba(166, 123, 91, 0.4);
      outline: none;
    }

    input[readonly] {
      background-color: #f2ede9;
      color: #6c584c;
    }

    .btn-guardar {
      background-color: #a67b5b;
      color: white;
      border: none;
      border-radius: 15px;
      padding: 10px 20px;
      font-weight: 600;
      margin-top: 20px;
      width: 100%;
      transition: 0.3s;
    }

    .btn-guardar:hover {
      background-color: #8b6b4d;
      transform: scale(1.03);
    }

  </style>
</head>
<body>

  <div class="perfil-card">
    <img src="https://cdn-icons-png.flaticon.com/512/2922/2922506.png" class="perfil-foto" alt="Foto del conductor">
    <div class="perfil-nombre" id="nombreTitulo">Conductor</div>
    <div class="perfil-sub">Mi perfil personal</div>

    <form id="formPerfil">
      <input type="hidden" id="idConductor">

      <label for="nombre">Nombre completo</label>
      <input type="text" id="nombre" placeholder="Tu nombre">

      <label for="dni">DNI</label>
      <input type="text" id="dni" placeholder="Tu DNI" readonly>

      <label for="licencia">Licencia</label>
      <input type="text" id="licencia" placeholder="Tu licencia">

      <label for="telefono">Teléfono</label>
      <input type="text" id="telefono" placeholder="Tu teléfono">

      <label for="estado">Estado</label>
      <input type="text" id="estado" placeholder="Activo/Inactivo">

      <button type="submit" class="btn-guardar">Guardar Cambios</button>
    </form>
  </div>

  <script>
    document.addEventListener("DOMContentLoaded", async () => {
      const idConductor = <%= session.getAttribute("idConductor") %>;
      console.log("🆔 ID CONDUCTOR:", idConductor);

      if (!idConductor) {
        Swal.fire("Error", "No se encontró el ID del conductor.", "error");
        return;
      }

      try {
        const url = `http://localhost:8080/Gestion_Transporte/api/Crud/Buscar/${idConductor}`;
        const response = await fetch(url);
        const data = await response.json();

        document.getElementById("idConductor").value = data.idConductor;
        document.getElementById("nombre").value = data.nombre;
        document.getElementById("dni").value = data.dni;
        document.getElementById("licencia").value = data.licencia;
        document.getElementById("telefono").value = data.telefono;
        document.getElementById("estado").value = data.estado;
        document.getElementById("nombreTitulo").textContent = data.nombre;
      } catch (error) {
        console.error(error);
        Swal.fire("Error", "No se pudieron cargar los datos del perfil.", "error");
      }
    });

    document.getElementById("formPerfil").addEventListener("submit", async (e) => {
      e.preventDefault();

      const conductor = {
        idConductor: document.getElementById("idConductor").value,
        idUsuario: <%= session.getAttribute("idUsuario") %>, 
        nombre: document.getElementById("nombre").value,
        dni: document.getElementById("dni").value,
        licencia: document.getElementById("licencia").value,
        telefono: document.getElementById("telefono").value,
        estado: document.getElementById("estado").value
      };

      try {
    	  const response = await fetch("http://localhost:8080/Gestion_Transporte/api/Crud/Actualizar", {
    		  method: "PUT",
    		  headers: { "Content-Type": "application/json" },
    		  body: JSON.stringify(conductor)
    		});


        if (response.ok) {
          Swal.fire({
            title: "✅ Datos guardados",
            text: "Los cambios se actualizaron correctamente.",
            icon: "success",
            confirmButtonColor: "#a67b5b"
          });
        } else {
          Swal.fire("❌ Error", "No se pudieron guardar los cambios.", "error");
        }
      } catch (error) {
        console.error(error);
        Swal.fire("Error", "Ocurrió un problema al guardar.", "error");
      }
    });
  </script>

</body>
</html>
