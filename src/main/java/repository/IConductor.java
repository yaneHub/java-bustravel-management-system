package repository;

import java.util.List;

import model.TblConductor;


public interface IConductor {
    // Registrar nuevo conductor
    void registrarConductor(TblConductor conductor);
    // Actualizar
    void actualizarConductor(TblConductor conductor);
    // Eliminarr
    void eliminarConductor(TblConductor conductor);
    // Listar
    List<TblConductor> listarConductores();
    // Buscarxid
    TblConductor buscarConductor(TblConductor conductor);
    
} 