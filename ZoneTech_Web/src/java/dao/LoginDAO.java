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
                    rs.getString("ward"),
                    rs.getString("district"),
                    rs.getString("province"),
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
        String query = "INSERT INTO Users (name, email, password, phone, address, ward, district, province, profileUser, role_ID) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = null;
        
        try {
            System.out.println("Attempting to register account with email: " + acc.getEmail());
            ps = connection.prepareStatement(query);
            ps.setString(1, acc.getName());
            ps.setString(2, acc.getEmail());
            ps.setString(3, acc.getPassword()); // This is already hashed
            ps.setString(4, acc.getPhone());
            ps.setString(5, acc.getAddress());
            ps.setString(6, acc.getWard());
            ps.setString(7, acc.getDistrict());
            ps.setString(8, acc.getProvince());
            ps.setString(9, acc.getAvatar());
            ps.setInt(10, acc.getRole_id());
            
            System.out.println("Executing SQL query...");
            int result = ps.executeUpdate();
            System.out.println("Query executed. Result: " + result);
            return result > 0;
            
        } catch (SQLException e) {
            System.err.println("SQL Error in registerAccount: " + e.getMessage());
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) {
                System.err.println("Error closing PreparedStatement: " + e.getMessage());
            }
        }
    }

    public boolean updateProfile(account acc) {
        String query = "UPDATE Users SET name = ?, phone = ?, password = ?, address = ?, ward = ?, district = ?, province = ?, profileUser = ? WHERE user_id = ?";
        PreparedStatement ps = null;
        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, acc.getName());
            ps.setString(2, acc.getPhone());
            ps.setString(3, acc.getPassword());
            ps.setString(4, acc.getAddress());
            ps.setString(5, acc.getWard());
            ps.setString(6, acc.getDistrict());
            ps.setString(7, acc.getProvince());
            ps.setString(8, acc.getAvatar());
            ps.setInt(9, acc.getUser_id());
                    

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
