package co.sena.cimm.adso.saludboyaca.dao;

import co.sena.cimm.adso.saludboyaca.dto.Paciente;
import co.sena.cimm.adso.saludboyaca.model.Conexion;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para la tabla pacientes.
 * Toda la lógica SQL de pacientes vive aquí — nunca en los Servlets.
 * Todos los métodos usan PreparedStatement para evitar SQL Injection.
 */
public class PacienteDAO {

    /**
     * Lista todos los pacientes ordenados por apellido.
     * Usado en pacientes/lista.jsp
     */
    public List<Paciente> listarTodos() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Paciente> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT * FROM pacientes ORDER BY apellidos, nombres"
            );
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearPaciente(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarTodos: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Busca un paciente por su ID.
     * Usado para cargar datos en el formulario de edición.
     */
    public Paciente buscarPorId(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Paciente paciente = null;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("SELECT * FROM pacientes WHERE id = ?");
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            if (rs.next()) {
                paciente = mapearPaciente(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en buscarPorId: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return paciente;
    }

    /**
     * Busca un paciente por número de documento.
     * Usado en la consulta pública — el ciudadano ingresa su documento.
     */
    public Paciente buscarPorDocumento(String documento) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Paciente paciente = null;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("SELECT * FROM pacientes WHERE documento = ?");
            stmt.setString(1, documento);
            rs = stmt.executeQuery();
            if (rs.next()) {
                paciente = mapearPaciente(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en buscarPorDocumento: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return paciente;
    }

    /**
     * Inserta un nuevo paciente en la BD.
     * Retorna true si se insertó correctamente, false si hubo error.
     * El documento tiene restricción UNIQUE — si ya existe lanza excepción.
     */
    public boolean insertar(Paciente p) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            String sql = "INSERT INTO pacientes " +
                         "(nombres, apellidos, documento, fecha_nacimiento, " +
                         "telefono, email, eps, vereda_barrio) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, p.getNombres());
            stmt.setString(2, p.getApellidos());
            stmt.setString(3, p.getDocumento());
            stmt.setDate(4,   p.getFechaNacimiento());
            stmt.setString(5, p.getTelefono());
            stmt.setString(6, p.getEmail());
            stmt.setString(7, p.getEps());
            stmt.setString(8, p.getVeredaBarrio());

            int filas = stmt.executeUpdate();
            exito = (filas > 0); // executeUpdate retorna cuántas filas afectó

        } catch (SQLException ex) {
            System.err.println("Error en insertar: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Actualiza los datos de un paciente existente.
     * No actualiza el documento — es el identificador único del paciente.
     */
    public boolean actualizar(Paciente p) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            String sql = "UPDATE pacientes SET " +
                         "nombres=?, apellidos=?, fecha_nacimiento=?, " +
                         "telefono=?, email=?, eps=?, vereda_barrio=? " +
                         "WHERE id=?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, p.getNombres());
            stmt.setString(2, p.getApellidos());
            stmt.setDate(3,   p.getFechaNacimiento());
            stmt.setString(4, p.getTelefono());
            stmt.setString(5, p.getEmail());
            stmt.setString(6, p.getEps());
            stmt.setString(7, p.getVeredaBarrio());
            stmt.setInt(8,    p.getId());

            int filas = stmt.executeUpdate();
            exito = (filas > 0);

        } catch (SQLException ex) {
            System.err.println("Error en actualizar: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Elimina un paciente por ID.
     * OJO: si el paciente tiene citas asociadas, MySQL lanzará error de FK.
     * En ese caso mostrar mensaje de error al usuario.
     */
    public boolean eliminar(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        boolean exito = false;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("DELETE FROM pacientes WHERE id = ?");
            stmt.setInt(1, id);
            int filas = stmt.executeUpdate();
            exito = (filas > 0);

        } catch (SQLException ex) {
            System.err.println("Error en eliminar: " + ex.getMessage());
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
        return exito;
    }

    /**
     * Cuenta el total de pacientes registrados.
     * Usado en el dashboard para la tarjeta de métrica.
     */
    public int contarTotal() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int total = 0;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("SELECT COUNT(*) FROM pacientes");
            rs = stmt.executeQuery();
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException ex) {
            System.err.println("Error en contarTotal: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return total;
    }

    /**
     * Convierte una fila del ResultSet en un objeto Paciente.
     * Los nombres de columna deben coincidir exactamente con la BD.
     */
    private Paciente mapearPaciente(ResultSet rs) throws SQLException {
        Paciente p = new Paciente();
        p.setId(rs.getInt("id"));
        p.setNombres(rs.getString("nombres"));
        p.setApellidos(rs.getString("apellidos"));
        p.setDocumento(rs.getString("documento"));
        p.setFechaNacimiento(rs.getDate("fecha_nacimiento"));
        p.setTelefono(rs.getString("telefono"));
        p.setEmail(rs.getString("email"));
        p.setEps(rs.getString("eps"));
        p.setVeredaBarrio(rs.getString("vereda_barrio"));
        return p;
    }

    /**
     * Cierra recursos JDBC en orden correcto.
     * Siempre en finally para evitar memory leaks.
     */
    private void cerrarRecursos(ResultSet rs, PreparedStatement stmt, Connection conn) {
        try { if (rs   != null) rs.close();   } catch (SQLException e) {}
        try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
        Conexion.closeConnection(conn);
    }
}