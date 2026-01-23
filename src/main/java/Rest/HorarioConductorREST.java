package Rest;

import java.util.List;

import javax.ws.rs.*;
import javax.ws.rs.core.*;

import model.HorarioConductor;
import repository.impl.HorarioConductorImpl;

@Path("/HorarioConductor")
public class HorarioConductorREST {

    HorarioConductorImpl dao = new HorarioConductorImpl();

    @GET
    @Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarHorarios() {
        List<HorarioConductor> lista = dao.listarHorarios();
        return Response.ok(lista).build();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response registrarHorario(HorarioConductor h) {
        dao.registrarHorario(h);
        return Response.status(Response.Status.CREATED)
                       .entity("{\"mensaje\": \"Horario registrado correctamente\"}")
                       .build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizarHorario(@PathParam("id") int id, HorarioConductor h) {
        h.setIdHorario(id);
        dao.actualizarHorario(h);
        return Response.ok("{\"mensaje\": \"Horario actualizado correctamente\"}").build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminarHorario(@PathParam("id") int id) {
        dao.eliminarHorario(id);
        return Response.ok("{\"mensaje\": \"Horario eliminado correctamente\"}").build();
    }

    @GET
    @Path("/buscar/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarHorario(@PathParam("id") int id) {
        HorarioConductor h = dao.buscarHorario(id);
        if (h != null) {
            return Response.ok(h).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                           .entity("{\"error\": \"Horario no encontrado\"}")
                           .build();
        }
    }
    
    @GET
    @Path("/ListarPorConductor/{idConductor}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarPorConductor(@PathParam("idConductor") int idConductor) {
        List<HorarioConductor> lista = dao.listarPorConductor(idConductor);
        return Response.ok(lista).build();
    }

}
