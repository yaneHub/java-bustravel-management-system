package soap;

import java.util.List;

import javax.jws.WebService;

@WebService
public interface ISoat {
	Soat consultarPorPlaca(String placa);
    double cotizar(String tipoSoat);
    void emitir(Soat soat);
    Soat obtenerPorId(int id);
    List<Soat> listar();
    List<Soat> listarSoapXvehiculo();
}
