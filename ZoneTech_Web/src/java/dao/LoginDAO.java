/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dal.DBContext;
import entity.account;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author admin
 */
public class LoginDAO extends DBContext {

    //Login with user account
    public account login(String email, String password) {
        String query = "SELECT * FROM Users WHERE email = ? AND password = ?";
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                return new account(
                    rs.getInt("user_id"),
                    rs.getString("phone"),
                    rs.getString("password"),
                    rs.getString("address"),
                    rs.getString("email"),
                    rs.getString("name"),
                    rs.getString("profileUser"),
                    rs.getInt("role_ID")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in login: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException e) {
                System.out.println("Error closing resources: " + e.getMessage());
            }
        }
        return null;
    }

    public static void main(String[] args) {
        LoginDAO dao = new LoginDAO();
        account a = dao.login("admin@example.com", "hashedpassword1");
        if (a != null) {
            System.out.println(a.toString());
        } else {
            System.out.println("Login failed - account not found");
        }
    }
}
