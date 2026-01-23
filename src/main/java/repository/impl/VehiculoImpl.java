package repository.impl;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.Vehiculo;
import repository.IVehiculo;

public class VehiculoImpl implements IVehiculo{

	@Override
	public void registrarVehiculo(Vehiculo vehiculo) {
		String sqlInsert = "insert into Vehiculo values(null,?,?,?,?,?)";
		PreparedStatement ps = null;
		
		try {
			ps = ConectarBD.getConexion().prepareStatement(sqlInsert);
			ps.setString(1, vehiculo.getPlaca());
			ps.setString(2, vehiculo.getMarca());
			ps.setString(3, vehiculo.getModelo());
			ps.setInt(4, vehiculo.getAnio());
			ps.setString(5, vehiculo.getEstado());
			
			int x = ps.executeUpdate();
			if(x>0) {
				System.out.println("Se registro el dato");
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void actualizarVehiculo(Vehiculo vehiculo) {
		String sqlUpdate = "update Vehiculo set Placa=?,Marca=?,Modelo=?,Año=?,Estado=? where IdVehiculo=?";
		PreparedStatement ps = null;
		
		try {
			ps = ConectarBD.getConexion().prepareStatement(sqlUpdate);
			ps.setString(1, vehiculo.getPlaca());
			ps.setString(2, vehiculo.getMarca());
			ps.setString(3, vehiculo.getModelo());
			ps.setInt(4, vehiculo.getAnio());
			ps.setString(5, vehiculo.getEstado());
			ps.setInt(6, vehiculo.getIdVehiculo());
			
			int x = ps.executeUpdate();
			if(x>0) {
				System.out.println("Se actualizo el dato");
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void eliminarVehiculo(int idVehiculo) {
	    String sqlDelete = "DELETE FROM Vehiculo WHERE idVehiculo = ?";
	    try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sqlDelete)) {
	        ps.setInt(1, idVehiculo);
	        int filas = ps.executeUpdate();
	        if (filas > 0) {
	            System.out.println("Vehículo eliminado correctamente");
	        } else {
	            System.out.println("No se encontró vehículo con ese ID");
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}



	@Override
	public List<Vehiculo> listaVehiculos() {
		String sqlList = "select * from Vehiculo";
		PreparedStatement ps = null;
		ResultSet rs = null;
		List<Vehiculo> listar = new ArrayList<Vehiculo>();
		
		try {
			ps = ConectarBD.getConexion().prepareStatement(sqlList);
			rs = ps.executeQuery();
			
			while(rs.next()) {
				Vehiculo vehiculo = new Vehiculo();
				vehiculo.setIdVehiculo(rs.getInt(1));
				vehiculo.setPlaca(rs.getString(2));
				vehiculo.setMarca(rs.getString(3));
				vehiculo.setModelo(rs.getString(4));
				vehiculo.setAnio(rs.getInt(5));
				vehiculo.setEstado(rs.getString(6));
				listar.add(vehiculo);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listar;
	}

	@Override
	public Vehiculo buscarVehiculo(String placa) {
		String sqlFindByPlaca = "select * from Vehiculo where Placa=?";
		PreparedStatement ps = null;
		ResultSet rs = null;
		Vehiculo v = new Vehiculo();
		
		try {
			ps = ConectarBD.getConexion().prepareStatement(sqlFindByPlaca);
			ps.setString(1, placa);
			rs = ps.executeQuery();
			
			if(rs.next()) {
				v = new Vehiculo();
				v.setIdVehiculo(rs.getInt("IdVehiculo"));
				v.setPlaca(rs.getString("Placa"));
				v.setMarca(rs.getString("Marca"));
				v.setModelo(rs.getString("Modelo"));
				v.setAnio(rs.getInt("Año"));
				v.setEstado(rs.getString("Estado"));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
	        try {
	            if (rs != null) rs.close();
	            if (ps != null) ps.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }
		return v;
	}

	@Override
	public Vehiculo buscarId(int id) {
		String sqlFindById = "select * from Vehiculo where IdVehiculo=?";
		PreparedStatement ps = null;
		ResultSet rs = null;
		Vehiculo v = new Vehiculo();
		
		try {
			ps = ConectarBD.getConexion().prepareStatement(sqlFindById);
			ps.setInt(1, id);
			rs = ps.executeQuery();
			
			if(rs.next()) {
				v = new Vehiculo();
				v.setIdVehiculo(rs.getInt("IdVehiculo"));
				v.setPlaca(rs.getString("Placa"));
				v.setMarca(rs.getString("Marca"));
				v.setModelo(rs.getString("Modelo"));
				v.setAnio(rs.getInt("Año"));
				v.setEstado(rs.getString("Estado"));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
	        try {
	            if (rs != null) rs.close();
	            if (ps != null) ps.close();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }
		return v;
	}

}
