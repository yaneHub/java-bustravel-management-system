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

import model.Mantenimiento;
import repository.impl.MantenimientoImpl;

@Path("/Mantenimiento")
public class MantenimientoREST {
	MantenimientoImpl repo = new MantenimientoImpl();
	
	@GET
	@Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listar() {
        List<Mantenimiento> lista = repo.listarMantenimientos();
        return Response.ok(lista).build();
    }

    @GET
    @Path("/tipo/{tipo}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarPorTipo(@PathParam("tipo") String tipo) {
        Mantenimiento m = repo.buscarMantenimiento(tipo);
        if (m != null) {
            return Response.ok(m).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                    .build();
        }
    }

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    public Response registrar(Mantenimiento m) {
        repo.registrarMantenimiento(m);
        return Response.status(Response.Status.CREATED).build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizar(@PathParam("id") int id, Mantenimiento m) {
    	m.setIdMantenimiento(id);
        repo.actualizarMantenimiento(m);
        return Response.ok().build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminar(@PathParam("id") int id) {
        repo.eliminarMantenimiento(id);
        return Response.ok().build();
    }
    
    @GET
    @Path("{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarPorId(@PathParam("id") int id) {
        Mantenimiento m = repo.buscarId(id);
        if (m != null) {
            return Response.ok(m).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                    .build();
        }
    }

}
