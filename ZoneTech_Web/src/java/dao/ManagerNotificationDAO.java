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
     * Lấy tất cả thông báo pending (chưa xử lý) với số điện thoại người dùng
     */
    public List<ManagerNotification> getPendingNotifications() {
        String sql = "SELECT mn.*, u.phone as user_phone " +
                    "FROM ManagerNotifications mn " +
                    "LEFT JOIN Orders o ON mn.order_id = o.order_id " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "WHERE mn.status = 'pending' " +
                    "ORDER BY mn.created_at DESC";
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
     * Lấy tất cả thông báo theo trạng thái với số điện thoại người dùng
     */
    public List<ManagerNotification> getNotificationsByStatus(String status) {
        String sql = "SELECT mn.*, u.phone as user_phone " +
                    "FROM ManagerNotifications mn " +
                    "LEFT JOIN Orders o ON mn.order_id = o.order_id " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "WHERE mn.status = ? " +
                    "ORDER BY mn.created_at DESC";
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
    public boolean resolveNotification(int notificationId, String actionNote) {
        String sql = "UPDATE ManagerNotifications SET status = 'resolved', resolved_at = ?, action_note = ? WHERE id = ?";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setTimestamp(1, new Timestamp(new Date().getTime()));
            ps.setString(2, actionNote);
            ps.setInt(3, notificationId);
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error resolving notification: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Đánh dấu thông báo đã được hủy (cancelled)
     */
    public boolean cancelNotification(int notificationId, String actionNote) {
        String sql = "UPDATE ManagerNotifications SET status = 'cancelled', resolved_at = ?, action_note = ? WHERE id = ?";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setTimestamp(1, new Timestamp(new Date().getTime()));
            ps.setString(2, actionNote);
            ps.setInt(3, notificationId);
            
            return ps.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error cancelling notification: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    

    
    /**
     * Lấy thông báo theo ID với số điện thoại người dùng
     */
    public ManagerNotification getNotificationById(int notificationId) {
        String sql = "SELECT mn.*, u.phone as user_phone " +
                    "FROM ManagerNotifications mn " +
                    "LEFT JOIN Orders o ON mn.order_id = o.order_id " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "WHERE mn.id = ?";
        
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
     * Lấy thông báo theo Order ID
     */
    public ManagerNotification getNotificationByOrderId(int orderId) {
        String sql = "SELECT mn.*, u.phone as user_phone " +
                    "FROM ManagerNotifications mn " +
                    "LEFT JOIN Orders o ON mn.order_id = o.order_id " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "WHERE mn.order_id = ? " +
                    "ORDER BY mn.created_at DESC";
        
        try (
             PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToNotification(rs);
            }
            
        } catch (SQLException e) {
            System.err.println("Error getting notification by Order ID: " + e.getMessage());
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
        
        // Lấy số điện thoại người dùng từ join với bảng account
        String userPhone = rs.getString("user_phone");
        if (userPhone != null) {
            notification.setUserPhone(userPhone);
        }
        
        Timestamp acknowledgedAt = rs.getTimestamp("acknowledged_at");
        if (acknowledgedAt != null) {
            notification.setAcknowledgedAt(acknowledgedAt);
        }
        
        Timestamp resolvedAt = rs.getTimestamp("resolved_at");
        if (resolvedAt != null) {
            notification.setResolvedAt(resolvedAt);
        }
        
        // Lấy action_note
        String actionNote = rs.getString("action_note");
        if (actionNote != null) {
            notification.setActionNote(actionNote);
        }
        
        return notification;
    }
    
    /**
     * Hàm main để test các chức năng của ManagerNotificationDAO
     */
    public static void main(String[] args) {
        ManagerNotificationDAO dao = new ManagerNotificationDAO();
        
        System.out.println("=== TESTING MANAGER NOTIFICATION DAO ===");
        
        // Test 1: Tạo thông báo mới
        System.out.println("\n1. Testing createNotification:");
        ManagerNotification testNotification = new ManagerNotification();
        testNotification.setOrderId(1180);
        testNotification.setProductId(1);
        testNotification.setProductName("Laptop Gaming ASUS ROG");
        testNotification.setRequiredQuantity(5);
        testNotification.setCurrentStock(2);
        testNotification.setNotificationType("low_stock");
        testNotification.setStatus("pending");
        testNotification.setCreatedAt(new Date());
        
        boolean created = dao.createNotification(testNotification);
        System.out.println("Notification created: " + created);
        
        // Test 2: Lấy thông báo pending
        System.out.println("\n2. Testing getPendingNotifications:");
        List<ManagerNotification> pendingNotifications = dao.getPendingNotifications();
        System.out.println("Pending notifications count: " + pendingNotifications.size());
        for (ManagerNotification notification : pendingNotifications) {
            System.out.println("- ID: " + notification.getId() + 
                             ", Product: " + notification.getProductName() + 
                             ", Status: " + notification.getStatus() +
                             ", User Phone: " + notification.getUserPhone());
        }
        
        // Test 3: Đếm số thông báo pending
        System.out.println("\n3. Testing getPendingNotificationCount:");
        int pendingCount = dao.getPendingNotificationCount();
        System.out.println("Total pending notifications: " + pendingCount);
        
        // Test 4: Lấy thông báo theo status
        System.out.println("\n4. Testing getNotificationsByStatus:");
        List<ManagerNotification> resolvedNotifications = dao.getNotificationsByStatus("resolved");
        System.out.println("Resolved notifications count: " + resolvedNotifications.size());
        
        // Test 5: Nếu có thông báo pending, test acknowledge
        if (!pendingNotifications.isEmpty()) {
            System.out.println("\n5. Testing acknowledgeNotification:");
            int firstNotificationId = pendingNotifications.get(0).getId();
            boolean acknowledged = dao.acknowledgeNotification(firstNotificationId);
            System.out.println("Notification acknowledged: " + acknowledged);
            
            // Kiểm tra lại sau khi acknowledge
            ManagerNotification updatedNotification = dao.getNotificationById(firstNotificationId);
            if (updatedNotification != null) {
                System.out.println("Updated status: " + updatedNotification.getStatus());
            }
        }
        
        // Test 6: Test resolve notification
        if (!pendingNotifications.isEmpty()) {
            System.out.println("\n6. Testing resolveNotification:");
            int secondNotificationId = pendingNotifications.size() > 1 ? 
                pendingNotifications.get(1).getId() : pendingNotifications.get(0).getId();
            String actionNote = "Đã xác nhận chờ có hàng thì đóng từ khách hàng";
            boolean resolved = dao.resolveNotification(secondNotificationId,  actionNote);
            System.out.println("Notification resolved: " + resolved);
        }
        
        // Test 7: Xóa thông báo cũ
        System.out.println("\n7. Testing deleteOldNotifications:");
        boolean deleted = dao.deleteOldNotifications();
        System.out.println("Old notifications deleted: " + deleted);
        
        System.out.println("\n=== TESTING COMPLETED ===");
    }
} 