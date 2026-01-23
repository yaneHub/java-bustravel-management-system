package Rest;

import java.util.List;
import javax.ws.rs.*;
import javax.ws.rs.core.*;

import model.RegistroAsistencia;
import repository.impl.RegistroAsistenciaImpl;

@Path("/Asistencia")
public class RegistroAsistenciaREST {

    RegistroAsistenciaImpl dao = new RegistroAsistenciaImpl();

    @GET
    @Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarAsistencias() {
        List<RegistroAsistencia> lista = dao.listarAsistencias();
        return Response.ok(lista).build();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response registrarAsistencia(RegistroAsistencia asistencia) {
        dao.registrarAsistencia(asistencia);
        return Response.status(Response.Status.CREATED)
                .entity("{\"mensaje\":\"Asistencia registrada correctamente\"}")
                .build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizarAsistencia(@PathParam("id") int id, RegistroAsistencia asistencia) {
        asistencia.setIdAsistencia(id);
        dao.actualizarAsistencia(asistencia);
        return Response.ok("{\"mensaje\":\"Asistencia actualizada correctamente\"}").build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminarAsistencia(@PathParam("id") int id) {
        dao.eliminarAsistencia(id);
        return Response.ok("{\"mensaje\":\"Asistencia eliminada correctamente\"}").build();
    }
    
    @GET
    @Path("/Listar/{idConductor}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarPorConductor(@PathParam("idConductor") int idConductor) {
        List<RegistroAsistencia> lista = dao.listarPorConductor(idConductor);
        return Response.ok(lista).build();
    }
}
