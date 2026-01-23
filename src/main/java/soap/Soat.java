package soap;

import java.time.LocalDate;

public class Soat {
	private int idSoat;
	private String placa;
	private String tipoSoat;
	private double precio;
	private LocalDate fechaEmision;
	private LocalDate fechaVencimiento;
	private String estado;
	
	public Soat() {
		//super();
	}

	public Soat(int idSoat, String placa, String tipoSoat, double precio, LocalDate fechaEmision,
			LocalDate fechaVencimiento, String estado) {
		//super();
		this.idSoat = idSoat;
		this.placa = placa;
		this.tipoSoat = tipoSoat;
		this.precio = precio;
		this.fechaEmision = fechaEmision;
		this.fechaVencimiento = fechaVencimiento;
		this.estado = estado;
	}

	public int getIdSoat() {
		return idSoat;
	}

	public void setIdSoat(int idSoat) {
		this.idSoat = idSoat;
	}

	public String getPlaca() {
		return placa;
	}

	public void setPlaca(String placa) {
		this.placa = placa;
	}
	
	public String getTipoSoat() {
		return tipoSoat;
	}

	public void setTipoSoat(String tipoSoat) {
		this.tipoSoat = tipoSoat;
	}

	public double getPrecio() {
		return precio;
	}

	public void setPrecio(double precio) {
		this.precio = precio;
	}

	public LocalDate getFechaEmision() {
		return fechaEmision;
	}

	public void setFechaEmision(LocalDate fechaEmision) {
		this.fechaEmision = fechaEmision;
	}

	public LocalDate getFechaVencimiento() {
		return fechaVencimiento;
	}

	public void setFechaVencimiento(LocalDate fechaVencimiento) {
		this.fechaVencimiento = fechaVencimiento;
	}

	public String getEstado() {
		return estado;
	}

	public void setEstado(String estado) {
		this.estado = estado;
	}
	
	

}
