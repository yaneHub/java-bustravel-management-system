package model;

public class Usuario {

	    private int idUsuario;
	    private String correo;
	    private String clave;
	    private String rol;
	    private String estado;

	  
	    public Usuario() {
	    	//super();
	    }

	    // 
	    public Usuario(int idUsuario, String correo, String clave, String rol, String estado) {
	    	//super();
	    	this.idUsuario = idUsuario;
	        this.correo = correo;
	        this.clave = clave;
	        this.rol = rol;
	        this.estado = estado;
	    }

	    
	    public int getIdUsuario() {
	        return idUsuario;
	    }

	    public void setIdUsuario(int idUsuario) {
	        this.idUsuario = idUsuario;
	    }

	    public String getCorreo() {
	        return correo;
	    }

	    public void setCorreo(String correo) {
	        this.correo = correo;
	    }

	    public String getClave() {
	        return clave;
	    }

	    public void setClave(String clave) {
	        this.clave = clave;
	    }

	    public String getRol() {
	        return rol;
	    }

	    public void setRol(String rol) {
	        this.rol = rol;
	    }

	    public String getEstado() {
	        return estado;
	    }

	    public void setEstado(String estado) {
	        this.estado = estado;
	    }
	
}
