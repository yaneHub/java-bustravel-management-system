package repository;

import java.util.List;

import model.Mantenimiento;

public interface IMantenimiento {
	void registrarMantenimiento(Mantenimiento m);
    List<Mantenimiento> listarMantenimientos();
    Mantenimiento buscarMantenimiento(String tipo);
    void actualizarMantenimiento(Mantenimiento m);
    void eliminarMantenimiento(int id);
    Mantenimiento buscarId(int id);
}
