package mypackage;
import java.sql.*;

public class DB{
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/postgres",
                "postgres",
                "anish@2006"
            );
        } catch(Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}