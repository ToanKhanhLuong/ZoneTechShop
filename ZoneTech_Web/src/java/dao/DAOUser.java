/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dal.DBContext;
import entity.User;
import entity.account;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author HP
 */
public class DAOUser extends DBContext {
    //check email ton tai
    public User getUserByEmail(String email) {
        String sql = "Select * from [Users] where email = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {                
                return new User(
                        rs.getInt("user_id"),
                        rs.getString("name"), 
                        rs.getString("email"), 
                        rs.getString("password"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }
    public User getUserById(int userId) {
        String sql = "Select * from [Users] where user_id = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {                
                return new User(
                        rs.getInt("user_id"),
                        rs.getString("name"), 
                        rs.getString("email"), 
                        rs.getString("password"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }
    
    public void updatePassword(String email, String password) {
        String sql = "UPDATE [dbo].[Users]\n"
                + "   SET [password] = ?\n"
                + " WHERE [email] = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, password);
            st.setString(2, email);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
    // Method to get All User
    public List<account> getAllUser() {
        List<account> allUser = new ArrayList<>();
        // SQL query to join Product, Category, Brand, and ProductImage (main image)
        String query = "select [user_id], phone, address, ward, district, province, email, name, profileUser, role_ID from Users";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    
                    account acc = new account(rs.getInt("user_id"), 
                            rs.getString("phone"), 
                            null, 
                            rs.getString("address"), 
                            rs.getString("ward"),
                            rs.getString("district"),
                            rs.getString("province"),
                            rs.getString("email"), 
                            rs.getString("name"), 
                            rs.getString("profileUser"), 
                            rs.getInt("role_ID"));
                    allUser.add(acc);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in get All Users: " + e.getMessage());
            e.printStackTrace();
        }
        return allUser;
    }
    
    public boolean updateUserRole(int userId, int roleId) {
        String sql = "UPDATE [Users] SET role_ID = ? WHERE user_id = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, roleId);
            ps.setInt(2, userId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error updating user role: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteUser(int userId) {
        String sql = "DELETE FROM [Users] WHERE user_id = ?";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, userId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error deleting user: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    // Lấy danh sách shipper (role_ID = 2)
    public List<account> getAllShippers() {
        List<account> shippers = new ArrayList<>();
        String query = "select [user_id], phone, address, ward, district, province, email, name, profileUser, role_ID from Users where role_ID = 2";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    account acc = new account(rs.getInt("user_id"),
                            rs.getString("phone"),
                            null,
                            rs.getString("address"),
                            rs.getString("ward"),
                            rs.getString("district"),
                            rs.getString("province"),
                            rs.getString("email"),
                            rs.getString("name"),
                            rs.getString("profileUser"),
                            rs.getInt("role_ID"));
                    shippers.add(acc);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllShippers: " + e.getMessage());
            e.printStackTrace();
        }
        return shippers;
    }

    public static void main(String[] args) {
        List<account> acc = new ArrayList<>();
        DAOUser dao = new DAOUser();
        acc = dao.getAllUser();
        for (account ob : acc) {
            System.out.println("List: " + ob.toString());
        }
    }
    
}
