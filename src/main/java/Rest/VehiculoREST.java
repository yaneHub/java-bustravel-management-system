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
import javax.ws.rs.core.Response.Status;

import model.Vehiculo;
import repository.impl.VehiculoImpl;

@Path("/Vehiculo")
public class VehiculoREST {
	
	VehiculoImpl veh = new VehiculoImpl();
	
	@GET
	@Path("/Listar")
	@Produces(MediaType.APPLICATION_JSON)
	public Response ListadoVehiculo() {
		List<Vehiculo> listar = veh.listaVehiculos();
		return Response.ok(listar).build();
	}
	
	@POST
	@Produces(MediaType.APPLICATION_JSON)
	@Consumes(MediaType.APPLICATION_JSON)
	public Response RegistrarVehiculo(Vehiculo vehiculo) {
		veh.registrarVehiculo(vehiculo);
		return Response.status(Status.CREATED).build();
	}
	
	@PUT
	@Path("/{id}")
	@Consumes(MediaType.APPLICATION_JSON)
	@Produces(MediaType.APPLICATION_JSON)
	public Response ActualizarVehiculo(@PathParam("id") int id, Vehiculo vehiculo) {
		vehiculo.setIdVehiculo(id);
		veh.actualizarVehiculo(vehiculo);
		return Response.ok().build();
	}
	
	@DELETE
	@Path("/{id}")
	@Produces(MediaType.APPLICATION_JSON)
	public Response EliminarVehiculo(@PathParam("id") int id) {
	    veh.eliminarVehiculo(id);
	    return Response.ok("{\"mensaje\": \"Vehículo eliminado correctamente\"}").build();
	}

	
	@GET
	@Path("/buscar/{placa}")
	@Produces(MediaType.APPLICATION_JSON)
	public Response BuscarPlaca(@PathParam("placa") String placa) {
	    Vehiculo encontrado = veh.buscarVehiculo(placa);
	    if (encontrado != null) {
	        return Response.ok(encontrado).build();
	    } else {
	        return Response.status(Response.Status.NOT_FOUND)
	                .entity("{\"error\": \"Vehículo no encontrado\"}")
	                .build();
	    }
	}
	
	
	@GET
	@Path("/id/{id}")
	@Produces(MediaType.APPLICATION_JSON)
	public Response BuscarId(@PathParam("id") int id) {
	    Vehiculo encontrado = veh.buscarId(id);
	    if (encontrado != null) {
	        return Response.ok(encontrado).build();
	    } else {
	        return Response.status(Response.Status.NOT_FOUND)
	                .entity("{\"error\": \"Vehículo no encontrado\"}")
	                .build();
	    }
	}

	
	

}
