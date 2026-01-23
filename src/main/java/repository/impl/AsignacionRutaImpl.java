package repository.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.AsignacionRuta;
import repository.IAsignacionRuta;

public class AsignacionRutaImpl implements IAsignacionRuta {

    @Override
    public void registrarAsignacion(AsignacionRuta a) {
        String sql = "INSERT INTO AsignacionRuta VALUES (NULL, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, a.getIdVehiculo());
            ps.setInt(2, a.getIdConductor());
            ps.setInt(3, a.getIdRuta());
            ps.setString(4, a.getFecha());
            ps.setString(5, a.getTurno());
            ps.setString(6, a.getEstado());
            ps.executeUpdate();
            System.out.println("Asignación registrada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void actualizarAsignacion(AsignacionRuta a) {
        String sql = "UPDATE AsignacionRuta SET IdVehiculo=?, IdConductor=?, IdRuta=?, Fecha=?, Turno=?, Estado=? WHERE IdAsignacion=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, a.getIdVehiculo());
            ps.setInt(2, a.getIdConductor());
            ps.setInt(3, a.getIdRuta());
            ps.setString(4, a.getFecha());
            ps.setString(5, a.getTurno());
            ps.setString(6, a.getEstado());
            ps.setInt(7, a.getIdAsignacion());
            ps.executeUpdate();
            System.out.println("Asignación actualizada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void eliminarAsignacion(int idAsignacion) {
        String sql = "DELETE FROM AsignacionRuta WHERE IdAsignacion=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idAsignacion);
            ps.executeUpdate();
            System.out.println("Asignación eliminada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<AsignacionRuta> listarAsignaciones() {
        List<AsignacionRuta> lista = new ArrayList<>();
        String sql = "SELECT * FROM AsignacionRuta";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                AsignacionRuta a = new AsignacionRuta();
                a.setIdAsignacion(rs.getInt("IdAsignacion"));
                a.setIdVehiculo(rs.getInt("IdVehiculo"));
                a.setIdConductor(rs.getInt("IdConductor"));
                a.setIdRuta(rs.getInt("IdRuta"));
                a.setFecha(rs.getString("Fecha"));
                a.setTurno(rs.getString("Turno"));
                a.setEstado(rs.getString("Estado"));
                lista.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public AsignacionRuta buscarAsignacion(int idAsignacion) {
        AsignacionRuta a = null;
        String sql = "SELECT * FROM AsignacionRuta WHERE IdAsignacion=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idAsignacion);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                a = new AsignacionRuta();
                a.setIdAsignacion(rs.getInt("IdAsignacion"));
                a.setIdVehiculo(rs.getInt("IdVehiculo"));
                a.setIdConductor(rs.getInt("IdConductor"));
                a.setIdRuta(rs.getInt("IdRuta"));
                a.setFecha(rs.getString("Fecha"));
                a.setTurno(rs.getString("Turno"));
                a.setEstado(rs.getString("Estado"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }
}
