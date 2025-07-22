package dal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author FPT University - PRJ30X
 */
public class DBContext {
    protected Connection connection;

    public DBContext() {
        try {
            String user = "sa";
            String pass = "123";
            String url = "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=TestDB2;encrypt=true;trustServerCertificate=true;characterEncoding=UTF-8;useUnicode=true";
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            connection = DriverManager.getConnection(url, user, pass);

            if (connection == null) {
                System.out.println("Failed to establish database connection");
            } else {
                System.out.println("Database connection successful");
            }
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("Database connection error: " + ex.getMessage());
            ex.printStackTrace();
        }
    }

    public static Connection getConnection() throws Exception {
        String user = "sa";
        String pass = "123";
        String url = "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=TestDB2;encrypt=true;trustServerCertificate=true;characterEncoding=UTF-8;useUnicode=true";
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, user, pass);
    }

    public static void main(String[] args) {
        DBContext conn = new DBContext();
        if (conn.connection != null) {
            System.out.println("Database connection successful: " + conn.connection);
        } else {
            System.out.println("Database connection failed");
        }
    }
}
