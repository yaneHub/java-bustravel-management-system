package Rest;

import java.io.PrintWriter;
import java.util.List;

import javax.servlet.http.HttpServletResponse;
import javax.ws.rs.Consumes;
import javax.ws.rs.GET;
import javax.ws.rs.POST;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.ws.rs.core.Context;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import javax.ws.rs.core.Response.Status;
import util.ProcesoFinanciero;

import java.io.File;

import model.TblFinanzas;
import repository.impl.TblFinanzasImp; 

@Path("/movimientofinanciero")
public class ServicioRESTFin {

	 TblFinanzasImp finanzasDao = new TblFinanzasImp();

	    //1 LISTADO GENERAL
	    @GET
	    @Path("/listar")
	    @Produces(MediaType.APPLICATION_JSON)
	    public Response listar() {
	        List<TblFinanzas> lista = finanzasDao.ListarFinanza();
	        return Response.ok(lista).build();
	    }

	    //2 BUSCAR POR ID
	    @GET
	    @Path("/buscar/{id}")
	    @Produces(MediaType.APPLICATION_JSON)
	    public Response buscar(@PathParam("id") int id) {
	        TblFinanzas fin = finanzasDao.buscarFinanza(id);

	        if (fin == null) {
	            return Response.status(Response.Status.NOT_FOUND)
	                    .entity("{\"error\":\"Movimiento no encontrado\"}")
	                    .build();
	        }
	        return Response.ok(fin).build();
	    }

	    //3 REGISTRAR NUEVO MOVIMIENTO
	    @POST
	    @Path("/agregar")
	    @Consumes(MediaType.APPLICATION_JSON)
	    @Produces(MediaType.APPLICATION_JSON)
	    public Response agregar(TblFinanzas fin) {
	        // ... (VALIDACIONES SIN CAMBIOS) ...
	       
	        if (fin == null) {
	            return Response.status(Response.Status.BAD_REQUEST)
	                    .entity("{\"error\":\"El objeto financiero no puede ser nulo\"}")
	                    .build();
	        }
	        // 🔐 Validación estricta de tipo
	        String tipo = fin.getTipo().trim().toUpperCase();
	        if (!tipo.equals("INGRESO") && !tipo.equals("EGRESO")) {
	            return Response.status(Response.Status.BAD_REQUEST)
	                    .entity("{\"error\":\"El tipo solo puede ser INGRESO o EGRESO\"}")
	                    .build();
	        }
	        // Guardamos convertido ya válido
	        fin.setTipo(tipo);
	        if (fin.getMonto() <= 0) {
	            return Response.status(Response.Status.BAD_REQUEST)
	                    .entity("{\"error\":\"El monto debe ser positivo\"}")
	                    .build();
	        }
	        if (fin.getDescripcion() == null || fin.getDescripcion().trim().isEmpty()) {
	            return Response.status(Response.Status.BAD_REQUEST)
	                    .entity("{\"error\":\"La descripción es obligatoria\"}")
	                    .build();
	        }
	        if (fin.getFecha() == null || fin.getFecha().trim().isEmpty()) {
	            return Response.status(Response.Status.BAD_REQUEST)
	                    .entity("{\"error\":\"La fecha es obligatoria\"}")
	                    .build();
	        }
	        
	        try {
	        	// ** 1. MODIFICACIÓN CLAVE: Capturar el ID generado **
	        	int idGenerado = finanzasDao.AgregarFinanza(fin);
	        	
	        	if (idGenerado > 0) {
	        		
	        		// ** 2. INTEGRACIÓN DEL HILO ASÍNCRONO **
	        		// 2.1. Crear la tarea con el objeto finanza
	        		ProcesoFinanciero tareaAsincrona = new ProcesoFinanciero(fin);
	        		
	        		// 2.2. Crear el nuevo hilo para ejecutar la tarea
	        		Thread hiloSecundario = new Thread(tareaAsincrona);
	        		
	        		// 2.3. Iniciar la ejecución del hilo
	        		hiloSecundario.start(); // El servidor NO espera los 2.5 segundos de 'sleep'
	        		
	        		// ** 3. RESPUESTA INMEDIATA **
	        		// Devolver el ID generado al cliente (Respuesta 201 en milisegundos)
	                return Response.status(Response.Status.CREATED)
	                	.entity("{\"mensaje\":\"Movimiento registrado\", \"idmovimiento\":" + idGenerado + "}")
	                	.build();
	        	} else {
	        	    // Error al obtener el ID generado (raro si la inserción fue OK)
	        	    return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	                	.entity("{\"error\":\"Movimiento guardado, pero no se pudo obtener el ID\"}")
	                	.build();
	        	}
	        } catch (Exception e) {
	        	e.printStackTrace();
	        	return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	                .entity("{\"error\":\"Error al guardar el movimiento: " + e.getMessage() + "\"}")
	                .build();
	        }
	    }

	    // 4 EXPORTAR REPORTE A ARCHIVO CSV (Texto)
	    @GET
	    @Path("/descargarCSV/{nombreArchivo}")
	    @Produces("text/csv") 
	    public Response descargarReporteCSV(@PathParam("nombreArchivo") String nombreArchivo, 
	                                        @Context HttpServletResponse response) {
	        
	        try {
	        	TblFinanzasImp dao = new TblFinanzasImp();
	            List<TblFinanzas> lista = dao.ListarFinanza(); 

	            if (lista == null || lista.isEmpty()) {
	                return Response.status(Status.NOT_FOUND).entity("{\"error\":\"No hay datos para exportar.\"}").build();
	            }

	            // 1. Configurar las cabeceras HTTP para forzar la descarga
	            String fileName = nombreArchivo.toLowerCase().endsWith(".csv") ? nombreArchivo : nombreArchivo + ".csv";
	            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");
	            
	            // 2. Escribir directamente al flujo de respuesta HTTP
	            try (PrintWriter writer = response.getWriter()) {
	                
	                // *** CAMBIO CRÍTICO: Añadir el prefijo SEP=, para forzar el separador de columnas en Excel ***
	                writer.println("sep=,");
	                
	                // Encabezados del CSV
	                writer.println("ID,Fecha,Tipo,Monto,Descripcion");
	                
	                // Escribir los datos
	                for (TblFinanzas fin : lista) {
	                    writer.printf("%d,%s,%s,%.2f,\"%s\"\n", 
	                                  fin.getIdmovimiento(), 
	                                  fin.getFecha(), 
	                                  fin.getTipo(), 
	                                  fin.getMonto(), 
	                                  fin.getDescripcion().replace("\"", "\"\"")); 
	                }
	                
	                writer.flush();
	            }

	            // 3. Devolver una respuesta OK 200 
	            return Response.ok().build(); 

	        } catch (Exception e) {
	            e.printStackTrace();
	            return Response.serverError().entity("{\"error\":\"Error interno al generar el reporte: " + e.getMessage() + "\"}").build();
	        }
	    }
	    
	    //BOELTA
	    @GET
	    @Path("/generarBoleta/{idmovimiento}")
	    @Produces("application/pdf")
	    public Response generarBoletaPDF(@PathParam("idmovimiento") int idmovimiento) {
	    	 try {
	    	        // Crear carpeta si no existe
	    		 	String carpeta = System.getProperty("user.home") + "/Downloads/";
	    	        File directorio = new File(carpeta);
	    	        if (!directorio.exists()) {
	    	            directorio.mkdirs();
	    	        }

	    	        String ruta = carpeta + "boleta_" + idmovimiento + ".pdf";
	    	        String archivo = finanzasDao.generarBoletaPDF(idmovimiento, ruta);

	    	        if (archivo == null) {
	    	            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	    	                    .entity("Error: el método generarBoletaPDF devolvió null").build();
	    	        }

	    	        File file = new File(archivo);
	    	        if (!file.exists()) {
	    	            return Response.status(Response.Status.NOT_FOUND)
	    	                    .entity("Archivo no encontrado: " + archivo).build();
	    	        }

	    	        return Response.ok(file)
	    	                .header("Content-Disposition", "attachment; filename=\"boleta_" + idmovimiento + ".pdf\"")
	    	                .build();

	    	    } catch (Exception e) {
	    	        e.printStackTrace();
	    	        return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	    	                .entity("Error al generar boleta: " + e.getMessage()).build();
	    	    }
	    }

	    // Función de ayuda para simular el contenido del PDF (Debe ser reemplazada por código real de PDF)
	    /*private String generarContenidoPDFSimulado(TblFinanzas mov) {
	        // En la vida real, esto sería código binario de PDF, no texto.
	        // Lo simulamos como texto para mostrar la estructura.
	        return "--- BOLETA SIMULADA ---\n" + 
	               "Movimiento: " + mov.getIdmovimiento() + 
	               "\nFecha: " + mov.getFecha() + 
	               "\nTipo: " + mov.getTipo() + 
	               "\nMonto: S/ " + String.format("%.2f", mov.getMonto()) + 
	               "\nDescripcion: " + mov.getDescripcion() +
	               "\n-----------------------";
	    }*/
}
