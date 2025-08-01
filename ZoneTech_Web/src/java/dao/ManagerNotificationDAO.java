package dao;

import dal.DBContext;
import entity.ManagerNotification;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Date;

/**
 * DAO class để xử lý các thao tác với bảng ManagerNotifications
 */
public class ManagerNotificationDAO extends DBContext{
    
    /**
     * Tạo thông báo mới cho Manager
     */
    public boolean createNotification(ManagerNotification notification) {
        String sql = "INSERT INTO ManagerNotifications (order_id, product_id, product_name, " +
                    "required_quantity, current_stock, notification_type, status, created_at) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setInt(1, notification.getOrderId());
            ps.setInt(2, notification.getProductId());
            ps.setString(3, notification.getProductName());
            ps.setInt(4, notification.getRequiredQuantity());
            ps.setInt(5, notification.getCurrentStock());
            ps.setString(6, notification.getNotificationType());
            ps.setString(7, notification.getStatus());
            ps.setTimestamp(8, new Timestamp(notification.getCreatedAt().getTime()));
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error creating notification: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Lấy tất cả thông báo pending (chưa xử lý)
     */
    public List<ManagerNotification> getPendingNotifications() {
        String sql = "SELECT * FROM ManagerNotifications WHERE status = 'pending' ORDER BY created_at DESC";
        List<ManagerNotification> notifications = new ArrayList<>();
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                ManagerNotification notification = mapResultSetToNotification(rs);
                notifications.add(notification);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting pending notifications: " + e.getMessage());
            e.printStackTrace();
        }
        
        return notifications;
    }
    
    /**
     * Lấy tất cả thông báo theo trạng thái
     */
    public List<ManagerNotification> getNotificationsByStatus(String status) {
        String sql = "SELECT * FROM ManagerNotifications WHERE status = ? ORDER BY created_at DESC";
        List<ManagerNotification> notifications = new ArrayList<>();
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                ManagerNotification notification = mapResultSetToNotification(rs);
                notifications.add(notification);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting notifications by status: " + e.getMessage());
            e.printStackTrace();
        }
        
        return notifications;
    }
    
    /**
     * Đánh dấu thông báo đã được xem (acknowledged)
     */
    public boolean acknowledgeNotification(int notificationId) {
        String sql = "UPDATE ManagerNotifications SET status = 'acknowledged', acknowledged_at = ? WHERE id = ?";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setTimestamp(1, new Timestamp(new Date().getTime()));
            ps.setInt(2, notificationId);
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error acknowledging notification: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Đánh dấu thông báo đã được xử lý (resolved)
     */
    public boolean resolveNotification(int notificationId) {
        String sql = "UPDATE ManagerNotifications SET status = 'resolved', resolved_at = ? WHERE id = ?";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setTimestamp(1, new Timestamp(new Date().getTime()));
            ps.setInt(2, notificationId);
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error resolving notification: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Lấy thông báo theo ID
     */
    public ManagerNotification getNotificationById(int notificationId) {
        String sql = "SELECT * FROM ManagerNotifications WHERE id = ?";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setInt(1, notificationId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToNotification(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting notification by ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null;
    }
    
    /**
     * Xóa thông báo cũ (đã resolved quá 30 ngày)
     */
    public boolean deleteOldNotifications() {
        String sql = "DELETE FROM ManagerNotifications WHERE status = 'resolved' AND resolved_at < DATE_SUB(NOW(), INTERVAL 30 DAY)";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error deleting old notifications: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Đếm số thông báo pending
     */
    public int getPendingNotificationCount() {
        String sql = "SELECT COUNT(*) FROM ManagerNotifications WHERE status = 'pending'";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            System.err.println("Error counting pending notifications: " + e.getMessage());
            e.printStackTrace();
        }
        
        return 0;
    }
    
    /**
     * Map ResultSet thành ManagerNotification object
     */
    private ManagerNotification mapResultSetToNotification(ResultSet rs) throws SQLException {
        ManagerNotification notification = new ManagerNotification();
        
        notification.setId(rs.getInt("id"));
        notification.setOrderId(rs.getInt("order_id"));
        notification.setProductId(rs.getInt("product_id"));
        notification.setProductName(rs.getString("product_name"));
        notification.setRequiredQuantity(rs.getInt("required_quantity"));
        notification.setCurrentStock(rs.getInt("current_stock"));
        notification.setNotificationType(rs.getString("notification_type"));
        notification.setStatus(rs.getString("status"));
        notification.setCreatedAt(rs.getTimestamp("created_at"));
        
        Timestamp acknowledgedAt = rs.getTimestamp("acknowledged_at");
        if (acknowledgedAt != null) {
            notification.setAcknowledgedAt(acknowledgedAt);
        }
        
        Timestamp resolvedAt = rs.getTimestamp("resolved_at");
        if (resolvedAt != null) {
            notification.setResolvedAt(resolvedAt);
        }
        
        return notification;
    }
} 