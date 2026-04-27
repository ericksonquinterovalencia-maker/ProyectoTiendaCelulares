package control;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    // Nombre exacto que acabamos de crear en SQL
    private static final String DATABASE = "tienda_celulares"; 
    
    // URL ultra-limpia
    private static final String URL = "jdbc:sqlserver://localhost:1433;"
            + "databaseName=" + DATABASE + ";"
            + "integratedSecurity=true;"
            + "encrypt=true;"
            + "trustServerCertificate=true;";

    public static Connection conectar() {
        Connection con = null;
        try {
            // Cargar el driver que está en tu carpeta lib
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            
            // Intentar la conexión
            con = DriverManager.getConnection(URL);
            
            if (con != null) {
                System.out.println("=================================");
                System.out.println(" ✅ ¡CONEXIÓN TOTAL EXITOSA!");
                System.out.println("=================================");
            }
            
        } catch (ClassNotFoundException e) {
            System.out.println("❌ ERROR: No se encontró el archivo .jar en Libraries");
        } catch (SQLException e) {
            System.out.println("❌ ERROR DE SQL: " + e.getMessage());
        }
        return con;
    }

    public static void main(String[] args) {
        conectar();
    }
}