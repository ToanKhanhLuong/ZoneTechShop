package dao;

import dal.DBContext;
import entity.Discount;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class DiscountDAO extends DBContext {

    public List<Discount> getAllDiscounts() {
        List<Discount> list = new ArrayList<>();
        String query = "SELECT * FROM Discounts ORDER BY created_at DESC";

        try (PreparedStatement ps = connection.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new Discount(
                        rs.getInt("discount_id"),
                        rs.getString("name"),
                        rs.getString("discount_type"),
                        rs.getDouble("discount_value"),
                        rs.getTimestamp("start_date"),
                        rs.getTimestamp("end_date"),
                        rs.getBoolean("is_active"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at")));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllDiscounts: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public boolean addDiscount(Discount discount) {
        String query = "INSERT INTO Discounts (name, discount_type, discount_value, start_date, end_date, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, discount.getName());
            ps.setString(2, discount.getDiscount_type());
            ps.setDouble(3, discount.getDiscount_value());
            ps.setTimestamp(4, discount.getStart_date());
            ps.setTimestamp(5, discount.getEnd_date());
            ps.setBoolean(6, discount.isIs_active());

            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in addDiscount: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateDiscount(Discount discount) {
        String query = "UPDATE Discounts SET name=?, discount_type=?, discount_value=?, "
                + "start_date=?, end_date=?, is_active=?, updated_at=GETDATE() "
                + "WHERE discount_id=?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, discount.getName());
            ps.setString(2, discount.getDiscount_type());
            ps.setDouble(3, discount.getDiscount_value());
            ps.setTimestamp(4, discount.getStart_date());
            ps.setTimestamp(5, discount.getEnd_date());
            ps.setBoolean(6, discount.isIs_active());
            ps.setInt(7, discount.getDiscount_id());

            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateDiscount: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteDiscount(int discountId) {
        String query = "DELETE FROM Discounts WHERE discount_id=?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, discountId);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteDiscount: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public Discount getDiscountById(int discountId) {
        String query = "SELECT * FROM Discounts WHERE discount_id=?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, discountId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Discount(
                            rs.getInt("discount_id"),
                            rs.getString("name"),
                            rs.getString("discount_type"),
                            rs.getDouble("discount_value"),
                            rs.getTimestamp("start_date"),
                            rs.getTimestamp("end_date"),
                            rs.getBoolean("is_active"),
                            rs.getTimestamp("created_at"),
                            rs.getTimestamp("updated_at"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDiscountById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public List<Discount> getActiveDiscounts() {
        List<Discount> list = new ArrayList<>();
        String query = "SELECT * FROM Discounts WHERE is_active = 1 AND GETDATE() BETWEEN start_date AND end_date ORDER BY created_at DESC";

        try (PreparedStatement ps = connection.prepareStatement(query);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new Discount(
                        rs.getInt("discount_id"),
                        rs.getString("name"),
                        rs.getString("discount_type"),
                        rs.getDouble("discount_value"),
                        rs.getTimestamp("start_date"),
                        rs.getTimestamp("end_date"),
                        rs.getBoolean("is_active"),
                        rs.getTimestamp("created_at"),
                        rs.getTimestamp("updated_at")));
            }
        } catch (SQLException e) {
            System.out.println("Error in getActiveDiscounts: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Test method
    public static void main(String[] args) {
        try {
            DiscountDAO dao = new DiscountDAO();

            // Test getAllDiscounts
            List<Discount> discounts = dao.getAllDiscounts();
            System.out.println("\nAll discounts:");
            for (Discount d : discounts) {
                System.out.println(d.toString());
            }

        } catch (Exception e) {
            System.out.println("Error in main: " + e.getMessage());
            e.printStackTrace();
        }
    }
}