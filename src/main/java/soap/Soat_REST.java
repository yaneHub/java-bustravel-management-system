package soap;

import java.awt.PageAttributes.MediaType;
import java.time.LocalDate;
import java.util.List;

import javax.ws.rs.Consumes;
import javax.ws.rs.GET;
import javax.ws.rs.POST;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.ws.rs.core.Response;

@Path("/soat")
@Consumes(javax.ws.rs.core.MediaType.APPLICATION_JSON)
@Produces(javax.ws.rs.core.MediaType.APPLICATION_JSON)
public class Soat_REST {
	SoatImpl repo = new SoatImpl();
	
	@GET
    @Path("/consulta/{placa}")
    public Response consultarPorPlaca(@PathParam("placa") String placa) {
        Soat soat = repo.consultarPorPlaca(placa);
        if (soat != null) {
            return Response.ok(soat).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                    .entity("{\"error\":\"SOAT no encontrado\"}")
                    .build();
        }
    }
	
	@POST
    @Path("/cotizar")
    public Response cotizar(Soat datos) {
        double precio = repo.cotizar(datos.getTipoSoat());
        return Response.ok("{\"precio\":" + precio + "}").build();
    }
	
	@POST
    @Path("/emitir")
    public Response emitir(Soat soat) {
        soat.setFechaEmision(LocalDate.now());
        soat.setFechaVencimiento(LocalDate.now().plusYears(1));
        soat.setEstado("VIGENTE");
        soat.setPrecio(repo.cotizar(soat.getTipoSoat()));

        repo.emitir(soat);
        return Response.status(Response.Status.CREATED)
                .entity("{\"mensaje\":\"SOAT emitido correctamente\"}")
                .build();
    }
	
	
	@GET
    @Path("/poliza/{id}")
    public Response descargar(@PathParam("id") int id) {
        Soat soat = repo.obtenerPorId(id);
        if (soat == null) {
            return Response.status(Response.Status.NOT_FOUND).build();
        }

        return Response.ok(soat).build();
    }
	
	@GET
    public Response listar() {
        List<Soat> lista = repo.listar();
        return Response.ok(lista).build();
    }
}
