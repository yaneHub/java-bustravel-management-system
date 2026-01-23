package Rest;

import java.util.List;

import javax.ws.rs.*;
import javax.ws.rs.core.*;

import model.Usuario;
import repository.impl.UsuarioImpl;

@Path("/Usuario")
public class UsuarioREST {

    UsuarioImpl dao = new UsuarioImpl();

    
    @GET
    @Path("/Listar")
    @Produces(MediaType.APPLICATION_JSON)
    public Response listarUsuarios() {
        List<Usuario> lista = dao.ListarUsuario();
        return Response.ok(lista).build();
    }

  
    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response registrarUsuario(Usuario usu) {
    	try {
        dao.registrarUsuario(usu);
        return Response.status(Response.Status.CREATED)
                       .entity("{\"mensaje\": \"Usuario registrado correctamente\"}")
                       .build();
    } catch (Exception e) {
        e.printStackTrace();
        return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                .entity("{\"error\": \"Error al registrar el usuario: " + e.getMessage() + "\"}")
                .build();
    }
}
    
    

    @PUT
    @Path("/{id}")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response actualizarUsuario(@PathParam("id") int id, Usuario usu) {
        usu.setIdUsuario(id);
        dao.actualizarUsuario(usu);
        return Response.ok("{\"mensaje\": \"Usuario actualizado correctamente\"}").build();
    }

    @DELETE
    @Path("/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminarUsuario(@PathParam("id") int id) {
        dao.eliminarUsuario(id);
        return Response.ok("{\"mensaje\": \"Usuario eliminado correctamente\"}").build();
    }

    @GET
    @Path("/buscar/{correo}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response buscarPorCorreo(@PathParam("correo") String correo) {
        Usuario encontrado = dao.buscarUsuario(correo);
        if (encontrado != null) {
            return Response.ok(encontrado).build();
        } else {
            return Response.status(Response.Status.NOT_FOUND)
                           .entity("{\"error\": \"Usuario no encontrado\"}")
                           .build();
        }
    }

    @POST
    @Path("/Login")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    public Response login(Usuario datos) {
        Usuario u = dao.login(datos.getCorreo(), datos.getClave());
        if (u != null) {
            return Response.ok(u).build(); 
        } else {
            return Response.status(Response.Status.UNAUTHORIZED)
                    .entity("{\"error\":\"Credenciales incorrectas o usuario inactivo\"}")
                    .build();
        }
    }
}