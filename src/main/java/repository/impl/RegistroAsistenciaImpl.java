package repository.impl;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

import conexionBD.ConectarBD;
import model.RegistroAsistencia;
import repository.IRegistroAsistencia;

public class RegistroAsistenciaImpl implements IRegistroAsistencia {

	@Override
	public void registrarAsistencia(RegistroAsistencia asistencia) {
	    Runnable tarea = () -> {
	        String sqlInsert = "INSERT INTO registroasistencia (IdConductor, Fecha, HoraEntrada, HoraSalida, EstadoAsistencia, Observacion) VALUES (?, ?, ?, ?, ?, ?)";

	        try (Connection con = ConectarBD.getConexion();
	             PreparedStatement psInsert = con.prepareStatement(sqlInsert)) {

	            // --- Fecha y horas ---
	            LocalDate fechaRegistro = asistencia.getFecha().toLocalDate(); // java.sql.Date
	            LocalTime horaEntrada = asistencia.getHoraEntrada().toLocalTime();
	            LocalTime horaSalida  = asistencia.getHoraSalida().toLocalTime();

	            // --- Definir turnos ---
	            LocalTime MANANA_INI = LocalTime.of(5, 30);
	            LocalTime MANANA_FIN = LocalTime.of(13, 30);
	            LocalTime TARDE_INI  = LocalTime.of(13, 30);
	            LocalTime TARDE_FIN  = LocalTime.of(21, 30);
	            LocalTime NOCHE_INI  = LocalTime.of(21, 30);
	            LocalTime NOCHE_FIN  = LocalTime.of(5, 30); // siguiente día

	            String turno;
	            if (!horaEntrada.isBefore(MANANA_INI) && horaEntrada.isBefore(MANANA_FIN)) {
	                turno = "Mañana";
	            } else if (!horaEntrada.isBefore(TARDE_INI) && horaEntrada.isBefore(TARDE_FIN)) {
	                turno = "Tarde";
	            } else {
	                turno = "Noche";
	            }

	            // --- Calcular inicio y fin de turno ---
	            LocalDateTime inicioTurno;
	            LocalDateTime finTurno;

	            if (turno.equals("Noche")) {
	                inicioTurno = LocalDateTime.of(fechaRegistro, NOCHE_INI);
	                finTurno    = LocalDateTime.of(fechaRegistro.plusDays(1), NOCHE_FIN);
	            } else if (turno.equals("Mañana")) {
	                inicioTurno = LocalDateTime.of(fechaRegistro, MANANA_INI);
	                finTurno    = LocalDateTime.of(fechaRegistro, MANANA_FIN);
	            } else {
	                inicioTurno = LocalDateTime.of(fechaRegistro, TARDE_INI);
	                finTurno    = LocalDateTime.of(fechaRegistro, TARDE_FIN);
	            }

	            // --- LocalDateTime de registro ---
	            LocalDateTime entradaRegistro = LocalDateTime.of(fechaRegistro, horaEntrada);
	            LocalDateTime salidaRegistro  = (turno.equals("Noche"))
	                    ? LocalDateTime.of(fechaRegistro.plusDays(1), horaSalida)
	                    : LocalDateTime.of(fechaRegistro, horaSalida);

	            // --- Consideración de 10 minutos ---
	            LocalDateTime inicioTurnoConMargen = inicioTurno.plusMinutes(10); // entrada tolerada
	            LocalDateTime finTurnoConMargen    = finTurno.minusMinutes(10);   // salida anticipada tolerada

	            // --- Determinar estado ---
	            String estadoFinal;
	            if (!entradaRegistro.isAfter(inicioTurnoConMargen) && !salidaRegistro.isBefore(finTurnoConMargen)) {
	                estadoFinal = "Presente";
	            } else if (entradaRegistro.isAfter(inicioTurnoConMargen) && !salidaRegistro.isBefore(finTurnoConMargen)) {
	                estadoFinal = "Tarde";
	            } else {
	                estadoFinal = "Falta";
	            }

	            // --- Insertar en BD ---
	            psInsert.setInt(1, asistencia.getIdConductor());
	            psInsert.setDate(2, asistencia.getFecha());
	            psInsert.setTime(3, asistencia.getHoraEntrada());
	            psInsert.setTime(4, asistencia.getHoraSalida());
	            psInsert.setString(5, estadoFinal);
	            psInsert.setString(6, asistencia.getObservacion());

	            psInsert.executeUpdate();

	            System.out.println("Turno: " + turno + " -> Estado: " + estadoFinal + " -> Observación: " + asistencia.getObservacion());

	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    };
	    new Thread(tarea).start();
	}

	@Override
	public void actualizarAsistencia(RegistroAsistencia asistencia) {
	    try {
	        // --- Primero obtenemos la hora de inicio y fin del turno según el turno ---
	        LocalTime MANANA_INI = LocalTime.of(5, 30);
	        LocalTime MANANA_FIN = LocalTime.of(13, 30);
	        LocalTime TARDE_INI  = LocalTime.of(13, 30);
	        LocalTime TARDE_FIN  = LocalTime.of(21, 30);
	        LocalTime NOCHE_INI  = LocalTime.of(21, 30);
	        LocalTime NOCHE_FIN  = LocalTime.of(5, 30);

	        LocalDate fechaRegistro = asistencia.getFecha().toLocalDate();
	        LocalTime horaEntrada = asistencia.getHoraEntrada().toLocalTime();
	        LocalTime horaSalida  = asistencia.getHoraSalida().toLocalTime();

	        String turno;
	        if (!horaEntrada.isBefore(MANANA_INI) && horaEntrada.isBefore(MANANA_FIN)) {
	            turno = "Mañana";
	        } else if (!horaEntrada.isBefore(TARDE_INI) && horaEntrada.isBefore(TARDE_FIN)) {
	            turno = "Tarde";
	        } else {
	            turno = "Noche";
	        }

	        LocalDateTime inicioTurno;
	        LocalDateTime finTurno;

	        if (turno.equals("Noche")) {
	            inicioTurno = LocalDateTime.of(fechaRegistro, NOCHE_INI);
	            finTurno    = LocalDateTime.of(fechaRegistro.plusDays(1), NOCHE_FIN);
	        } else if (turno.equals("Mañana")) {
	            inicioTurno = LocalDateTime.of(fechaRegistro, MANANA_INI);
	            finTurno    = LocalDateTime.of(fechaRegistro, MANANA_FIN);
	        } else {
	            inicioTurno = LocalDateTime.of(fechaRegistro, TARDE_INI);
	            finTurno    = LocalDateTime.of(fechaRegistro, TARDE_FIN);
	        }

	        // --- LocalDateTime de entrada y salida ---
	        LocalDateTime entradaRegistro = LocalDateTime.of(fechaRegistro, horaEntrada);
	        LocalDateTime salidaRegistro  = (turno.equals("Noche"))
	                ? LocalDateTime.of(fechaRegistro.plusDays(1), horaSalida)
	                : LocalDateTime.of(fechaRegistro, horaSalida);

	        // --- Consideración de 10 minutos ---
	        LocalDateTime inicioTurnoConMargen = inicioTurno.plusMinutes(10); // entrada tolerada
	        LocalDateTime finTurnoConMargen    = finTurno.minusMinutes(10);   // salida anticipada tolerada

	        // --- Determinar estado ---
	        String estadoFinal;
	        if (!entradaRegistro.isAfter(inicioTurnoConMargen) && !salidaRegistro.isBefore(finTurnoConMargen)) {
	            estadoFinal = "Presente";
	        } else if (entradaRegistro.isAfter(inicioTurnoConMargen) && !salidaRegistro.isBefore(finTurnoConMargen)) {
	            estadoFinal = "Tarde";
	        } else {
	            estadoFinal = "Falta";
	        }

	        // --- Actualizar en BD ---
	        String sql = "UPDATE RegistroAsistencia SET HoraSalida=?, EstadoAsistencia=?, Observacion=? WHERE IdAsistencia=?";
	        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
	            ps.setTime(1, asistencia.getHoraSalida());
	            ps.setString(2, estadoFinal);
	            ps.setString(3, asistencia.getObservacion());
	            ps.setInt(4, asistencia.getIdAsistencia());
	            ps.executeUpdate();
	            System.out.println("🟡 Asistencia actualizada correctamente -> Estado: " + estadoFinal);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

    @Override
    public void eliminarAsistencia(int idAsistencia) {
        String sql = "DELETE FROM RegistroAsistencia WHERE IdAsistencia=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idAsistencia);
            ps.executeUpdate();
            System.out.println("🔴 Asistencia eliminada correctamente");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<RegistroAsistencia> listarAsistencias() {
        List<RegistroAsistencia> lista = new ArrayList<>();
        String sql = "SELECT * FROM RegistroAsistencia";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                RegistroAsistencia a = new RegistroAsistencia();
                a.setIdAsistencia(rs.getInt("IdAsistencia"));
                a.setIdConductor(rs.getInt("IdConductor"));
                a.setFecha(rs.getDate("Fecha"));
                a.setHoraEntrada(rs.getTime("HoraEntrada"));
                a.setHoraSalida(rs.getTime("HoraSalida"));
                a.setEstadoAsistencia(rs.getString("EstadoAsistencia"));
                a.setObservacion(rs.getString("Observacion"));
                lista.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public RegistroAsistencia buscarPorId(int id) {
        RegistroAsistencia a = null;
        String sql = "SELECT * FROM RegistroAsistencia WHERE IdAsistencia=?";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                a = new RegistroAsistencia();
                a.setIdAsistencia(rs.getInt("IdAsistencia"));
                a.setIdConductor(rs.getInt("IdConductor"));
                a.setFecha(rs.getDate("Fecha"));
                a.setHoraEntrada(rs.getTime("HoraEntrada"));
                a.setHoraSalida(rs.getTime("HoraSalida"));
                a.setEstadoAsistencia(rs.getString("EstadoAsistencia"));
                a.setObservacion(rs.getString("Observacion"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return a;
    }
    @Override
    public List<RegistroAsistencia> listarPorConductor(int idConductor) {
        List<RegistroAsistencia> lista = new ArrayList<>();
        String sql = "SELECT * FROM RegistroAsistencia WHERE IdConductor=? ORDER BY IdAsistencia ASC"; // ASC para ascendente
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, idConductor);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                RegistroAsistencia a = new RegistroAsistencia();
                a.setIdAsistencia(rs.getInt("IdAsistencia"));
                a.setIdConductor(rs.getInt("IdConductor"));
                a.setFecha(rs.getDate("Fecha"));
                a.setHoraEntrada(rs.getTime("HoraEntrada"));
                a.setHoraSalida(rs.getTime("HoraSalida"));
                a.setEstadoAsistencia(rs.getString("EstadoAsistencia"));
                a.setObservacion(rs.getString("Observacion"));
                lista.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
    
    
    
    
}