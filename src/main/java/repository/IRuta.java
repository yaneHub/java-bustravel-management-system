package repository;

import java.util.List;
import model.Ruta;

public interface IRuta {
    void registrarRuta(Ruta ruta);
    void actualizarRuta(Ruta ruta);
    void eliminarRuta(int idRuta);
    List<Ruta> listarRutas();
    Ruta buscarRuta(int idRuta);
    List<Ruta> listarPorConductor(int idConductor);

}
