package dao;

import dal.DBContext;
import entity.DeliveryOrder;
import entity.OrderItem;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DeliveryOrderDAO extends DBContext {

    public List<DeliveryOrder> getDeliveryOrdersByShipperId(int userId) {
        List<DeliveryOrder> list = new ArrayList<>();
        String query = "SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, u.address AS delivery_address " +
                       "FROM DeliveryOrder d " +
                       "JOIN Orders o ON d.order_id = o.order_id " +
                       "JOIN Users u ON o.user_id = u.user_id " +
                       "WHERE d.user_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DeliveryOrder deliveryOrder = new DeliveryOrder(
                        rs.getInt("deliveryOrder_id"),
                        rs.getInt("order_id"),
                        rs.getInt("user_id"),
                        rs.getDate("shippingDate"),
                        rs.getDate("estimatedDeliveryDate"),
                        rs.getString("trackingNumber"),
                        rs.getString("shippingStatus")
                    );
                    // Gán thêm thông tin khách hàng
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    list.add(deliveryOrder);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrdersByShipperId: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public DeliveryOrder getDeliveryOrderById(int deliveryOrderId) {
        String query = "SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, u.address AS delivery_address " +
                       "FROM DeliveryOrder d " +
                       "JOIN Orders o ON d.order_id = o.order_id " +
                       "JOIN Users u ON o.user_id = u.user_id " +
                       "WHERE d.deliveryOrder_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, deliveryOrderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    DeliveryOrder deliveryOrder = new DeliveryOrder(
                        rs.getInt("deliveryOrder_id"),
                        rs.getInt("order_id"),
                        rs.getInt("user_id"),
                        rs.getDate("shippingDate"),
                        rs.getDate("estimatedDeliveryDate"),
                        rs.getString("trackingNumber"),
                        rs.getString("shippingStatus")
                    );
                    // Gán thêm thông tin khách hàng
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    return deliveryOrder;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrderById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateDeliveryStatus(int deliveryOrderId, String status, String cancelReason) {
        String query = "UPDATE DeliveryOrder SET shippingStatus = ? WHERE deliveryOrder_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, status);
            ps.setInt(2, deliveryOrderId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateDeliveryStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<DeliveryOrderItemDetail> getOrderItems(int orderId) {
        List<DeliveryOrderItemDetail> items = new ArrayList<>();
        String query = "SELECT oi.*, p.name as product_name, " +
                      "c.name as category_name, " +
                      "pi.image_url, " +
                      "pv.spec as variant_spec, pv.price as variant_price, " +
                      "p.price as product_price " +
                      "FROM Order_Item oi " +
                      "JOIN Product p ON oi.product_id = p.product_id " +
                      "JOIN Category c ON p.category_id = c.category_id " +
                      "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                      "LEFT JOIN ProductVariant pv ON oi.product_id = pv.product_id " +
                      "WHERE oi.order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DeliveryOrderItemDetail detail = new DeliveryOrderItemDetail();
                    OrderItem item = new OrderItem();
                    item.setOrderItemId(rs.getInt("order_item_id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setVariantId(rs.getObject("variant_id") != null ? rs.getInt("variant_id") : null);
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    detail.setOrderItem(item);
                    detail.setProductName(rs.getString("product_name"));
                    detail.setCategoryName(rs.getString("category_name"));
                    detail.setImageUrl(rs.getString("image_url"));
                    detail.setVariantSpec(rs.getString("variant_spec"));
                    detail.setVariantPrice(rs.getObject("variant_price") != null ? rs.getDouble("variant_price") : null);
                    items.add(detail);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getOrderItems: " + e.getMessage());
            e.printStackTrace();
        }
        return items;
    }

    public double getOrderTotalAmount(int orderId) {
        String query = "SELECT SUM(oi.quantity * oi.price) as total_amount " +
                      "FROM Order_Item oi " +
                      "WHERE oi.order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("total_amount");
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getOrderTotalAmount: " + e.getMessage());
            e.printStackTrace();
        }
        return 0.0;
    }

    public List<DeliveryOrder> getDeliveryOrdersByShipperIdWithFilter(int userId, String status, String shippingDate, String customerName, String customerPhone) {
        // Map status filter từ tiếng Anh sang tiếng Việt nếu cần
        if ("shipping".equals(status)) status = "Đang giao";
        if ("completed".equals(status)) status = "Hoàn thành";
        if ("cancelled".equals(status)) status = "Đã hủy";
        List<DeliveryOrder> list = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, u.address AS delivery_address " +
                "FROM DeliveryOrder d " +
                "JOIN Orders o ON d.order_id = o.order_id " +
                "JOIN Users u ON o.user_id = u.user_id " +
                "WHERE d.user_id = ?");
        if (status != null && !status.isEmpty()) {
            query.append(" AND d.shippingStatus = ?");
        }
        if (shippingDate != null && !shippingDate.isEmpty()) {
            query.append(" AND CAST(d.shippingDate AS DATE) = ?");
        }
        if (customerName != null && !customerName.isEmpty()) {
            query.append(" AND u.name LIKE ?");
        }
        if (customerPhone != null && !customerPhone.isEmpty()) {
            query.append(" AND u.phone LIKE ?");
        }
        try (PreparedStatement ps = connection.prepareStatement(query.toString())) {
            int idx = 1;
            ps.setInt(idx++, userId);
            if (status != null && !status.isEmpty()) {
                ps.setString(idx++, status);
            }
            if (shippingDate != null && !shippingDate.isEmpty()) {
                ps.setString(idx++, shippingDate);
            }
            if (customerName != null && !customerName.isEmpty()) {
                ps.setString(idx++, "%" + customerName + "%");
            }
            if (customerPhone != null && !customerPhone.isEmpty()) {
                ps.setString(idx++, "%" + customerPhone + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DeliveryOrder deliveryOrder = new DeliveryOrder(
                        rs.getInt("deliveryOrder_id"),
                        rs.getInt("order_id"),
                        rs.getInt("user_id"),
                        rs.getDate("shippingDate"),
                        rs.getDate("estimatedDeliveryDate"),
                        rs.getString("trackingNumber"),
                        rs.getString("shippingStatus")
                    );
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    list.add(deliveryOrder);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrdersByShipperIdWithFilter: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Inner class DTO nếu chưa có
    public static class DeliveryOrderItemDetail {
        private OrderItem orderItem;
        private String productName;
        private String categoryName;
        private String imageUrl;
        private String variantSpec;
        private Double variantPrice;
        // Getters/setters
        public OrderItem getOrderItem() { return orderItem; }
        public void setOrderItem(OrderItem orderItem) { this.orderItem = orderItem; }
        public String getProductName() { return productName; }
        public void setProductName(String productName) { this.productName = productName; }
        public String getCategoryName() { return categoryName; }
        public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
        public String getImageUrl() { return imageUrl; }
        public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
        public String getVariantSpec() { return variantSpec; }
        public void setVariantSpec(String variantSpec) { this.variantSpec = variantSpec; }
        public Double getVariantPrice() { return variantPrice; }
        public void setVariantPrice(Double variantPrice) { this.variantPrice = variantPrice; }
    }

    public static void main(String[] args) {
        DeliveryOrderDAO dao = new DeliveryOrderDAO();
        
        // Test getDeliveryOrdersByShipperId
        System.out.println("=== Test getDeliveryOrdersByShipperId ===");
        List<DeliveryOrder> orders = dao.getDeliveryOrdersByShipperId(2);
        if (orders != null) {
            System.out.println("Found " + orders.size() + " orders for shipper_id = 2");
            for (DeliveryOrder order : orders) {
                System.out.println("Order ID: " + order.getDeliveryOrderId());
                System.out.println("Customer: " + order.getCustomerName());
                System.out.println("Status: " + order.getShippingStatus());
                System.out.println("------------------------");
            }
        } else {
            System.out.println("No orders found or error occurred");
        }

        // Test getDeliveryOrderById
        System.out.println("\n=== Test getDeliveryOrderById ===");
        DeliveryOrder order = dao.getDeliveryOrderById(1); // Test with order_id = 1
        if (order != null) {
            System.out.println("Order details:");
            System.out.println("Order ID: " + order.getDeliveryOrderId());
            System.out.println("Customer: " + order.getCustomerName());
            System.out.println("Phone: " + order.getCustomerPhone());
            System.out.println("Address: " + order.getDeliveryAddress());
            System.out.println("Status: " + order.getShippingStatus());
        } else {
            System.out.println("Order not found or error occurred");
        }

        // Test updateDeliveryStatus
        System.out.println("\n=== Test updateDeliveryStatus ===");
        boolean updated = dao.updateDeliveryStatus(1, "Completed", "Customer canceled the order"); // Test updating order_id = 1 to Completed
        if (updated) {
            System.out.println("Successfully updated order status to Completed");
        } else {
            System.out.println("Failed to update order status");
        }

        int testOrderId = 1; // Thay bằng orderId bạn muốn test
        List<DeliveryOrderItemDetail> items = dao.getOrderItems(testOrderId);
        System.out.println("==================Test getOrderItems for orderId = " + testOrderId);
        for (DeliveryOrderItemDetail item : items) {
            System.out.println("---");
            System.out.println("Tên sản phẩm: " + item.getProductName());
            System.out.println("Thể loại: " + item.getCategoryName());
            System.out.println("Ảnh: " + item.getImageUrl());
            System.out.println("Variant: " + item.getVariantSpec());
            System.out.println("Giá variant: " + item.getVariantPrice());
            System.out.println("Giá gốc: " + item.getOrderItem().getPrice());
            System.out.println("Số lượng: " + item.getOrderItem().getQuantity());
        }
    }
}
