package repository.impl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.Ruta;
import repository.IRuta;

public class RutaImpl implements IRuta {

    @Override
    public void registrarRuta(Ruta ruta) {
        String sql = "INSERT INTO Ruta VALUES (NULL, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setString(1, ruta.getNombreRuta());
            ps.setString(2, ruta.getOrigen());
            ps.setString(3, ruta.getDestino());
            ps.setString(4, ruta.getParaderos());
            ps.setDouble(5, ruta.getDistancia());
            ps.setString(6, ruta.getDuracionEstimada());
            ps.executeUpdate();
            System.out.println("Ruta registrada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void actualizarRuta(Ruta ruta) {
        String sql = "UPDATE Ruta SET NombreRuta=?, Origen=?, Destino=?, Paraderos=?, Distancia=?, DuracionEstimada=? WHERE IdRuta=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setString(1, ruta.getNombreRuta());
            ps.setString(2, ruta.getOrigen());
            ps.setString(3, ruta.getDestino());
            ps.setString(4, ruta.getParaderos());
            ps.setDouble(5, ruta.getDistancia());
            ps.setString(6, ruta.getDuracionEstimada());
            ps.setInt(7, ruta.getIdRuta());
            ps.executeUpdate();
            System.out.println("Ruta actualizada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void eliminarRuta(int idRuta) {
        String sql = "DELETE FROM Ruta WHERE IdRuta=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idRuta);
            ps.executeUpdate();
            System.out.println("Ruta eliminada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Ruta> listarRutas() {
        List<Ruta> lista = new ArrayList<>();
        String sql = "SELECT * FROM Ruta";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Ruta r = new Ruta();
                r.setIdRuta(rs.getInt("IdRuta"));
                r.setNombreRuta(rs.getString("NombreRuta"));
                r.setOrigen(rs.getString("Origen"));
                r.setDestino(rs.getString("Destino"));
                r.setParaderos(rs.getString("Paraderos"));
                r.setDistancia(rs.getDouble("Distancia"));
                r.setDuracionEstimada(rs.getString("DuracionEstimada"));
                lista.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public Ruta buscarRuta(int idRuta) {
        Ruta r = null;
        String sql = "SELECT * FROM Ruta WHERE IdRuta=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idRuta);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                r = new Ruta();
                r.setIdRuta(rs.getInt("IdRuta"));
                r.setNombreRuta(rs.getString("NombreRuta"));
                r.setOrigen(rs.getString("Origen"));
                r.setDestino(rs.getString("Destino"));
                r.setParaderos(rs.getString("Paraderos"));
                r.setDistancia(rs.getDouble("Distancia"));
                r.setDuracionEstimada(rs.getString("DuracionEstimada"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return r;
    }

    @Override
    public List<Ruta> listarPorConductor(int idConductor) {
        List<Ruta> lista = new ArrayList<>();
        String sql = "SELECT r.* FROM Ruta r INNER JOIN AsignacionRuta a ON r.IdRuta = a.IdRuta WHERE a.IdConductor = ?";

        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idConductor);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Ruta r = new Ruta();
                r.setIdRuta(rs.getInt("IdRuta"));
                r.setNombreRuta(rs.getString("NombreRuta"));
                r.setOrigen(rs.getString("Origen"));
                r.setDestino(rs.getString("Destino"));
                r.setParaderos(rs.getString("Paraderos"));
                r.setDistancia(rs.getDouble("Distancia"));
                r.setDuracionEstimada(rs.getString("DuracionEstimada"));
                lista.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }




}
