package repository;

import java.util.List;
import model.AsignacionRuta;

public interface IAsignacionRuta {
    void registrarAsignacion(AsignacionRuta a);
    void actualizarAsignacion(AsignacionRuta a);
    void eliminarAsignacion(int idAsignacion);
    List<AsignacionRuta> listarAsignaciones();
    AsignacionRuta buscarAsignacion(int idAsignacion);
}
