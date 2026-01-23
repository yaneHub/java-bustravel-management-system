package repository.impl;
import static org.junit.jupiter.api.Assertions.*;

import java.time.LocalDate;
import java.util.List;

import org.junit.jupiter.api.Test;

import model.Mantenimiento;


class MantenimientoImplTest {

    MantenimientoImpl mantenimientoImpl = new MantenimientoImpl();

    // ✅ MÉTODO AUXILIAR PARA CREAR DATOS SIEMPRE NUEVOS
    private Mantenimiento crearMantenimientoTest() {
        Mantenimiento m = new Mantenimiento();
        m.setIdVehiculo(1); // ✅ existe
        m.setFecha(LocalDate.now());
        m.setTipo("TEST-" + System.nanoTime()); // ✅ ahora sí 100% único
        m.setDescripcion("Mantenimiento de prueba");
        m.setCosto(120.00);
        m.setEstado("Pendiente");

        mantenimientoImpl.registrarMantenimiento(m);

        Mantenimiento creado = mantenimientoImpl.buscarMantenimiento(m.getTipo());

        assertNotNull(creado, "❌ ERROR: No se pudo registrar el mantenimiento en BD");

        return creado;
    }


    @Test
    void testRegistrarMantenimiento() {
        Mantenimiento m = crearMantenimientoTest();
        assertNotNull(m);
        assertNotEquals(0, m.getIdMantenimiento());
    }

    @Test
    void testListarMantenimientos() {
        crearMantenimientoTest(); // aseguramos que exista al menos uno
        List<Mantenimiento> lista = mantenimientoImpl.listarMantenimientos();
        assertNotNull(lista);
        assertTrue(lista.size() > 0);
    }

    @Test
    void testBuscarPorTipo() {
        Mantenimiento m = crearMantenimientoTest();
        Mantenimiento encontrado = mantenimientoImpl.buscarMantenimiento(m.getTipo());

        assertNotNull(encontrado);
        assertEquals(m.getTipo(), encontrado.getTipo());
    }

    @Test
    void testBuscarPorId() {
        Mantenimiento m = crearMantenimientoTest();

        Mantenimiento encontrado = mantenimientoImpl.buscarId(m.getIdMantenimiento());

        assertNotNull(encontrado);
        assertEquals(m.getIdMantenimiento(), encontrado.getIdMantenimiento());
    }

    @Test
    void testActualizarMantenimiento() {
        Mantenimiento m = crearMantenimientoTest(); // ✅ ahora jamás será null

        m.setEstado("Finalizado");
        m.setCosto(200.00);

        mantenimientoImpl.actualizarMantenimiento(m);

        Mantenimiento actualizado = mantenimientoImpl.buscarId(m.getIdMantenimiento());

        assertNotNull(actualizado);
        assertEquals("Finalizado", actualizado.getEstado());
        assertEquals(200.00, actualizado.getCosto());
    }


    @Test
    void testEliminarMantenimiento() {
        Mantenimiento m = crearMantenimientoTest();

        mantenimientoImpl.eliminarMantenimiento(m.getIdMantenimiento());

        Mantenimiento eliminado = mantenimientoImpl.buscarId(m.getIdMantenimiento());

        assertNull(eliminado);
    }

}
