package co.sena.cimm.adso.saludboyaca.dao;

import co.sena.cimm.adso.saludboyaca.dto.Cita;
import co.sena.cimm.adso.saludboyaca.dto.Especialidad;
import co.sena.cimm.adso.saludboyaca.dto.Paciente;
import co.sena.cimm.adso.saludboyaca.dto.Usuario;
import co.sena.cimm.adso.saludboyaca.model.Conexion;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para la tabla citas — entidad central del sistema.
 */
public class CitaDAO {

    /**
     * Lista todas las citas con JOIN a pacientes, usuarios y especialidades.
     * El JOIN trae todos los datos necesarios en una sola consulta.
     */
    public List<Cita> listarTodas() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Cita> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            String sql =
                "SELECT c.*, " +
                "p.nombres AS pac_nombres, p.apellidos AS pac_apellidos, p.documento AS pac_doc, " +
                "u.nombres AS med_nombres, u.apellidos AS med_apellidos, " +
                "e.nombre AS esp_nombre " +
                "FROM citas c " +
                "JOIN pacientes p    ON c.id_paciente    = p.id " +
                "JOIN usuarios u     ON c.id_medico      = u.id " +
                "JOIN especialidades e ON c.id_especialidad = e.id " +
                "ORDER BY c.fecha_cita DESC, c.hora_cita ASC";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearCita(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarTodas: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Lista citas de un médico específico.
     * Usado en el dashboard del MEDICO para ver solo sus citas.
     */
    public List<Cita> listarPorMedico(int idMedico) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Cita> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            String sql =
                "SELECT c.*, " +
                "p.nombres AS pac_nombres, p.apellidos AS pac_apellidos, p.documento AS pac_doc, " +
                "u.nombres AS med_nombres, u.apellidos AS med_apellidos, " +
                "e.nombre AS esp_nombre " +
                "FROM citas c " +
                "JOIN pacientes p      ON c.id_paciente    = p.id " +
                "JOIN usuarios u       ON c.id_medico      = u.id " +
                "JOIN especialidades e ON c.id_especialidad = e.id " +
                "WHERE c.id_medico = ? " +
                "ORDER BY c.fecha_cita DESC, c.hora_cita ASC";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, idMedico);
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearCita(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarPorMedico: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Lista citas de un paciente por documento.
     * Usado en la consulta pública — el ciudadano busca sus citas.
     */
    public List<Cita> listarPorDocumentoPaciente(String documento) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Cita> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            String sql =
                "SELECT c.*, " +
                "p.nombres AS pac_nombres, p.apellidos AS pac_apellidos, p.documento AS pac_doc, " +
                "u.nombres AS med_nombres, u.apellidos AS med_apellidos, " +
                "e.nombre AS esp_nombre " +
                "FROM citas c " +
                "JOIN pacientes p      ON c.id_paciente    = p.id " +
                "JOIN usuarios u       ON c.id_medico      = u.id " +
                "JOIN especialidades e ON c.id_especialidad = e.id " +
                "WHERE p.documento = ? " +
                "AND c.estado IN ('PROGRAMADA','CONFIRMADA') " +
                "ORDER BY c.fecha_cita ASC";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, documento);
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearCita(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarPorDocumentoPaciente: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Busca una cita por ID.
     */
    public Cita buscarPorId(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Cita cita = null;

        try {
            conn = Conexion.getConnection();
            String sql =
                "SELECT c.*, " +
                "p.nombres AS pac_nombres, p.apellidos AS pac_apellidos, p.documento AS pac_doc, " +
                "u.nombres AS med_nombres, u.apellidos AS med_apellidos, " +
                "e.nombre AS esp_nombre " +
                "FROM citas c " +
                "JOIN pacientes p      ON c.id_paciente    = p.id " +
                "JOIN usuarios u       ON c.id_medico      = u.id " +
                "JOIN especialidades e ON c.id_especialidad = e.id " +
                "WHERE c.id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            if (rs.next()) {
                cita = mapearCita(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en buscarPorId: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return cita;
    }

    /**
     * Verifica si un médico ya tiene una cita en esa fecha y hora.
     * CRÍTICO: se llama antes de insertar para evitar doble reserva.
     * Ignora citas CANCELADAS — esas horas quedan libres.
     */
    public boolean estaDisponible(int idMedico, Date fecha, Time hora) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        boolean disponible = true;

        try {
            conn = Conexion.getConnection();
            String sql =
                "SELECT COUNT(*) FROM citas " +
                "WHERE id_medico = ? AND fecha_cita = ? AND hora_cita = ? " +
                "AND estado != 'CANCELADA'";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, idMedico);
            stmt.setDate(2, fecha);
            stmt.setTime(3, hora);
            rs = stmt.executeQuery();
            if (rs.next()) {
                disponible = (rs.getInt(1) == 0); // 0 = no hay cita = disponible
            }
        } catch (SQLException ex) {
            System.err.println("Error en estaDisponible: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return disponible;
    }

    /**
     * Inserta una nueva cita.
     * Llama a estaDisponible() antes de llamar a este método.
     */
    public boolean insertar(Cita c) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            String sql =
                "INSERT INTO citas " +
                "(id_paciente, id_medico, id_especialidad, fecha_cita, hora_cita, " +
                "motivo, estado, id_registrado_por) " +
                "VALUES (?, ?, ?, ?, ?, ?, 'PROGRAMADA', ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1,    c.getIdPaciente());
            stmt.setInt(2,    c.getIdMedico());
            stmt.setInt(3,    c.getIdEspecialidad());
            stmt.setDate(4,   c.getFechaCita());
            stmt.setTime(5,   c.getHoraCita());
            stmt.setString(6, c.getMotivo());
            stmt.setInt(7,    c.getIdRegistradoPor());
            exito = stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            System.err.println("Error en insertar: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Cambia el estado de una cita.
     * Estados válidos: PROGRAMADA → CONFIRMADA → ATENDIDA / CANCELADA
     */
    public boolean cambiarEstado(int id, String nuevoEstado) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "UPDATE citas SET estado = ? WHERE id = ?"
            );
            stmt.setString(1, nuevoEstado);
            stmt.setInt(2, id);
            exito = stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            System.err.println("Error en cambiarEstado: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Elimina una cita por ID.
     * Solo RECEPCIONISTA puede eliminar — MEDICO solo cancela.
     */
    public boolean eliminar(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("DELETE FROM citas WHERE id = ?");
            stmt.setInt(1, id);
            exito = stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            System.err.println("Error en eliminar: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Cuenta citas de hoy para el dashboard.
     */
    public int contarHoy() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas WHERE fecha_cita = CURDATE() AND estado != 'CANCELADA'"
            );
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarHoy: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }

    /**
     * Cuenta citas pendientes (PROGRAMADA) para el dashboard.
     */
    public int contarPendientes() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas WHERE estado = 'PROGRAMADA'"
            );
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarPendientes: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }

    /**
     * Cuenta citas del mes actual para el dashboard.
     */
    public int contarMes() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas " +
                "WHERE MONTH(fecha_cita) = MONTH(CURDATE()) " +
                "AND YEAR(fecha_cita) = YEAR(CURDATE()) " +
                "AND estado != 'CANCELADA'"
            );
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarMes: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }
    
    /**
     * Cuenta citas de hoy para un médico específico.
     */
    public int contarHoyPorMedico(int idMedico) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas " +
                "WHERE fecha_cita = CURDATE() " +
                "AND id_medico = ? " +
                "AND estado != 'CANCELADA'"
            );
            stmt.setInt(1, idMedico);
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarHoyPorMedico: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }

    /**
     * Cuenta citas pendientes (PROGRAMADA) para un médico específico.
     */
    public int contarPendientesPorMedico(int idMedico) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas " +
                "WHERE estado = 'PROGRAMADA' " +
                "AND id_medico = ?"
            );
            stmt.setInt(1, idMedico);
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarPendientesPorMedico: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }

    /**
     * Cuenta citas del mes actual para un médico específico.
     */
    public int contarMesPorMedico(int idMedico) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;
        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM citas " +
                "WHERE MONTH(fecha_cita) = MONTH(CURDATE()) " +
                "AND YEAR(fecha_cita) = YEAR(CURDATE()) " +
                "AND id_medico = ? " +
                "AND estado != 'CANCELADA'"
            );
            stmt.setInt(1, idMedico);
            rs = stmt.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (SQLException ex) {
            System.err.println("Error en contarMesPorMedico: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }
    /**
     * Mapea una fila del ResultSet (con JOINs) a un objeto Cita completo.
     * Los alias de columna (pac_nombres, med_nombres, esp_nombre) deben
     * coincidir exactamente con los alias del SELECT.
     */
    private Cita mapearCita(ResultSet rs) throws SQLException {
        Cita c = new Cita();
        c.setId(rs.getInt("id"));
        c.setFechaCita(rs.getDate("fecha_cita"));
        c.setHoraCita(rs.getTime("hora_cita"));
        c.setMotivo(rs.getString("motivo"));
        c.setEstado(rs.getString("estado"));
        c.setObservaciones(rs.getString("observaciones"));
        c.setIdPaciente(rs.getInt("id_paciente"));
        c.setIdMedico(rs.getInt("id_medico"));
        c.setIdEspecialidad(rs.getInt("id_especialidad"));

        // Paciente anidado
        Paciente p = new Paciente();
        p.setNombres(rs.getString("pac_nombres"));
        p.setApellidos(rs.getString("pac_apellidos"));
        p.setDocumento(rs.getString("pac_doc"));
        c.setPaciente(p);

        // Médico anidado
        Usuario u = new Usuario();
        u.setNombres(rs.getString("med_nombres"));
        u.setApellidos(rs.getString("med_apellidos"));
        c.setMedico(u);

        // Especialidad anidada
        Especialidad e = new Especialidad();
        e.setNombre(rs.getString("esp_nombre"));
        c.setEspecialidad(e);

        return c;
    }

    private void cerrarRecursos(ResultSet rs, PreparedStatement stmt, Connection conn) {
        try { if (rs   != null) rs.close();   } catch (SQLException e) {}
        try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
        Conexion.closeConnection(conn);
    }
}