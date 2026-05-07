package co.sena.cimm.adso.saludboyaca.dto;

/**
 * DTO que representa una especialidad médica.
 * Usado en el formulario de nueva cita para el select de especialidad.
 */
public class Especialidad {

    private int    id;
    private String nombre;
    private String descripcion;

    public Especialidad() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
}