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
        String query = "SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, d.address, d.ward, d.district, d.province, d.shipcod, d.deliveryImage, d.deliveryTitle, u.address AS delivery_address, u.ward AS user_ward, u.district AS user_district, u.province AS user_province "
                + "FROM DeliveryOrder d "
                + "JOIN Orders o ON d.order_id = o.order_id "
                + "JOIN Users u ON o.user_id = u.user_id "
                + "WHERE d.user_id = ?";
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
                            rs.getString("shippingStatus"),
                            rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null
                    );
                    // Add customer information
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    // Mapping address, ward, district, province fields of DeliveryOrder
                    deliveryOrder.setAddress(rs.getString("address"));
                    deliveryOrder.setWard(rs.getString("ward"));
                    deliveryOrder.setDistrict(rs.getString("district"));
                    deliveryOrder.setProvince(rs.getString("province"));
                    // Add delivery image
                    deliveryOrder.setDeliveryImage(rs.getString("deliveryImage"));
                    deliveryOrder.setDeliveryTitle(rs.getString("deliveryTitle"));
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
        String query = "SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, d.address, d.ward, d.district, d.province, d.shipcod, d.deliveryImage, d.deliveryTitle, u.address AS delivery_address, u.ward AS user_ward, u.district AS user_district, u.province AS user_province "
                + "FROM DeliveryOrder d "
                + "JOIN Orders o ON d.order_id = o.order_id "
                + "JOIN Users u ON o.user_id = u.user_id "
                + "WHERE d.deliveryOrder_id = ?";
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
                            rs.getString("shippingStatus"),
                            rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null
                    );
                    // Add customer information
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    // Mapping address, ward, district, province fields of DeliveryOrder
                    deliveryOrder.setAddress(rs.getString("address"));
                    deliveryOrder.setWard(rs.getString("ward"));
                    deliveryOrder.setDistrict(rs.getString("district"));
                    deliveryOrder.setProvince(rs.getString("province"));
                    // Add delivery image
                    deliveryOrder.setDeliveryImage(rs.getString("deliveryImage"));
                    deliveryOrder.setDeliveryTitle(rs.getString("deliveryTitle"));
                    return deliveryOrder;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrderById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public DeliveryOrder getDeliveryOrderByOrderId(int orderId) {
        String query = "SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, d.address, d.ward, d.district, d.province, d.shipcod, d.deliveryImage, d.deliveryTitle, u.address AS delivery_address, u.ward AS user_ward, u.district AS user_district, u.province AS user_province "
                + "FROM DeliveryOrder d "
                + "JOIN Orders o ON d.order_id = o.order_id "
                + "JOIN Users u ON o.user_id = u.user_id "
                + "WHERE d.order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    DeliveryOrder deliveryOrder = new DeliveryOrder(
                            rs.getInt("deliveryOrder_id"),
                            rs.getInt("order_id"),
                            rs.getInt("user_id"),
                            rs.getDate("shippingDate"),
                            rs.getDate("estimatedDeliveryDate"),
                            rs.getString("trackingNumber"),
                            rs.getString("shippingStatus"),
                            rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null
                    );
                    // Add customer information
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    // Mapping address, ward, district, province fields of DeliveryOrder
                    deliveryOrder.setAddress(rs.getString("address"));
                    deliveryOrder.setWard(rs.getString("ward"));
                    deliveryOrder.setDistrict(rs.getString("district"));
                    deliveryOrder.setProvince(rs.getString("province"));
                    // Add delivery image
                    deliveryOrder.setDeliveryImage(rs.getString("deliveryImage"));
                    deliveryOrder.setDeliveryTitle(rs.getString("deliveryTitle"));
                    return deliveryOrder;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrderByOrderId: " + e.getMessage());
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

    public boolean updateDeliveryStatusWithCancelReason(int deliveryOrderId, String status, String cancelReason) {
        String query = "UPDATE DeliveryOrder SET shippingStatus = ?, deliveryTitle = ? WHERE deliveryOrder_id = ?";
        System.out.println("DeliveryOrderDAO: Executing cancel query: " + query);
        System.out.println("DeliveryOrderDAO: Parameters - deliveryOrderId: " + deliveryOrderId + ", status: " + status + ", cancelReason: " + cancelReason);

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, status);
            ps.setString(2, cancelReason);
            ps.setInt(3, deliveryOrderId);
            int rowsAffected = ps.executeUpdate();
            System.out.println("DeliveryOrderDAO: Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateDeliveryStatusWithCancelReason: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean saveDeliveryImage(int deliveryOrderId, String deliveryImage) {
        String query = "UPDATE DeliveryOrder SET deliveryImage = ? WHERE deliveryOrder_id = ?";
        System.out.println("DeliveryOrderDAO: Executing query: " + query);
        System.out.println("DeliveryOrderDAO: Parameters - deliveryOrderId: " + deliveryOrderId + ", deliveryImage: " + deliveryImage);

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, deliveryImage);
            ps.setInt(2, deliveryOrderId);
            int rowsAffected = ps.executeUpdate();
            System.out.println("DeliveryOrderDAO: Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error in saveDeliveryImage: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateDeliveryStatusWithImage(int deliveryOrderId, String status, String deliveryImage) {
        String query = "UPDATE DeliveryOrder SET shippingStatus = ?, deliveryImage = ? WHERE deliveryOrder_id = ?";
        System.out.println("DeliveryOrderDAO: Executing query: " + query);
        System.out.println("DeliveryOrderDAO: Parameters - deliveryOrderId: " + deliveryOrderId + ", status: " + status + ", deliveryImage: " + deliveryImage);

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, status);
            ps.setString(2, deliveryImage);
            ps.setInt(3, deliveryOrderId);
            int rowsAffected = ps.executeUpdate();
            System.out.println("DeliveryOrderDAO: Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateDeliveryStatusWithImage: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public List<DeliveryOrderItemDetail> getOrderItems(int orderId) {
        List<DeliveryOrderItemDetail> items = new ArrayList<>();
        String query = "SELECT oi.*, p.name as product_name, c.name as category_name, " +
                "ISNULL(pi.image_url, '') as image_url, " +
                "pv.variant_id, pv.spec as variant_spec, pv.price as variant_price, p.price as product_price " +
                "FROM Order_Item oi " +
                "JOIN Product p ON oi.product_id = p.product_id " +
                "JOIN Category c ON p.category_id = c.category_id " +
                // Lấy ảnh đầu tiên nếu không có is_main
                "OUTER APPLY (SELECT TOP 1 image_url FROM ProductImage WHERE product_id = p.product_id) pi " +
                // Lấy variant đầu tiên nếu có
                "OUTER APPLY (SELECT TOP 1 * FROM ProductVariant WHERE product_id = p.product_id) pv " +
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
                    // Không có variant_id trong Order_Item
                    item.setVariantId(null);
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
        String query = "SELECT SUM(oi.quantity * oi.price) as total_amount "
                + "FROM Order_Item oi "
                + "WHERE oi.order_id = ?";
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
        // Map status filter from English to Vietnamese if needed
        if ("shipping".equals(status)) {
            status = "Shipping";
        }
        if ("completed".equals(status)) {
            status = "Completed";
        }
        if ("cancelled".equals(status)) {
            status = "Cancelled";
        }
        List<DeliveryOrder> list = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT d.*, o.user_id AS customer_id, u.name AS customer_name, u.phone AS customer_phone, d.address, d.ward, d.district, d.province, d.shipcod, d.deliveryImage, d.deliveryTitle, u.address AS delivery_address, u.ward AS user_ward, u.district AS user_district, u.province AS user_province "
                + "FROM DeliveryOrder d "
                + "JOIN Orders o ON d.order_id = o.order_id "
                + "JOIN Users u ON o.user_id = u.user_id "
                + "WHERE d.user_id = ?");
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
                            rs.getString("shippingStatus"),
                            rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null
                    );
                    deliveryOrder.setCustomerId(rs.getInt("customer_id"));
                    deliveryOrder.setCustomerName(rs.getString("customer_name"));
                    deliveryOrder.setCustomerPhone(rs.getString("customer_phone"));
                    deliveryOrder.setDeliveryAddress(rs.getString("delivery_address"));
                    // Mapping address, ward, district, province fields of DeliveryOrder
                    deliveryOrder.setAddress(rs.getString("address"));
                    deliveryOrder.setWard(rs.getString("ward"));
                    deliveryOrder.setDistrict(rs.getString("district"));
                    deliveryOrder.setProvince(rs.getString("province"));
                    // Add delivery image and title
                    deliveryOrder.setDeliveryImage(rs.getString("deliveryImage"));
                    deliveryOrder.setDeliveryTitle(rs.getString("deliveryTitle"));
                    list.add(deliveryOrder);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getDeliveryOrdersByShipperIdWithFilter: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Count unassigned confirmed orders (Confirmed, no shipper assigned)
    public int countUnassignedConfirmedOrders() {
        String sql = "SELECT COUNT(*) FROM Orders o WHERE LOWER(o.status) = 'confirmed' AND NOT EXISTS (SELECT 1 FROM DeliveryOrder d WHERE d.order_id = o.order_id)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error counting unassigned confirmed orders: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Count shipping orders (Shipping, shipper assigned)
    public int countShippingOrders() {
        String sql = "SELECT COUNT(*) FROM Orders o JOIN DeliveryOrder d ON o.order_id = d.order_id WHERE LOWER(o.status) = 'shipping' AND LOWER(d.shippingStatus) = 'shipping'";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error counting shipping orders: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Assign shipper to order (create new DeliveryOrder, keep order status as ReadyToShip)
    public boolean assignShipperToOrder(int orderId, int shipperId) {
        try {
            // Lấy thông tin địa chỉ từ đơn hàng
            dao.OrderDao orderDao = new dao.OrderDao();
            entity.Order order = orderDao.getOrderById(orderId);
            if (order == null) {
                return false;
            }
            // Insert vào DeliveryOrder với đầy đủ địa chỉ
            System.out.println("Order address: " + order.getAddress());
            System.out.println("Order ward: " + order.getWard());
            System.out.println("Order district: " + order.getDistrict());
            System.out.println("Order province: " + order.getProvince());
            String insertSql = "INSERT INTO DeliveryOrder (order_id, user_id, shippingStatus, shippingDate, address, ward, district, province, shipcod) VALUES (?, ?, 'ReadyToShip', GETDATE(), ?, ?, ?, ?, ?)";
            try (PreparedStatement ps = connection.prepareStatement(insertSql)) {
                ps.setInt(1, orderId);
                ps.setInt(2, shipperId);
                ps.setString(3, order.getAddress());
                ps.setString(4, order.getWard());
                ps.setString(5, order.getDistrict());
                ps.setString(6, order.getProvince());
                if (order.getShipcod() != null) {
                    ps.setDouble(7, order.getShipcod());
                } else {
                    ps.setNull(7, java.sql.Types.DECIMAL);
                }
                int rows = ps.executeUpdate();
                if (rows <= 0) {
                    return false;
                }
            }
            return true;
        } catch (SQLException e) {
            System.out.println("Error assigning shipper: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    // Cập nhật shippingStatus trong DeliveryOrder theo orderId
    public boolean updateShippingStatus(int orderId, String status) {
        String sql = "UPDATE DeliveryOrder SET shippingStatus = ? WHERE order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("Error updating shippingStatus: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    // Inner class DTO
    public static class DeliveryOrderItemDetail {

        private OrderItem orderItem;
        private String productName;
        private String categoryName;
        private String imageUrl;
        private String variantSpec;
        private Double variantPrice;

        // Getters/setters
        public OrderItem getOrderItem() {
            return orderItem;
        }

        public void setOrderItem(OrderItem orderItem) {
            this.orderItem = orderItem;
        }

        public String getProductName() {
            return productName;
        }

        public void setProductName(String productName) {
            this.productName = productName;
        }

        public String getCategoryName() {
            return categoryName;
        }

        public void setCategoryName(String categoryName) {
            this.categoryName = categoryName;
        }

        public String getImageUrl() {
            return imageUrl;
        }

        public void setImageUrl(String imageUrl) {
            this.imageUrl = imageUrl;
        }

        public String getVariantSpec() {
            return variantSpec;
        }

        public void setVariantSpec(String variantSpec) {
            this.variantSpec = variantSpec;
        }

        public Double getVariantPrice() {
            return variantPrice;
        }

        public void setVariantPrice(Double variantPrice) {
            this.variantPrice = variantPrice;
        }
    }

    public static void main(String[] args) {
        DeliveryOrderDAO dao = new DeliveryOrderDAO();
        int testOrderId = 1; // Thay bằng orderId thực tế trong DB
        String newStatus = "Packed";
        boolean result = dao.updateShippingStatus(testOrderId, newStatus);
        if (result) {
            System.out.println("✅ Cập nhật shippingStatus thành công cho orderId " + testOrderId + " -> " + newStatus);
        } else {
            System.out.println("❌ Cập nhật shippingStatus thất bại cho orderId " + testOrderId);
        }
    }
}
