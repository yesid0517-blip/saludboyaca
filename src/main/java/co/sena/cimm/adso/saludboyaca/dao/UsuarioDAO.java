package co.sena.cimm.adso.saludboyaca.dao;

import co.sena.cimm.adso.saludboyaca.dto.Usuario;
import co.sena.cimm.adso.saludboyaca.model.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO para la tabla usuarios.
 * Toda la lógica SQL de usuarios vive aquí — nunca en los Servlets.
 */
public class UsuarioDAO {

    /**
     * Valida las credenciales de login.
     * Retorna el objeto Usuario si son correctas, null si no.
     */
    public Usuario validarLogin(String username, String password) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Usuario usuario = null;

        try {
            conn = Conexion.getConnection();
            String sql = "SELECT * FROM usuarios WHERE username = ? AND password = ? AND activo = 1";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            rs = stmt.executeQuery();
            if (rs.next()) {
                usuario = mapearUsuario(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en validarLogin: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return usuario;
    }

    /**
     * Busca un usuario por su ID.
     */
    public Usuario buscarPorId(int id) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Usuario usuario = null;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement("SELECT * FROM usuarios WHERE id = ?");
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            if (rs.next()) {
                usuario = mapearUsuario(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en buscarPorId: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return usuario;
    }

    /**
     * Busca un usuario por su username.
     * Usado para recuperación de contraseña.
     */
    public Usuario buscarPorUsername(String username) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        Usuario usuario = null;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT * FROM usuarios WHERE username = ? AND activo = 1");
            stmt.setString(1, username);
            rs = stmt.executeQuery();
            if (rs.next()) {
                usuario = mapearUsuario(rs);
            }
        } catch (SQLException ex) {
            System.err.println("Error en buscarPorUsername: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return usuario;
    }

    /**
     * Actualiza la contraseña de un usuario por su ID.
     * Usado en el flujo de recuperación de contraseña.
     */
    public boolean actualizarPassword(int id, String nuevaPassword) {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "UPDATE usuarios SET password = ? WHERE id = ?");
            stmt.setString(1, nuevaPassword);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) {
            System.err.println("Error en actualizarPassword: " + ex.getMessage());
            return false;
        } finally {
            cerrarRecursos(null, stmt, conn);
        }
    }

    /**
     * Lista todos los usuarios activos del sistema.
     */
    public List<Usuario> listarTodos() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Usuario> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT * FROM usuarios WHERE activo = 1 ORDER BY apellidos, nombres");
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearUsuario(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarTodos: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Lista solo los médicos activos.
     * Usado en el formulario de nueva cita para el select de médico.
     */
    public List<Usuario> listarMedicos() {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        List<Usuario> lista = new ArrayList<>();

        try {
            conn = Conexion.getConnection();
            stmt = conn.prepareStatement(
                "SELECT * FROM usuarios WHERE rol = 'MEDICO' AND activo = 1 ORDER BY apellidos");
            rs = stmt.executeQuery();
            while (rs.next()) {
                lista.add(mapearUsuario(rs));
            }
        } catch (SQLException ex) {
            System.err.println("Error en listarMedicos: " + ex.getMessage());
        } finally {
            cerrarRecursos(rs, stmt, conn);
        }
        return lista;
    }

    /**
     * Convierte una fila del ResultSet en un objeto Usuario.
     */
    private Usuario mapearUsuario(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId(rs.getInt("id"));
        u.setNombres(rs.getString("nombres"));
        u.setApellidos(rs.getString("apellidos"));
        u.setDocumento(rs.getString("documento"));
        u.setEmail(rs.getString("email"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setRol(rs.getString("rol"));
        u.setEspecialidad(rs.getString("especialidad"));
        u.setLangPreferido(rs.getString("lang_preferido"));
        u.setActivo(rs.getInt("activo") == 1);
        return u;
    }

    /**
     * Cierra ResultSet, PreparedStatement y Connection de forma segura.
     */
    private void cerrarRecursos(ResultSet rs, PreparedStatement stmt, Connection conn) {
        try { if (rs   != null) rs.close();   } catch (SQLException e) {}
        try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
        Conexion.closeConnection(conn);
    }
}
