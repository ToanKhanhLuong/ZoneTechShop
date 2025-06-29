package dao;

import dal.DBContext;
import entity.Order;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Date;

public class OrderDao extends DBContext {

    public int insertOrder(Order order) {
        String sql = "INSERT INTO Orders (user_id, order_date, total_price, status, promotion_id) VALUES (?, ?, ?, ?, ?)";
        int orderId = -1;

        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, order.getUserId());
            ps.setDate(2, new Date(System.currentTimeMillis())); // Set current date as orderDate
            ps.setDouble(3, order.getTotalPrice());
            ps.setString(4, "Pending"); // Default status
            
            // Handle nullable PromotionId
            if (order.getPromotionId() > 0) {
                ps.setInt(5, order.getPromotionId());
            } else {
                ps.setNull(5, java.sql.Types.INTEGER);
            }

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            System.out.println("Error inserting order: " + e.getMessage());
            e.printStackTrace();
        }
        return orderId;
    }

    public boolean updateOrderStatus(Order order) {
        String sql = "UPDATE [Orders] SET status = ? WHERE order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, order.getStatus());
            ps.setInt(2, order.getOrderId());
            System.out.println("Updating order_id: " + order.getOrderId() + " to status: " + order.getStatus());
            int rowsAffected = ps.executeUpdate();
            System.out.println("Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error updating order status: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    // Sửa lại: Lưu chi tiết sản phẩm vào Order_Item (không có variant_id)
    public boolean insertOrderItem(int orderId, int productId, int quantity, double price) {
        String sql = "INSERT INTO Order_Item (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, productId);
            ps.setInt(3, quantity);
            ps.setDouble(4, price);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("Error inserting order item: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

  

    // Standalone test for updateOrderStatus
    public static void main(String[] args) {
        OrderDao dao = new OrderDao();
        Order order = new Order();
        order.setOrderId(51); // 👉 Change this to a real orderId in your DB
        order.setStatus("Completed"); // 👉 Change this to the status you want to test
        boolean result = dao.updateOrderStatus(order);
        if (result) {
            System.out.println("✅ Order status updated successfully!");
        } else {
            System.out.println("❌ Failed to update order status.");
        }
    }

    // You can add other methods like getOrderById, updateOrder, etc. here
} 