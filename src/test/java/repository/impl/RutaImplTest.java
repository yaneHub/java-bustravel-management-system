package repository.impl;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail; 

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.junit.jupiter.api.MethodOrderer;
import org.junit.jupiter.api.Order;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestMethodOrder;

import conexionBD.ConectarBD;
import model.Ruta;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
public class RutaImplTest {

    private static final String NOMBRE_RUTA_TEST = "TEST-RUTA-999";
    private static final int ID_CONDUCTOR_PRUEBA = 1; 
    private static final int ID_VEHICULO_PRUEBA = 1;
    private static int ID_RUTA_INSERTADA = 0;
	
    RutaImpl rutaImpl = new RutaImpl();

    private Ruta buscarRutaPorNombre(String nombreRuta) {
        Ruta r = null;
        String sql = "SELECT * FROM Ruta WHERE NombreRuta=?";
        try (Connection cn = ConectarBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, nombreRuta);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                r = new Ruta();
                r.setIdRuta(rs.getInt("IdRuta"));
                r.setNombreRuta(rs.getString("NombreRuta"));
                r.setOrigen(rs.getString("Origen"));
                r.setDestino(rs.getString("Destino"));
                r.setParaderos(rs.getString("Paraderos"));
                r.setDistancia(rs.getDouble("Distancia"));
                r.setDuracionEstimada(rs.getString("DuracionEstimada"));
            }
        } catch (SQLException e) {
            System.err.println("Error al buscar ruta por nombre en el test: " + e.getMessage());
        }
        return r;
    }

    private void asignarRutaAConductor(int idRuta, int idConductor) {
        String sql = "INSERT INTO AsignacionRuta "
        		+ "(IdVehiculo, IdConductor, IdRuta, Fecha, Turno, Estado) "
        		+ "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection cn = ConectarBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, ID_VEHICULO_PRUEBA);   
            ps.setInt(2, idConductor);
            ps.setInt(3, idRuta);
            ps.setString(4, "2025-01-01");     
            ps.setString(5, "MAÑANA");         
            ps.setString(6, "ACTIVO");       

            ps.executeUpdate();

        } catch (SQLException e) {
            fail("ERROR CRÍTICO en AsignacionRuta: " + e.getMessage());
        }
    }


    private void limpiarAsignacionRuta(int idRuta) {
        String sql = "DELETE FROM AsignacionRuta WHERE IdRuta = ?";
        try (Connection cn = ConectarBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idRuta);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error al limpiar AsignacionRuta en el test: " + e.getMessage());
        }
    }
    

    private boolean verificarAsignacionExiste(int idRuta, int idConductor) {
        String sql = "SELECT COUNT(*) FROM AsignacionRuta WHERE IdRuta = ? AND IdConductor = ?";
        try (Connection cn = ConectarBD.getConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idRuta);
            ps.setInt(2, idConductor);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al verificar asignación en el test: " + e.getMessage());
        }
        return false;
    }

    @Test
    @Order(1)
    void testRegistrarRuta() {
        Ruta r = new Ruta();
        r.setNombreRuta(NOMBRE_RUTA_TEST);
        r.setOrigen("Lima");
        r.setDestino("Huancayo");
        r.setParaderos("P1, P2");
        r.setDistancia(300.5);
        r.setDuracionEstimada("05:00:00"); 
        
 
        rutaImpl.registrarRuta(r);

        Ruta encontrada = buscarRutaPorNombre(NOMBRE_RUTA_TEST);
        
        assertNotNull(encontrada, "Fallo [1A]: La ruta principal no se encontró. Revisa RutaImpl.registrarRuta().");
        ID_RUTA_INSERTADA = encontrada.getIdRuta();
        assertNotEquals(0, ID_RUTA_INSERTADA, "Fallo [1B]: El ID de la ruta no fue generado o es cero.");
        
        //Asigna la ruta al conductor 
        asignarRutaAConductor(ID_RUTA_INSERTADA, ID_CONDUCTOR_PRUEBA);
        
        //Confirma que la asignación se hizo ANTES de continuar.
        assertTrue(verificarAsignacionExiste(ID_RUTA_INSERTADA, ID_CONDUCTOR_PRUEBA), 
                   "FALLO [1C]: El vínculo Ruta-Conductor en AsignacionRuta NO se estableció.");
    }

    @Test
    @Order(2)
    void testActualizarRuta() {
    	Ruta r = rutaImpl.buscarRuta(ID_RUTA_INSERTADA);
    	assertNotNull(r, "La ruta debe existir antes de actualizar");
        r.setDuracionEstimada("07:30:00"); 
        rutaImpl.actualizarRuta(r);
        Ruta actualizada = rutaImpl.buscarRuta(ID_RUTA_INSERTADA);
        assertEquals("07:30:00", actualizada.getDuracionEstimada(), "La duración estimada no se actualizó.");
    }

    @Test
    @Order(3)
    void testBuscarRuta() {
        Ruta encontrada = rutaImpl.buscarRuta(ID_RUTA_INSERTADA);
        assertNotNull(encontrada, "No se encontró la ruta por su ID.");
        assertEquals(NOMBRE_RUTA_TEST, encontrada.getNombreRuta(), "El nombre de la ruta no coincide.");
    }

    @Test
    @Order(4)
    void testListarRutas() {
        List<Ruta> lista = rutaImpl.listarRutas();
        assertNotNull(lista, "La lista de rutas no debe ser nula.");
        assertTrue(lista.size() > 0, "Debe haber al menos una ruta en la base de datos.");
    }

    @Test
    @Order(5)
    void testListarPorConductor() {
        List<Ruta> lista = rutaImpl.listarPorConductor(ID_CONDUCTOR_PRUEBA);     
        assertNotNull(lista, "La lista de rutas por conductor no debe ser nula.");
        assertTrue(lista.stream().anyMatch(r -> r.getIdRuta() == ID_RUTA_INSERTADA), 
        		"FALLO DE LÓGICA SQL: La ruta insertada y asignada no se encontró al listar por conductor. " +
                "Si el test 1 pasó, el error está en la consulta JOIN en RutaImpl.listarPorConductor().");
    }

    @Test
    @Order(6)
    void testEliminarRuta() {
        // 1. Limpiar el registro en la tabla de unión (importante por FK)
        limpiarAsignacionRuta(ID_RUTA_INSERTADA);
        
        // 2. Eliminar la ruta principal
        rutaImpl.eliminarRuta(ID_RUTA_INSERTADA);

        // Confirmar eliminación
        Ruta eliminada = rutaImpl.buscarRuta(ID_RUTA_INSERTADA);
        assertNull(eliminada, "La ruta debería ser null después de ser eliminada.");
    }

}