package dao;

import dal.DBContext;
import entity.OrderItem;
import entity.Product;
import entity.ProductVariant;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class ProductStockDAO extends DBContext {
    
    public boolean reduceStockForOrder(int orderId) {
        OrderItemDao orderItemDao = new OrderItemDao();
        List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
        
        if (orderItems == null || orderItems.isEmpty()) {
            return false;
        }
        
        String updateProductSQL = "UPDATE Product SET stock = stock - ? WHERE product_id = ?";
        String updateVariantSQL = "UPDATE ProductVariant SET stock = stock - ? WHERE variant_id = ?";
        boolean success = true;
        
        try (Connection conn = getConnection();
             PreparedStatement psProduct = conn.prepareStatement(updateProductSQL);
             PreparedStatement psVariant = conn.prepareStatement(updateVariantSQL)) {
            
            for (OrderItem item : orderItems) {
                try {
                    // Trừ stock trong bảng Product
                    psProduct.setInt(1, item.getQuantity());
                    psProduct.setInt(2, item.getProductId());
                    int productUpdateResult = psProduct.executeUpdate();
                    
                    // Nếu có variant_id, trừ stock trong bảng ProductVariant
                    Integer variantId = item.getVariantId();
                    if (variantId != null && variantId > 0) {
                        psVariant.setInt(1, item.getQuantity());
                        psVariant.setInt(2, variantId);
                        int variantUpdateResult = psVariant.executeUpdate();
                        
                        if (variantUpdateResult <= 0) {
                            System.out.println("Failed to update variant stock for variant ID: " + variantId);
                            success = false;
                        }
                    }
                    
                    if (productUpdateResult <= 0) {
                        System.out.println("Failed to update product stock for product ID: " + item.getProductId());
                        success = false;
                    }
                } catch (SQLException e) {
                    System.out.println("Error updating stock for item: " + e.getMessage());
                    success = false;
                }
            }
            
            return success;
            
        } catch (SQLException e) {
            System.out.println("Error reducing stock: " + e.getMessage());
            return false;
        }
    }

    // Hàm kiểm tra stock hiện tại của sản phẩm
    private void printCurrentStock(int productId, int variantId) {
        String productSQL = "SELECT stock FROM Product WHERE product_id = ?";
        String variantSQL = "SELECT stock FROM ProductVariant WHERE variant_id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement psProduct = conn.prepareStatement(productSQL);
             PreparedStatement psVariant = conn.prepareStatement(variantSQL)) {
            
            // In stock của Product
            psProduct.setInt(1, productId);
            try (ResultSet rs = psProduct.executeQuery()) {
                if (rs.next()) {
                    System.out.println("Product ID " + productId + " current stock: " + rs.getInt("stock"));
                }
            }
            
            // In stock của ProductVariant nếu có
            if (variantId > 0) {
                psVariant.setInt(1, variantId);
                try (ResultSet rs = psVariant.executeQuery()) {
                    if (rs.next()) {
                        System.out.println("Variant ID " + variantId + " current stock: " + rs.getInt("stock"));
                    }
                }
            }
            
        } catch (SQLException e) {
            System.out.println("Error checking stock: " + e.getMessage());
        }
    }
    
    // Hàm kiểm tra stock hiện tại của sản phẩm
    public int getCurrentStock(int productId, Integer variantId) {
        String sql;
        int id;
        
        if (variantId != null && variantId > 0) {
            // Kiểm tra stock của variant
            sql = "SELECT stock FROM ProductVariant WHERE variant_id = ?";
            id = variantId;
        } else {
            // Kiểm tra stock của product
            sql = "SELECT stock FROM Product WHERE product_id = ?";
            id = productId;
        }
        
        try {
            // Kiểm tra connection trước khi sử dụng
            Connection conn = getConnection();
            if (conn == null || conn.isClosed()) {
                System.out.println("Connection is null or closed, creating new connection...");
                // Tạo lại connection nếu cần
                String user = "sa";
                String pass = "123";
                String url = "jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=ProductManagement;encrypt=true;trustServerCertificate=true;characterEncoding=UTF-8;useUnicode=true";
                conn = java.sql.DriverManager.getConnection(url, user, pass);
            }
            
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, id);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return rs.getInt("stock");
                    }
                }
            }
            
        } catch (SQLException e) {
            System.out.println("Error getting current stock: " + e.getMessage());
        }
        
        return 0; // Trả về 0 nếu không tìm thấy
    }
    
    // Hàm kiểm tra sản phẩm có đủ stock không
    public boolean isProductAvailable(int productId, Integer variantId, int requestedQuantity) {
        int currentStock = getCurrentStock(productId, variantId);
        return currentStock >= requestedQuantity;
    }
    
    public static void main(String[] args) {
        ProductStockDAO dao = new ProductStockDAO();
        
        // Test với một order_id cụ thể (thay đổi số này theo order_id thực tế trong database)
        int testOrderId = 1150; 
        
        System.out.println("=== Testing stock reduction for Order ID: " + testOrderId + " ===");
        
        // Lấy thông tin các sản phẩm trong order để in stock trước khi update
        OrderItemDao orderItemDao = new OrderItemDao();
        List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(testOrderId);
        
        if (items != null && !items.isEmpty()) {
            System.out.println("\nStock before reduction:");
            for (OrderItem item : items) {
                Integer variantId = item.getVariantId();
                dao.printCurrentStock(item.getProductId(), variantId != null ? variantId : 0);
            }
            
            // Thực hiện giảm stock
            System.out.println("\nReducing stock...");
            boolean success = dao.reduceStockForOrder(testOrderId);
            System.out.println("Stock reduction " + (success ? "successful!" : "failed!"));
            
            // In stock sau khi update
            System.out.println("\nStock after reduction:");
            for (OrderItem item : items) {
                Integer variantId = item.getVariantId();
                dao.printCurrentStock(item.getProductId(), variantId != null ? variantId : 0);
            }
        } else {
            System.out.println("No items found for Order ID: " + testOrderId);
        }
    }
} 