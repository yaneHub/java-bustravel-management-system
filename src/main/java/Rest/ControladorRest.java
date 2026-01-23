package Rest;

import java.util.List;

import javax.ws.rs.Consumes;
import javax.ws.rs.DELETE;
import javax.ws.rs.GET;
import javax.ws.rs.POST;
import javax.ws.rs.PUT;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;

import model.TblConductor;
import repository.impl.ConductorImp;



@Path("/Crud")
public class ControladorRest {
	ConductorImp  coimp=new ConductorImp();
	
	
	   @POST
	    @Path("/Registrar")
	    @Consumes(MediaType.APPLICATION_JSON)
	    @Produces(MediaType.APPLICATION_JSON)
	    public Response registrarConductor(TblConductor conductor) {
	        try {
	            // Llamamos al m�todo del DAO
	            coimp.registrarConductor(conductor);
	            return Response.status(Response.Status.CREATED)
	                    .entity("{\"mensaje\": \"Conductor registrado correctamente.\"}")
	                    .build();
	        } catch (Exception e) {
	            e.printStackTrace();
	            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	                    .entity("{\"error\": \"Error al registrar el conductor: " + e.getMessage() + "\"}")
	                    .build();
	        }
	    }
	   
	   
	   @PUT
	   @Path("/Actualizar")
	   @Consumes(MediaType.APPLICATION_JSON)
	   @Produces(MediaType.APPLICATION_JSON)
	   public Response actualizarConductor(TblConductor conductor) {
	       try {
	           if (conductor.getIdConductor() == 0) {
	               return Response.status(Response.Status.BAD_REQUEST)
	                       .entity("{\"error\": \"Debe especificar un ID de conductor v�lido para actualizar.\"}")
	                       .build();
	           }

	           coimp.actualizarConductor(conductor);

	           return Response.ok("{\"mensaje\": \"Conductor actualizado correctamente.\"}")
	                   .build();

	       } catch (Exception e) {
	           e.printStackTrace();
	           return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	                   .entity("{\"error\": \"Error al actualizar conductor: " + e.getMessage() + "\"}")
	                   .build();
	       }
	   }
	   
	   
	   
	   @DELETE
	   @Path("/Eliminar/{id}")
	   @Produces(MediaType.APPLICATION_JSON)
	   public Response eliminarConductor(@PathParam("id") int id) {
	       try {
	           TblConductor conductor = new TblConductor();
	           conductor.setIdConductor(id);

	           coimp.eliminarConductor(conductor);

	           return Response.ok("{\"mensaje\": \"Conductor eliminado correctamente.\"}")
	                   .build();

	       } catch (Exception e) {
	           e.printStackTrace();
	           return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
	                   .entity("{\"error\": \"Error al eliminar conductor: " + e.getMessage() + "\"}")
	                   .build();
	       }
	   }

	
	@GET
	@Path("/Listado")
	@Produces(MediaType.APPLICATION_JSON)
	public Response ListadoEmpleado(){
		List<TblConductor> listar=coimp.listarConductores();
		return Response.ok(listar).build();
	} 


	@GET
	@Path("/Buscar/{id}")
	@Produces(MediaType.APPLICATION_JSON)
	public Response buscarConductor(@PathParam("id") int id) {
	    TblConductor co = new TblConductor();
	    co.setIdConductor(id);
	    TblConductor resultado = coimp.buscarConductor(co);
	    
	    if (resultado != null) {
	        return Response.ok(resultado).build();
	    } else {
	        return Response.status(Response.Status.NOT_FOUND)
	                .entity("No se encontr� el conductor con ID: " + id)
	                .build();
	    }
	}

}