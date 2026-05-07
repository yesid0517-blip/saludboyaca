package co.sena.cimm.adso.saludboyaca.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase de conexión a MySQL.
 * Lee las credenciales desde variables de entorno (seguro para Docker).
 * Si la variable no existe, usa el valor local como respaldo para desarrollo.
 */
public class Conexion {

    // System.getenv() lee variables de entorno del sistema operativo o Docker.
    // Formato: DB_URL, DB_USER, DB_PASS se pasan con -e en docker run.
    // Si no existen (desarrollo local con XAMPP), usa los valores por defecto.
    private static final String URL =
        System.getenv("DB_URL") != null
        ? System.getenv("DB_URL")
        : "jdbc:mysql://sql10.freesqldatabase.com:3306/sql10825714?useSSL=false&serverTimezone=UTC";

    private static final String USER =
        System.getenv("DB_USER") != null
        ? System.getenv("DB_USER")
        : "sql10825714";

    private static final String PASS =
        System.getenv("DB_PASS") != null
        ? System.getenv("DB_PASS")
        : "nejLek4pgi";

    /**
     * Retorna una conexión activa a la base de datos.
     * Quien llame este método es responsable de cerrarla en un finally.
     */
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (ClassNotFoundException ex) {
            throw new SQLException("Error al cargar el driver MySQL: " + ex.getMessage());
        }
    }

    /**
     * Cierra la conexión de forma segura.
     * Siempre llamar en el bloque finally del DAO para evitar memory leaks.
     */
    public static void closeConnection(Connection connection) {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException ex) {
            System.err.println("Error al cerrar conexión: " + ex.getMessage());
        }
    }
}