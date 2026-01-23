package repository;

import java.util.List;

import model.Usuario;

public interface IUsuario {

	void registrarUsuario(Usuario usu);
	void actualizarUsuario(Usuario usu);
	void eliminarUsuario(int idusu);
	List<Usuario> ListarUsuario();
	Usuario buscarUsuario(String usu);
	Usuario login(String correo, String clave);
}
