
package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion 
{

    private static final String URL =
            "jdbc:mariadb://localhost:3306/dy_movie_planet";

    private static final String USUARIO = "root";
    private static final String CLAVE = "";

    public static Connection getConexion() throws SQLException 
    {

        try 
        {
            Class.forName("org.mariadb.jdbc.Driver");
        } catch (ClassNotFoundException e) 
        {
            throw new SQLException(
                    "No se encontró el controlador JDBC de MariaDB.", e);
        }

        return DriverManager.getConnection(URL, USUARIO, CLAVE);
    }
}
