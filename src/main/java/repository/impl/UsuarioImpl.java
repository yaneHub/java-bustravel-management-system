package repository.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.Usuario;
import repository.IUsuario;

public class UsuarioImpl implements IUsuario {

	@Override
	public void registrarUsuario(Usuario usu) {
	    String sql = "INSERT INTO Usuario (Correo, Clave, Rol, Estado) VALUES (?, ?, ?, ?)";
	    PreparedStatement ps = null;

	    try {
	        ps = ConectarBD.getConexion().prepareStatement(sql);
	        ps.setString(1, usu.getCorreo());
	        ps.setString(2, util.Hash.sha256(usu.getClave()));  
	        ps.setString(3, usu.getRol());
	        ps.setString(4, usu.getEstado());

	        int filas = ps.executeUpdate();
	        if (filas > 0) {
	            System.out.println("Usuario registrado correctamente ");
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (ps != null) ps.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }
	}


    @Override
    public void actualizarUsuario(Usuario usu) {
        String sql = "UPDATE Usuario SET Correo=?, Clave=?, Rol=?, Estado=? WHERE IdUsuario=?";
        PreparedStatement ps = null;

        try {
            ps = ConectarBD.getConexion().prepareStatement(sql);
            ps.setString(1, usu.getCorreo());
            ps.setString(2, util.Hash.sha256(usu.getClave()));  
            ps.setString(3, usu.getRol());
            ps.setString(4, usu.getEstado());
            ps.setInt(5, usu.getIdUsuario());

            int filas = ps.executeUpdate();
            if (filas > 0) {
                System.out.println("Usuario actualizado correctamente");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }


    @Override
    public void eliminarUsuario(int idUsuario) {
        String sql = "DELETE FROM Usuario WHERE IdUsuario=?";
        PreparedStatement ps = null;

        try {
            ps = ConectarBD.getConexion().prepareStatement(sql);
            ps.setInt(1, idUsuario);

            int filas = ps.executeUpdate();
            if (filas > 0) {
                System.out.println("Usuario eliminado correctamente");
            } else {
                System.out.println("No se encontró usuario con ese ID");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    public List<Usuario> ListarUsuario() {
        String sql = "SELECT * FROM Usuario";
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Usuario> lista = new ArrayList<>();

        try {
            ps = ConectarBD.getConexion().prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Usuario u = new Usuario();
                u.setIdUsuario(rs.getInt("IdUsuario"));
                u.setCorreo(rs.getString("Correo"));
                u.setRol(rs.getString("Rol"));
                u.setEstado(rs.getString("Estado"));
                lista.add(u);
            }

            System.out.println("Usuarios listados correctamente (" + lista.size() + " registros).");
            
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return lista;
    }

    @Override
    public Usuario buscarUsuario(String correo) {
        String sql = "SELECT * FROM Usuario WHERE Correo=?";
        PreparedStatement ps = null;
        ResultSet rs = null;
        Usuario usu = null;

        try {
            ps = ConectarBD.getConexion().prepareStatement(sql);
            ps.setString(1, correo);
            rs = ps.executeQuery();

            if (rs.next()) {
                usu = new Usuario();
                usu.setIdUsuario(rs.getInt("IdUsuario"));
                usu.setCorreo(rs.getString("Correo"));
                usu.setClave(rs.getString("Clave"));
                usu.setRol(rs.getString("Rol"));
                usu.setEstado(rs.getString("Estado"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return usu;
    }

   
    public Usuario login(String correo, String clave) {
        String sql = "SELECT * FROM Usuario WHERE Correo=? AND Clave=? AND Estado='Activo'";
        PreparedStatement ps = null;
        ResultSet rs = null;
        Usuario usu = null;

        try {
            ps = ConectarBD.getConexion().prepareStatement(sql);
            ps.setString(1, correo);
            ps.setString(2, util.Hash.sha256(clave));
            rs = ps.executeQuery();

            if (rs.next()) {
                usu = new Usuario();
                usu.setIdUsuario(rs.getInt("IdUsuario"));
                usu.setCorreo(rs.getString("Correo"));
                usu.setRol(rs.getString("Rol"));
                usu.setEstado(rs.getString("Estado"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return usu;
    }
}
