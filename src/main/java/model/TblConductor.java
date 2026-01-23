package model;

public class TblConductor {
	
    private int idConductor;
    private Integer idUsuario;
    private String nombre;
    private String dni;
    private String licencia;
    private String telefono;
    private String estado = "Activo";
    
	public TblConductor() {
	}
	public TblConductor(int idConductor, Integer idUsuario, String nombre, String dni, String licencia,
			String telefono, String estado) {
		this.idConductor = idConductor;
		this.idUsuario = idUsuario;
		this.nombre = nombre;
		this.dni = dni;
		this.licencia = licencia;
		this.telefono = telefono;
		this.estado = estado;
	}
	public int getIdConductor() {
		return idConductor;
	}
	public void setIdConductor(int idConductor) {
		this.idConductor = idConductor;
	}
	public Integer getIdUsuario() {
		return idUsuario;
	}
	public void setIdUsuario(Integer idUsuario) {
		this.idUsuario = idUsuario;
	}
	public String getNombre() {
		return nombre;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	public String getDni() {
		return dni;
	}
	public void setDni(String dni) {
		this.dni = dni;
	}
	public String getLicencia() {
		return licencia;
	}
	public void setLicencia(String licencia) {
		this.licencia = licencia;
	}
	public String getTelefono() {
		return telefono;
	}
	public void setTelefono(String telefono) {
		this.telefono = telefono;
	}
	public String getEstado() {
		return estado;
	}
	public void setEstado(String estado) {
		this.estado = estado;
	}

	
    
}

