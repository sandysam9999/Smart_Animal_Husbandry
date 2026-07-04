package DB;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBconnector
{
    private static Connection con = null;

    static {
        try {
            String URL ="jdbc:mysql://localhost:3306/smart_animal_husbandry";
            String user = "root";
            String pass = "Sandeep@123";
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL , user , pass);
            System.out.println("Database connected.");
        }
        catch (ClassNotFoundException | SQLException e)
        {
            System.out.println(e);
        }
    }
    public static Connection getConnection()
    {
        return con;
    }
}