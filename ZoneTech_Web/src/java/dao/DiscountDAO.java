package dao;

import dal.DBContext;
import entity.Discount;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DiscountDAO extends DBContext {
    
    public List<Discount> getAllDiscounts() {
        List<Discount> list = new ArrayList<>();
        String query = "SELECT * FROM Discount ORDER BY startDate DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                list.add(new Discount(
                    rs.getInt("discount_id"),
                    rs.getDate("startDate"),
                    rs.getDate("endDate"),
                    rs.getString("discountType"),
                    rs.getString("condition"),
                    rs.getDouble("amount"),
                    rs.getInt("promotion_id")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllDiscounts: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }
    
    public boolean addDiscount(Discount discount) {
        String query = "INSERT INTO [Discount] (startDate, endDate, discountType, [condition], amount, promotion_id) "
                    + "VALUES (?, ?, ?, ?, ?, ?)";
        
        try {
            // Check if promotion exists
            String checkPromotion = "SELECT COUNT(*) FROM Promotion WHERE promotion_id = ?";
            try (PreparedStatement checkPs = connection.prepareStatement(checkPromotion)) {
                checkPs.setInt(1, discount.getPromotion_id());
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next() && rs.getInt(1) == 0) {
                        System.out.println("Promotion ID " + discount.getPromotion_id() + " does not exist");
                        throw new SQLException("Promotion code does not exist");
                    }
                }
            }
            
            // Log discount information
            System.out.println("Attempting to add discount with values:");
            System.out.println("StartDate: " + discount.getStartDate());
            System.out.println("EndDate: " + discount.getEndDate());
            System.out.println("DiscountType: " + discount.getDiscountType());
            System.out.println("Condition: " + discount.getCondition());
            System.out.println("Amount: " + discount.getAmount());
            System.out.println("PromotionID: " + discount.getPromotion_id());
            
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setDate(1, new java.sql.Date(discount.getStartDate().getTime()));
                ps.setDate(2, new java.sql.Date(discount.getEndDate().getTime()));
                ps.setString(3, discount.getDiscountType());
                ps.setNString(4, discount.getCondition());
                ps.setDouble(5, discount.getAmount());
                ps.setInt(6, discount.getPromotion_id());
                
                int result = ps.executeUpdate();
                System.out.println("Insert result: " + result + " rows affected");
                return result > 0;
            }
        } catch (SQLException e) {
            System.out.println("Error in addDiscount: " + e.getMessage());
            System.out.println("SQL State: " + e.getSQLState());
            System.out.println("Error Code: " + e.getErrorCode());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateDiscount(Discount discount) {
        String query = "UPDATE Discount SET startDate=?, endDate=?, discountType=?, [condition]=?, "
                    + "amount=?, promotion_id=? WHERE discount_id=?";
        
        try {
            // Check if promotion exists
            String checkPromotion = "SELECT COUNT(*) FROM Promotion WHERE promotion_id = ?";
            try (PreparedStatement checkPs = connection.prepareStatement(checkPromotion)) {
                checkPs.setInt(1, discount.getPromotion_id());
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next() && rs.getInt(1) == 0) {
                        throw new SQLException("Promotion ID does not exist");
                    }
                }
            }
            
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setDate(1, discount.getStartDate());
                ps.setDate(2, discount.getEndDate());
                ps.setString(3, discount.getDiscountType());
                ps.setString(4, discount.getCondition());
                ps.setDouble(5, discount.getAmount());
                ps.setInt(6, discount.getPromotion_id());
                ps.setInt(7, discount.getDiscount_id());
                
                int result = ps.executeUpdate();
                return result > 0;
            }
        } catch (SQLException e) {
            System.out.println("Error in updateDiscount: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteDiscount(int discountId) {
        String query = "DELETE FROM Discount WHERE discount_id=?";
        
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
        String query = "SELECT * FROM Discount WHERE discount_id=?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, discountId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Discount(
                        rs.getInt("discount_id"),
                        rs.getDate("startDate"),
                        rs.getDate("endDate"),
                        rs.getString("discountType"),
                        rs.getString("condition"),
                        rs.getDouble("amount"),
                        rs.getInt("promotion_id")
                    );
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDiscountById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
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