package dao;

import dal.DBContext;
import entity.account;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoginDAO extends DBContext {

    // Lấy tài khoản theo email (không check password ở đây nữa)
    public account getAccountByEmail(String email) {
        String query = "SELECT * FROM Users WHERE email = ?";
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                return new account(
                    rs.getInt("user_id"),
                    rs.getString("phone"),
                    rs.getString("password"),     // hashed password
                    rs.getString("address"),
                    rs.getString("email"),
                    rs.getString("name"),
                    rs.getString("profileUser"),
                    rs.getInt("role_ID")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getAccountByEmail: " + e.getMessage());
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

    // Register new account
    public boolean registerAccount(account acc) {
        String query = "INSERT INTO Users (name, email, password, role_ID) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = null;
        
        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, acc.getName());
            ps.setString(2, acc.getEmail());
            ps.setString(3, acc.getPassword()); // This is already hashed
            ps.setInt(4, acc.getRole_id());
            
            int result = ps.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            System.out.println("Error in registerAccount: " + e.getMessage());
            return false;
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) {
                System.out.println("Error closing resources: " + e.getMessage());
            }
        }
    }

    public boolean updateProfile(account acc) {
        String query = "UPDATE Users SET name = ?, phone = ?, password = ?, address = ?, profileUser = ? WHERE user_id = ?";
        PreparedStatement ps = null;
        
        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, acc.getName());
            ps.setString(2, acc.getPhone());
            ps.setString(3, acc.getPassword());
            ps.setString(4, acc.getAddress());
            ps.setString(5, acc.getAvatar());
            ps.setInt(6, acc.getUser_id());
            
            int result = ps.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            System.out.println("Error in updateProfile: " + e.getMessage());
            return false;
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) {
                System.out.println("Error closing resources: " + e.getMessage());
            }
        }
    }

    // Test method
    public static void main(String[] args) {
        LoginDAO dao = new LoginDAO();
        account acc = dao.getAccountByEmail("admin@example.com");
        System.out.println(acc.toString());
//        if (acc != null) {
//            System.out.println("Account found: " + acc.getEmail());
//            System.out.println("Hashed password: " + acc.getPassword());
//        } else {
//            System.out.println("No account found with given email.");
//        }
    }
}
