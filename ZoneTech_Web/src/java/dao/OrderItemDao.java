package dao;

import dal.DBContext;
import entity.OrderItem;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrderItemDao extends DBContext {

    public boolean insertOrderItem(OrderItem orderItem) {
        String sql = "INSERT INTO Order_Item (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderItem.getOrderId());
            ps.setInt(2, orderItem.getProductId());
            ps.setInt(3, orderItem.getQuantity());
            ps.setDouble(4, orderItem.getPrice());
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("Error inserting order item: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public List<OrderItem> getOrderItemsByOrderId(int orderId) {
        List<OrderItem> orderItems = new ArrayList<>();
        String sql = "SELECT oi.*, p.name as product_name FROM Order_Item oi JOIN Product p ON oi.product_id = p.product_id WHERE oi.order_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setOrderItemId(rs.getInt("order_item_id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    item.setProductName(rs.getString("product_name"));
                    orderItems.add(item);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting order items: " + e.getMessage());
            e.printStackTrace();
        }
        
        return orderItems;
    }

    public OrderItem getOrderItemById(int orderItemId) {
        String sql = "SELECT * FROM Order_Item WHERE order_item_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderItemId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setOrderItemId(rs.getInt("order_item_id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    return item;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting order item: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null;
    }

    public boolean updateOrderItem(OrderItem orderItem) {
        String sql = "UPDATE Order_Item SET quantity = ?, price = ? WHERE order_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderItem.getQuantity());
            ps.setDouble(2, orderItem.getPrice());
            ps.setInt(3, orderItem.getOrderItemId());
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("Error updating order item: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteOrderItem(int orderItemId) {
        String sql = "DELETE FROM Order_Item WHERE order_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderItemId);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("Error deleting order item: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
} 