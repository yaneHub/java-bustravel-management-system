package util;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import model.Usuario;
import repository.impl.UsuarioImpl;

public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    UsuarioImpl dao = new UsuarioImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        Usuario usu = dao.login(correo, clave);

        if (usu != null) {
            HttpSession sesion = request.getSession();
            sesion.setAttribute("correo", usu.getCorreo()); 
            sesion.setAttribute("rol", usu.getRol());
            sesion.setAttribute("idUsuario", usu.getIdUsuario());

            
            if ("Conductor".equalsIgnoreCase(usu.getRol())) {
                sesion.setAttribute("idConductor", usu.getIdUsuario());
            }

            response.sendRedirect("index.jsp");

        } else {
            request.setAttribute("error", "Correo o contraseña incorrectos.");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}
