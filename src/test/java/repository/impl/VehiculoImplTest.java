package repository.impl;

import static org.junit.jupiter.api.Assertions.*;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.List;

import org.junit.jupiter.api.Test;

import model.Vehiculo;

public class VehiculoImplTest {
	
	   VehiculoImpl vehiculoImpl = new VehiculoImpl();

	    @Test
	    void testRegistrarVehiculo() {
	        Vehiculo v = new Vehiculo();
	        v.setPlaca("TEST-999");
	        v.setMarca("Toyota");
	        v.setModelo("Yaris");
	        v.setAnio(2024);
	        v.setEstado("Activo");

	        vehiculoImpl.registrarVehiculo(v);

	        Vehiculo encontrado = vehiculoImpl.buscarVehiculo("TEST-999");
	        assertNotNull(encontrado);
	        assertEquals("Toyota", encontrado.getMarca());
	    }

	    @Test
	    void testActualizarVehiculo() {
	        Vehiculo v = vehiculoImpl.buscarVehiculo("TEST-999");

	        // VALIDAR que realmente exista en BD
	        assertNotEquals(0, v.getIdVehiculo(), "El vehículo no existe en la BD");

	        v.setModelo("Corolla");
	        vehiculoImpl.actualizarVehiculo(v);

	        Vehiculo actualizado = vehiculoImpl.buscarVehiculo("TEST-999");

	        assertEquals("Corolla", actualizado.getModelo());
	    }
	    @Test
	    void testListarVehiculos() {
	        List<Vehiculo> lista = vehiculoImpl.listaVehiculos();
	        assertNotNull(lista);
	        assertTrue(lista.size() > 0);
	    }

	    @Test
	    void testBuscarPorId() {
	        Vehiculo v = vehiculoImpl.buscarVehiculo("TEST-999");
	        Vehiculo encontrado = vehiculoImpl.buscarId(v.getIdVehiculo());

	        assertNotNull(encontrado);
	        assertEquals(v.getPlaca(), encontrado.getPlaca());
	    }

	    @Test
	    void testEliminarVehiculo() {
	        Vehiculo v = vehiculoImpl.buscarVehiculo("TEST-999");
	        vehiculoImpl.eliminarVehiculo(v.getIdVehiculo());

	        Vehiculo eliminado = vehiculoImpl.buscarVehiculo("TEST-999");
	        assertNull(eliminado.getPlaca());
	    }

}
