package model;

import java.util.Date;

public class TblFinanzas {

	private int idmovimiento;
	private String fecha; 
	private String tipo;
	private double monto; 
	private String descripcion;
	
	public TblFinanzas() {
		super();
	}
	public TblFinanzas(int idmovimiento, String fecha, String tipo, double monto, String descripcion) {
		super();
		this.idmovimiento = idmovimiento;
		this.fecha = fecha;
		this.tipo = tipo;
		this.monto = monto;
		this.descripcion = descripcion;
	}
	public int getIdmovimiento() {
		return idmovimiento;
	}
	public void setIdmovimiento(int idmovimiento) {
		this.idmovimiento = idmovimiento;
	}
	public String getFecha() {
		return fecha;
	}
	public void setFecha(String fecha) {
		this.fecha = fecha;
	}
	public String getTipo() {
		return tipo;
	}
	public void setTipo(String tipo) {
		this.tipo = tipo;
	}
	public double getMonto() {
		return monto;
	}
	public void setMonto(double monto) {
		this.monto = monto;
	}
	public String getDescripcion() {
		return descripcion;
	}
	public void setDescripcion(String descripcion) {
		this.descripcion = descripcion;
	}
	
	
}
