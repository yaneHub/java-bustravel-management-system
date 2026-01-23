package model;

import java.sql.Time;

import com.fasterxml.jackson.annotation.JsonFormat;

import java.sql.Date;

public class RegistroAsistencia {
    private int idAsistencia;
    private int idConductor;
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd")
    private Date fecha;
    private Time horaEntrada;
    private Time horaSalida;
    private String estadoAsistencia;
    private String observacion;

    public RegistroAsistencia() {
		//super();
	}
	public RegistroAsistencia(int idAsistencia, int idConductor, Date fecha, Time horaEntrada, Time horaSalida,
			String estadoAsistencia, String observacion) {
	//	super();
		this.idAsistencia = idAsistencia;
		this.idConductor = idConductor;
		this.fecha = fecha;
		this.horaEntrada = horaEntrada;
		this.horaSalida = horaSalida;
		this.estadoAsistencia = estadoAsistencia;
		this.observacion = observacion;
	}
	public int getIdAsistencia() 
    { return idAsistencia; 
    }
    public void setIdAsistencia(int idAsistencia) 
    { this.idAsistencia = idAsistencia; 
    }

    public int getIdConductor() 
    { return idConductor; 
    }
    public void setIdConductor(int idConductor) 
    { this.idConductor = idConductor; 
    }

    public Date getFecha() 
    { return fecha; 
    }
    public void setFecha(Date fecha) 
    { this.fecha = fecha; 
    }

    public Time getHoraEntrada() 
    { return horaEntrada; 
    }
    public void setHoraEntrada(Time horaEntrada) 
    { this.horaEntrada = horaEntrada;
    }

    public Time getHoraSalida() 
    { return horaSalida; 
    }
    public void setHoraSalida(Time horaSalida) 
    { this.horaSalida = horaSalida; 
    }

    public String getEstadoAsistencia() 
    { return estadoAsistencia; 
    }
    public void setEstadoAsistencia(String estadoAsistencia) 
    { this.estadoAsistencia = estadoAsistencia;
    }

    public String getObservacion() 
    { return observacion; 
    }
    public void setObservacion(String observacion) 
    { this.observacion = observacion; 
    }
}
