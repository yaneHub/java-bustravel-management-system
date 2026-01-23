package repository.impl;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.Mantenimiento;
import repository.IMantenimiento;

public class MantenimientoImpl implements IMantenimiento{

	@Override
	public void registrarMantenimiento(Mantenimiento m) {
		String sql = "INSERT INTO Mantenimiento (IdVehiculo, Fecha, Tipo, Descripcion, Costo, Estado) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, m.getIdVehiculo());
            ps.setDate(2, java.sql.Date.valueOf(m.getFecha()));
            ps.setString(3, m.getTipo());
            ps.setString(4, m.getDescripcion());
            ps.setDouble(5, m.getCosto());
            ps.setString(6, m.getEstado());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
	}

	@Override
	public List<Mantenimiento> listarMantenimientos() {
		List<Mantenimiento> lista = new ArrayList<>();
        String sql = "SELECT * FROM Mantenimiento";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Mantenimiento m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("IdMantenimiento"));
                m.setIdVehiculo(rs.getInt("IdVehiculo"));
                m.setFecha(rs.getDate("Fecha").toLocalDate());
                m.setTipo(rs.getString("Tipo"));
                m.setDescripcion(rs.getString("Descripcion"));
                m.setCosto(rs.getDouble("Costo"));
                m.setEstado(rs.getString("Estado"));
                lista.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
	}

	@Override
	public Mantenimiento buscarMantenimiento(String tipo) {
		Mantenimiento m = null;
        String sql = "SELECT * FROM Mantenimiento WHERE Tipo = ?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setString(1, tipo);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("IdMantenimiento"));
                m.setIdVehiculo(rs.getInt("IdVehiculo"));
                m.setFecha(rs.getDate("Fecha").toLocalDate());
                m.setTipo(rs.getString("Tipo"));
                m.setDescripcion(rs.getString("Descripcion"));
                m.setCosto(rs.getDouble("Costo"));
                m.setEstado(rs.getString("Estado"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return m;
	}

	@Override
	public void actualizarMantenimiento(Mantenimiento m) {
		String sql = "UPDATE Mantenimiento SET IdVehiculo=?, Fecha=?, Tipo=?, Descripcion=?, Costo=?, Estado=? WHERE IdMantenimiento=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, m.getIdVehiculo());
            ps.setDate(2, java.sql.Date.valueOf(m.getFecha()));
            ps.setString(3, m.getTipo());
            ps.setString(4, m.getDescripcion());
            ps.setDouble(5, m.getCosto());
            ps.setString(6, m.getEstado());
            ps.setInt(7, m.getIdMantenimiento());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public void eliminarMantenimiento(int id) {
		String sql = "DELETE FROM Mantenimiento WHERE IdMantenimiento=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }	
	}

	@Override
	public Mantenimiento buscarId(int id) {
		Mantenimiento m = null;
        String sql = "SELECT * FROM Mantenimiento WHERE IdMantenimiento = ?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                m = new Mantenimiento();
                m.setIdMantenimiento(rs.getInt("IdMantenimiento"));
                m.setIdVehiculo(rs.getInt("IdVehiculo"));
                m.setFecha(rs.getDate("Fecha").toLocalDate());
                m.setTipo(rs.getString("Tipo"));
                m.setDescripcion(rs.getString("Descripcion"));
                m.setCosto(rs.getDouble("Costo"));
                m.setEstado(rs.getString("Estado"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return m;
	}
}
