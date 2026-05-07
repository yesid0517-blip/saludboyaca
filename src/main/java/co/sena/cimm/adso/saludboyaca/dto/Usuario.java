package co.sena.cimm.adso.saludboyaca.dto;

/**
 * DTO que representa un usuario del sistema (personal clínico).
 * Solo tiene atributos + getters/setters — sin lógica de negocio ni SQL.
 * El SQL va en UsuarioDAO, nunca aquí.
 */
public class Usuario {

    private int    id;
    private String nombres;
    private String apellidos;
    private String documento;
    private String email;
    private String username;
    private String password;
    private String rol;           // "MEDICO", "RECEPCIONISTA", "ENFERMERO"
    private String especialidad;
    private String langPreferido; // "es", "en", "it"
    private boolean activo;

    // Constructor vacío — necesario para instanciar desde el DAO
    public Usuario() {}

    // Método conveniente — evita concatenar nombres en los JSP
    public String getNombreCompleto() {
        return nombres + " " + apellidos;
    }

    // ── Getters y Setters ──────────────────────────────────────

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombres() { return nombres; }
    public void setNombres(String nombres) { this.nombres = nombres; }

    public String getApellidos() { return apellidos; }
    public void setApellidos(String apellidos) { this.apellidos = apellidos; }

    public String getDocumento() { return documento; }
    public void setDocumento(String documento) { this.documento = documento; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }

    public String getEspecialidad() { return especialidad; }
    public void setEspecialidad(String especialidad) { this.especialidad = especialidad; }

    public String getLangPreferido() { return langPreferido; }
    public void setLangPreferido(String langPreferido) { this.langPreferido = langPreferido; }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }
}