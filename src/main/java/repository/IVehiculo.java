package repository;

import java.util.List;

import model.Vehiculo;

public interface IVehiculo {
	void registrarVehiculo(Vehiculo vehiculo);
	void actualizarVehiculo(Vehiculo vehiculo);
	void eliminarVehiculo(int idVehiculo);
	List<Vehiculo> listaVehiculos();
	Vehiculo buscarVehiculo(String placa);
	Vehiculo buscarId(int id);
}
