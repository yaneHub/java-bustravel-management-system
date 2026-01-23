package model;

import java.time.LocalDate;

import com.fasterxml.jackson.annotation.JsonFormat;

public class Mantenimiento {
	private int idMantenimiento;
	private int idVehiculo;
	
	@JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd")
	private LocalDate fecha;
	
	private String tipo;
	private String descripcion;
	private double costo;
	private String estado;
	
	public Mantenimiento() {
		//super();
	}

	public Mantenimiento(int idMantenimiento, int idVehiculo, LocalDate fecha, String tipo, String descripcion,
			double costo, String estado) {
		//super();
		this.idMantenimiento = idMantenimiento;
		this.idVehiculo = idVehiculo;
		this.fecha = fecha;
		this.tipo = tipo;
		this.descripcion = descripcion;
		this.costo = costo;
		this.estado = estado;
	}

	public int getIdMantenimiento() {
		return idMantenimiento;
	}

	public void setIdMantenimiento(int idMantenimiento) {
		this.idMantenimiento = idMantenimiento;
	}

	public int getIdVehiculo() {
		return idVehiculo;
	}

	public void setIdVehiculo(int idVehiculo) {
		this.idVehiculo = idVehiculo;
	}

	public LocalDate getFecha() {
		return fecha;
	}

	public void setFecha(LocalDate fecha) {
		this.fecha = fecha;
	}

	public String getTipo() {
		return tipo;
	}

	public void setTipo(String tipo) {
		this.tipo = tipo;
	}

	public String getDescripcion() {
		return descripcion;
	}

	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}

	public double getCosto() {
		return costo;
	}

	public void setCosto(double costo) {
		this.costo = costo;
	}

	public String getEstado() {
		return estado;
	}

	public void setEstado(String estado) {
		this.estado = estado;
	}
	
}
