package repository;

import java.util.List;
import model.RegistroAsistencia;

public interface IRegistroAsistencia {
    void registrarAsistencia(RegistroAsistencia asistencia);
    void actualizarAsistencia(RegistroAsistencia asistencia);
    void eliminarAsistencia(int idAsistencia);
    List<RegistroAsistencia> listarAsistencias();
    RegistroAsistencia buscarPorId(int id);
    List<RegistroAsistencia> listarPorConductor(int idConductor);
}
