package Rest;

import java.util.List;

import model.TblConductor;
import repository.impl.ConductorImp;



public class TestearImp {


	public static void main(String[] args) {
		TblConductor co=new TblConductor();
		ConductorImp crud=new ConductorImp();
		
        List<TblConductor> listado=crud.listarConductores();
		for (TblConductor lis : listado) {
		    System.out.println("C�digo: " + lis.getIdConductor() +
		            "\nUsuario: " + lis.getIdUsuario() +
		            "\nNombre: " + lis.getNombre() +
		            "\nDNI: " + lis.getDni() +
		            "\nLicencia: " + lis.getLicencia() +
		            "\nTel�fono: " + lis.getTelefono() +
		            "\nEstado: " + lis.getEstado() +
		            "\n----------------------------------");
		            	
		}}

	private static void registrar() {
		/*co.setIdUsuario(2);
		co.setNombre("Nayeli Roblez");
		co.setDni("76749253");
		co.setLicencia("B987478");
		co.setTelefono("923452645");
		co.setEstado(null);

		crud.registrarConductor(co);*/
		
	}
	private static void actualizar() {
		/*		
		co.setIdConductor(1); 
		co.setIdUsuario(2);
		co.setNombre("Yanet Rojas Torres");
		co.setDni("76749293");
		co.setLicencia("B987655");
		co.setTelefono("999888777");
		co.setEstado("Inactivo");

	    crud.actualizarConductor(co);*/
		
	}
	private static void eliminar(){
		/*co.setIdConductor(1);
	    crud.eliminarConductor(co);*/
	}
	
	private static void Listar(){
	/*	List<TblConductor> listado=crud.listarConductores();
		for (TblConductor lis : listado) {
		    System.out.println("C�digo: " + lis.getIdConductor() +
		            "\nUsuario: " + lis.getIdUsuario() +
		            "\nNombre: " + lis.getNombre() +
		            "\nDNI: " + lis.getDni() +
		            "\nLicencia: " + lis.getLicencia() +
		            "\nTel�fono: " + lis.getTelefono() +
		            "\nEstado: " + lis.getEstado() +
		            "\n----------------------------------");}*/
	}
	
	private static void buscar(){
		/*
		 * 		co.setIdConductor(3);
        TblConductor resultado = crud.buscarConductor(co);
		co.setIdConductor(1);

        TblConductor resultado = crud.buscarConductor(co);

        if (resultado != null) {
            System.out.println("=== Conductor encontrado ===");
            System.out.println("ID: " + resultado.getIdConductor());
            System.out.println("Usuario: " + resultado.getIdUsuario());
            System.out.println("Nombre: " + resultado.getNombre());
            System.out.println("DNI: " + resultado.getDni());
            System.out.println("Licencia: " + resultado.getLicencia());
            System.out.println("Tel�fono: " + resultado.getTelefono());
            System.out.println("Estado: " + resultado.getEstado());
        } else {
            System.out.println("No se encontr� el conductor con ese ID.");
        }*/
	}
}