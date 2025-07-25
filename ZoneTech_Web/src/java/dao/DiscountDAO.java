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

    // Test methods
    public static void main(String[] args) {
        try {
            DiscountDAO dao = new DiscountDAO();
            
            // Test 1: Test getDiscountById với ID hợp lệ
            System.out.println("\n=== Test 1: Get Discount with valid ID ===");
            Discount discount1 = dao.getDiscountById(1); // Thay số 1 bằng ID thực tế trong DB của bạn
            if (discount1 != null) {
                System.out.println("✓ Found discount:");
                System.out.println("  - ID: " + discount1.getDiscount_id());
                System.out.println("  - Name: " + discount1.getName());
                System.out.println("  - Type: " + discount1.getDiscount_type());
                System.out.println("  - Value: " + discount1.getDiscount_value());
                System.out.println("  - Active: " + discount1.isIs_active());
                System.out.println("  - Start Date: " + discount1.getStart_date());
                System.out.println("  - End Date: " + discount1.getEnd_date());
            } else {
                System.out.println("✗ Test 1 failed: No discount found with ID 1");
            }

            // Test 2: Test getDiscountById với ID không tồn tại
            System.out.println("\n=== Test 2: Get Discount with invalid ID ===");
            Discount discount2 = dao.getDiscountById(-1);
            if (discount2 == null) {
                System.out.println("✓ Test passed: Correctly returned null for invalid ID");
            } else {
                System.out.println("✗ Test 2 failed: Should return null for invalid ID");
            }

            // Test 3: Test getDiscountById với ID = 0
            System.out.println("\n=== Test 3: Get Discount with ID = 0 ===");
            Discount discount3 = dao.getDiscountById(0);
            if (discount3 == null) {
                System.out.println("✓ Test passed: Correctly returned null for ID = 0");
            } else {
                System.out.println("✗ Test 3 failed: Should return null for ID = 0");
            }

            // Test 4: Test getActiveDiscounts
            System.out.println("\n=== Test 4: Get All Active Discounts ===");
            List<Discount> activeDiscounts = dao.getActiveDiscounts();
            if (activeDiscounts != null) {
                System.out.println("✓ Found " + activeDiscounts.size() + " active discounts");
                for (Discount d : activeDiscounts) {
                    System.out.println("\nDiscount Details:");
                    System.out.println("  - ID: " + d.getDiscount_id());
                    System.out.println("  - Name: " + d.getName());
                    System.out.println("  - Type: " + d.getDiscount_type());
                    System.out.println("  - Value: " + d.getDiscount_value());
                    System.out.println("  - Active: " + d.isIs_active());
                    System.out.println("  - Start Date: " + d.getStart_date());
                    System.out.println("  - End Date: " + d.getEnd_date());
                }
            } else {
                System.out.println("✗ Test 4 failed: getActiveDiscounts returned null");
            }

        } catch (Exception e) {
            System.out.println("\n✗ Test failed with exception: " + e.getMessage());
            e.printStackTrace();
        }
    }
}