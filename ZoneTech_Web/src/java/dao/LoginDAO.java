/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import com.sun.jdi.connect.spi.Connection;
import dal.DBContext;
import entity.account;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author admin
 */
public class LoginDAO extends DBContext {

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    //Login with user account
    public account login(String email, String password) {
        String query = "SELECT * \n"
                + "FROM Users\n"
                + "WHERE email = ?\n"
                + "  AND password = ?";
        try {
            ps = connection.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();
            while (rs.next()) {
                return new account(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getString(4),
                        rs.getString(5),
                        rs.getString(6),
                        rs.getInt(7));
            }
        } catch (Exception e) {
        }

        return null;
    }
    public static void main(String[] args) {
//        LoginDAO dao = new LoginDAO();
////        List<Product> list = dao.getProductByCID("1");
////
////        for (Product p : list) {
////            System.out.println(p.toString());
////        }
//        account a = dao.login("admin@example.com","123456");
//        System.out.println(a.toString());
    }
}
