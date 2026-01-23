package repository;

import java.util.List;

import model.TblFinanzas;

public interface IFinanzas {

	List<TblFinanzas> ListarFinanza();
	int AgregarFinanza(TblFinanzas fin);
	TblFinanzas buscarFinanza(Integer id);
	boolean exportarFinanzas(String ruta);
}
