package Rest;

import java.util.List;

import javax.ws.rs.*;
import javax.ws.rs.core.*;

import model.AsignacionRuta;
import repository.impl.AsignacionRutaImpl;

@Path("/AsignacionRuta")
public class AsignacionRutaREST {

    AsignacionRutaImpl dao = new AsignacionRutaImpl();

    @GET
    @Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarAsignaciones() {
        List<AsignacionRuta> lista = dao.listarAsignaciones();
        return Response.ok(lista).build();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response registrarAsignacion(AsignacionRuta a) {
        dao.registrarAsignacion(a);
        return Response.status(Response.Status.CREATED)
                       .entity("{\"mensaje\": \"Asignación registrada correctamente\"}")
                       .build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizarAsignacion(@PathParam("id") int id, AsignacionRuta a) {
        a.setIdAsignacion(id);
        dao.actualizarAsignacion(a);
        return Response.ok("{\"mensaje\": \"Asignación actualizada correctamente\"}").build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminarAsignacion(@PathParam("id") int id) {
        dao.eliminarAsignacion(id);
        return Response.ok("{\"mensaje\": \"Asignación eliminada correctamente\"}").build();
    }

    @GET
    @Path("/buscar/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarAsignacion(@PathParam("id") int id) {
        AsignacionRuta a = dao.buscarAsignacion(id);
        if (a != null) {
            return Response.ok(a).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                           .entity("{\"error\": \"Asignación no encontrada\"}")
                           .build();
        }
    }
}
