package repository;

import java.util.List;
import model.HorarioConductor;

public interface IHorarioConductor {
    void registrarHorario(HorarioConductor h);
    void actualizarHorario(HorarioConductor h);
    void eliminarHorario(int idHorario);
    List<HorarioConductor> listarHorarios();
    HorarioConductor buscarHorario(int idHorario);
    List<HorarioConductor> listarPorConductor(int idConductor);

}
