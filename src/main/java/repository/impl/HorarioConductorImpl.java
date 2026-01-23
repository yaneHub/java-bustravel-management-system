package repository.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.HorarioConductor;
import repository.IHorarioConductor;

public class HorarioConductorImpl implements IHorarioConductor {

    @Override
    public void registrarHorario(HorarioConductor h) {
        String sql = "INSERT INTO HorarioConductor VALUES (NULL, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, h.getIdConductor());
            ps.setString(2, h.getFecha());
            ps.setString(3, h.getHoraEntrada());
            ps.setString(4, h.getHoraSalida());
            ps.setString(5, h.getTurno());
            ps.executeUpdate();
            System.out.println("Horario registrado correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void actualizarHorario(HorarioConductor h) {
        String sql = "UPDATE HorarioConductor SET IdConductor=?, Fecha=?, HoraEntrada=?, HoraSalida=?, Turno=? WHERE IdHorario=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, h.getIdConductor());
            ps.setString(2, h.getFecha());
            ps.setString(3, h.getHoraEntrada());
            ps.setString(4, h.getHoraSalida());
            ps.setString(5, h.getTurno());
            ps.setInt(6, h.getIdHorario());
            ps.executeUpdate();
            System.out.println("Horario actualizado correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void eliminarHorario(int idHorario) {
        String sql = "DELETE FROM HorarioConductor WHERE IdHorario=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idHorario);
            ps.executeUpdate();
            System.out.println("Horario eliminado correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<HorarioConductor> listarHorarios() {
        List<HorarioConductor> lista = new ArrayList<>();
        String sql = "SELECT * FROM HorarioConductor";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                HorarioConductor h = new HorarioConductor();
                h.setIdHorario(rs.getInt("IdHorario"));
                h.setIdConductor(rs.getInt("IdConductor"));
                h.setFecha(rs.getString("Fecha"));
                h.setHoraEntrada(rs.getString("HoraEntrada"));
                h.setHoraSalida(rs.getString("HoraSalida"));
                h.setTurno(rs.getString("Turno"));
                lista.add(h);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public HorarioConductor buscarHorario(int idHorario) {
        HorarioConductor h = null;
        String sql = "SELECT * FROM HorarioConductor WHERE IdHorario=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idHorario);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                h = new HorarioConductor();
                h.setIdHorario(rs.getInt("IdHorario"));
                h.setIdConductor(rs.getInt("IdConductor"));
                h.setFecha(rs.getString("Fecha"));
                h.setHoraEntrada(rs.getString("HoraEntrada"));
                h.setHoraSalida(rs.getString("HoraSalida"));
                h.setTurno(rs.getString("Turno"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return h;
    }

    @Override
    public List<HorarioConductor> listarPorConductor(int idConductor) {
        List<HorarioConductor> lista = new ArrayList<>();
        String sql = "SELECT * FROM HorarioConductor WHERE IdConductor = ?";

        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idConductor);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                HorarioConductor h = new HorarioConductor();
                h.setIdHorario(rs.getInt("IdHorario"));
                h.setIdConductor(rs.getInt("IdConductor"));
                h.setFecha(rs.getString("Fecha"));
                h.setHoraEntrada(rs.getString("HoraEntrada"));
                h.setHoraSalida(rs.getString("HoraSalida"));
                h.setTurno(rs.getString("Turno"));
                lista.add(h);
            }

            System.out.println("Horarios listados correctamente para el conductor con ID: " + idConductor);

        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Error al listar horarios por conductor: " + e.getMessage());
        }

        return lista;
    }

}
