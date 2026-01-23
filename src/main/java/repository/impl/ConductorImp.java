package repository.impl;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.TblConductor;
import repository.IConductor;

public class ConductorImp implements IConductor{

	@Override
	public void registrarConductor(TblConductor conductor) {
		String sqlInsert = "INSERT INTO conductor (idUsuario,nombre,dni,licencia,telefono,estado) VALUES (?, ?, ?, ?, ?, ?)";
	    PreparedStatement ps = null;

	    try {
	        ps = ConectarBD.getConexion().prepareStatement(sqlInsert);
	        ps.setInt(1, conductor.getIdUsuario());
	        ps.setString(2, conductor.getNombre());
	        ps.setString(3, conductor.getDni());
	        ps.setString(4, conductor.getLicencia());
	        ps.setString(5, conductor.getTelefono());
	     // Si no se asign� estado, usar "Activo" por defecto
	        ps.setString(6, (conductor.getEstado() == null || conductor.getEstado().isEmpty()) ? "Activo" : conductor.getEstado());

	        int filas = ps.executeUpdate();

	        if (filas > 0) {
	            System.out.println(" Conductor registrado correctamente en la BD-Revisa O-O");
	        } else {
	            System.out.println("No se registr� ning�n conductor.");
	        }

	    } catch (SQLException e) {
	        System.err.println("Error al registrar conductor: " + e.getMessage());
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
	public void actualizarConductor(TblConductor conductor) {
		 String sqlUpdate = "UPDATE Conductor SET idUsuario = ?, nombre = ?, dni = ?, licencia = ?, telefono = ?, estado = ? WHERE idConductor = ?";
		    PreparedStatement ps = null;

		    try {
		        ps = ConectarBD.getConexion().prepareStatement(sqlUpdate);

		        ps.setInt(1, conductor.getIdUsuario());
		        ps.setString(2, conductor.getNombre());
		        ps.setString(3, conductor.getDni());
		        ps.setString(4, conductor.getLicencia());
		        ps.setString(5, conductor.getTelefono());
		        ps.setString(6, conductor.getEstado());
		        ps.setInt(7, conductor.getIdConductor());

		        int filas = ps.executeUpdate();

		        if (filas > 0) {
		            System.out.println("Conductor actualizado correctamente en la BD-Revisa Unu.");
		        } else {
		            System.out.println("No se encontr� el conductor con el ID especificado.");
		        }

		    } catch (SQLException e) {
		        System.err.println("Error al actualizar: " + e.getMessage());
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
	public void eliminarConductor(TblConductor conductor) {
		String sqleliminar="delete from conductor where idConductor=?";
		PreparedStatement ps=null;	
		try {
			ps=ConectarBD.getConexion().prepareStatement(sqleliminar);
			ps.setInt(1,conductor.getIdConductor());
		int z=ps.executeUpdate();
		if(z>0){
			System.out.println("Dato eliminado correctamente");
		}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		
	}

	@Override
	public List<TblConductor> listarConductores() {
		String sqllistado="select * from conductor";
		PreparedStatement ps=null;
		ResultSet rs=null;
		List<TblConductor> listado=new ArrayList<TblConductor>();
		
		 try {
			ps=ConectarBD.getConexion().prepareStatement(sqllistado);
			rs=ps.executeQuery();
			while(rs.next()){
				TblConductor co=new TblConductor();

				co.setIdConductor(rs.getInt("idConductor"));
				co.setIdUsuario(rs.getInt("idUsuario"));
				co.setNombre(rs.getString("nombre"));
				co.setDni(rs.getString("dni"));
				co.setLicencia(rs.getString("licencia"));
				co.setTelefono(rs.getString("telefono"));
				co.setEstado(rs.getString("estado"));
				
				listado.add(co);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 
		return listado;
	}

	@Override
	public TblConductor buscarConductor(TblConductor conductor) {
		String sqlbuscar="select * from conductor where idConductor=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		TblConductor co=new TblConductor();
		
		try {
			ps=ConectarBD.getConexion().prepareStatement(sqlbuscar);
			ps.setInt(1,conductor.getIdConductor());
			rs=ps.executeQuery();
			if(rs.next()){
				co.setIdConductor(rs.getInt("idConductor"));
				co.setIdUsuario(rs.getInt("idUsuario"));
				co.setNombre(rs.getString("nombre"));
				co.setDni(rs.getString("dni"));
				co.setLicencia(rs.getString("licencia"));
				co.setTelefono(rs.getString("telefono"));
				co.setEstado(rs.getString("estado"));			
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		return co;
}

}
