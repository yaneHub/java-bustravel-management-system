package Rest;

import java.util.List;

import javax.ws.rs.*;
import javax.ws.rs.core.*;

import model.Ruta;
import repository.IRuta;
import repository.impl.RutaImpl;

@Path("/Ruta")
public class RutaREST {

    RutaImpl dao = new RutaImpl();

    @GET
    @Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarRutas() {
        List<Ruta> lista = dao.listarRutas();
        return Response.ok(lista).build();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response registrarRuta(Ruta ruta) {
        dao.registrarRuta(ruta);
        return Response.status(Response.Status.CREATED)
                       .entity("{\"mensaje\": \"Ruta registrada correctamente\"}")
                       .build();
    }

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizarRuta(@PathParam("id") int id, Ruta ruta) {
        ruta.setIdRuta(id);
        dao.actualizarRuta(ruta);
        return Response.ok("{\"mensaje\": \"Ruta actualizada correctamente\"}").build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminarRuta(@PathParam("id") int id) {
        dao.eliminarRuta(id);
        return Response.ok("{\"mensaje\": \"Ruta eliminada correctamente\"}").build();
    }

    @GET
    @Path("/buscar/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarRuta(@PathParam("id") int id) {
        Ruta encontrada = dao.buscarRuta(id);
        if (encontrada != null) {
            return Response.ok(encontrada).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                           .entity("{\"error\": \"Ruta no encontrada\"}")
                           .build();
        }
    }
    

    @GET
    @Path("/ListarPorConductor/{idConductor}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarPorConductor(@PathParam("idConductor") int idConductor) {
        List<Ruta> lista = dao.listarPorConductor(idConductor);
        return Response.ok(lista).build();
    }


}
