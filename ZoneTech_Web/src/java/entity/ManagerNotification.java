package entity;

import java.util.Date;

/**
 * Entity class cho bảng ManagerNotifications
 * Dùng để lưu trữ thông báo về sản phẩm hết hàng cho Manager
 */
public class ManagerNotification {
    private int id;
    private int orderId;
    private int productId;
    private String productName;
    private int requiredQuantity;
    private int currentStock;
    private String notificationType; // 'out_of_stock' hoặc 'low_stock'
    private String status; // 'pending', 'acknowledged', 'resolved'
    private Date createdAt;
    private Date acknowledgedAt;
    private Date resolvedAt;
    private String userPhone; // Số điện thoại của người dùng đặt hàng
    private String actionNote; // Ghi chú hành động của Manager
    
    // Constructors
    public ManagerNotification() {}
    
    public ManagerNotification(int orderId, int productId, String productName, 
                            int requiredQuantity, int currentStock, String notificationType) {
        this.orderId = orderId;
        this.productId = productId;
        this.productName = productName;
        this.requiredQuantity = requiredQuantity;
        this.currentStock = currentStock;
        this.notificationType = notificationType;
        this.status = "pending"; // Mặc định là pending
        this.createdAt = new Date();
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getOrderId() {
        return orderId;
    }
    
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }
    
    public int getProductId() {
        return productId;
    }
    
    public void setProductId(int productId) {
        this.productId = productId;
    }
    
    public String getProductName() {
        return productName;
    }
    
    public void setProductName(String productName) {
        this.productName = productName;
    }
    
    public int getRequiredQuantity() {
        return requiredQuantity;
    }
    
    public void setRequiredQuantity(int requiredQuantity) {
        this.requiredQuantity = requiredQuantity;
    }
    
    public int getCurrentStock() {
        return currentStock;
    }
    
    public void setCurrentStock(int currentStock) {
        this.currentStock = currentStock;
    }
    
    public String getNotificationType() {
        return notificationType;
    }
    
    public void setNotificationType(String notificationType) {
        this.notificationType = notificationType;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Date getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }
    
    public Date getAcknowledgedAt() {
        return acknowledgedAt;
    }
    
    public void setAcknowledgedAt(Date acknowledgedAt) {
        this.acknowledgedAt = acknowledgedAt;
    }
    
    public Date getResolvedAt() {
        return resolvedAt;
    }
    
    public void setResolvedAt(Date resolvedAt) {
        this.resolvedAt = resolvedAt;
    }
    
    public String getUserPhone() {
        return userPhone;
    }
    
    public void setUserPhone(String userPhone) {
        this.userPhone = userPhone;
    }
    
    public String getActionNote() {
        return actionNote;
    }
    
    public void setActionNote(String actionNote) {
        this.actionNote = actionNote;
    }
    
    @Override
    public String toString() {
        return "ManagerNotification{" +
                "id=" + id +
                ", orderId=" + orderId +
                ", productId=" + productId +
                ", productName='" + productName + '\'' +
                ", requiredQuantity=" + requiredQuantity +
                ", currentStock=" + currentStock +
                ", notificationType='" + notificationType + '\'' +
                ", status='" + status + '\'' +
                ", createdAt=" + createdAt +
                ", acknowledgedAt=" + acknowledgedAt +
                ", resolvedAt=" + resolvedAt +
                ", userPhone='" + userPhone + '\'' +
                ", actionNote='" + actionNote + '\'' +
                '}';
    }
} 