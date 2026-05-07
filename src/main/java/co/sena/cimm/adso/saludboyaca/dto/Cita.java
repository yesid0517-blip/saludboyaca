package co.sena.cimm.adso.saludboyaca.dto;

import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

/**
 * DTO que representa una cita médica — entidad central del sistema.
 * Contiene objetos anidados (Paciente, Usuario, Especialidad) para
 * facilitar el acceso a sus datos en los JSP sin joins adicionales.
 */
public class Cita {

    private int          id;
    private Paciente     paciente;
    private Usuario      medico;
    private Especialidad especialidad;
    private Date         fechaCita;
    private Time         horaCita;
    private String       motivo;
    private String       estado;       // PROGRAMADA, CONFIRMADA, ATENDIDA, CANCELADA
    private String       observaciones;
    private Timestamp    fechaRegistro;
    private int          idRegistradoPor;

    // IDs directos — útiles para el formulario y el DAO
    private int idPaciente;
    private int idMedico;
    private int idEspecialidad;

    public Cita() {}

    // ── Getters y Setters ──────────────────────────────────────

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Paciente getPaciente() { return paciente; }
    public void setPaciente(Paciente paciente) { this.paciente = paciente; }

    public Usuario getMedico() { return medico; }
    public void setMedico(Usuario medico) { this.medico = medico; }

    public Especialidad getEspecialidad() { return especialidad; }
    public void setEspecialidad(Especialidad especialidad) { this.especialidad = especialidad; }

    public Date getFechaCita() { return fechaCita; }
    public void setFechaCita(Date fechaCita) { this.fechaCita = fechaCita; }

    public Time getHoraCita() { return horaCita; }
    public void setHoraCita(Time horaCita) { this.horaCita = horaCita; }

    public String getMotivo() { return motivo; }
    public void setMotivo(String motivo) { this.motivo = motivo; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getObservaciones() { return observaciones; }
    public void setObservaciones(String observaciones) { this.observaciones = observaciones; }

    public Timestamp getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(Timestamp fechaRegistro) { this.fechaRegistro = fechaRegistro; }

    public int getIdRegistradoPor() { return idRegistradoPor; }
    public void setIdRegistradoPor(int idRegistradoPor) { this.idRegistradoPor = idRegistradoPor; }

    public int getIdPaciente() { return idPaciente; }
    public void setIdPaciente(int idPaciente) { this.idPaciente = idPaciente; }

    public int getIdMedico() { return idMedico; }
    public void setIdMedico(int idMedico) { this.idMedico = idMedico; }

    public int getIdEspecialidad() { return idEspecialidad; }
    public void setIdEspecialidad(int idEspecialidad) { this.idEspecialidad = idEspecialidad; }
}