package model;

public class AsignacionRuta {
    private int idAsignacion;
    private int idVehiculo;
    private int idConductor;
    private int idRuta;
    private String fecha;
    private String turno;
    private String estado;

   

    // Getters y Setters
    public int getIdAsignacion() {
        return idAsignacion;
    }
    public void setIdAsignacion(int idAsignacion) {
        this.idAsignacion = idAsignacion;
    }
    public int getIdVehiculo() {
        return idVehiculo;
    }
    public void setIdVehiculo(int idVehiculo) {
        this.idVehiculo = idVehiculo;
    }
    public int getIdConductor() {
        return idConductor;
    }
    public void setIdConductor(int idConductor) {
        this.idConductor = idConductor;
    }
    public int getIdRuta() {
        return idRuta;
    }
    public void setIdRuta(int idRuta) {
        this.idRuta = idRuta;
    }
    public String getFecha() {
        return fecha;
    }
    public void setFecha(String fecha) {
        this.fecha = fecha;
    }
    public String getTurno() {
        return turno;
    }
    public void setTurno(String turno) {
        this.turno = turno;
    }
    public String getEstado() {
        return estado;
    }
    public void setEstado(String estado) {
        this.estado = estado;
    }
	
}
