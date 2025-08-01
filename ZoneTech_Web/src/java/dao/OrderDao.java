package dao;

import dal.DBContext;
import entity.Order;
import entity.OrderWithUserInfo;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class OrderDao extends DBContext {

    public int insertOrder(Order order) {
        String sql = "INSERT INTO Orders (user_id, order_date, total_price, status, discount_id, address, ward, district, province, shipcod) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        int orderId = -1;

        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            // Logging đầu vào
            System.out.println("[OrderDao] 🧾 Preparing to insert order...");
            System.out.println("[OrderDao] ▶ userId       = " + order.getUserId());
            System.out.println("[OrderDao] ▶ totalPrice   = " + order.getTotalPrice());
            System.out.println("[OrderDao] ▶ discountId  = " + order.getDiscountId());
            System.out.println("[OrderDao] ▶ address      = " + order.getAddress());
            System.out.println("[OrderDao] ▶ ward         = " + order.getWard());
            System.out.println("[OrderDao] ▶ district     = " + order.getDistrict());
            System.out.println("[OrderDao] ▶ province     = " + order.getProvince());
            System.out.println("[OrderDao] ▶ shipcod      = " + order.getShipcod());

            // Set parameters
            ps.setInt(1, order.getUserId());
            ps.setDate(2, new Date(System.currentTimeMillis()));
            ps.setDouble(3, order.getTotalPrice());
            ps.setString(4, "Pending");

            if (order.getDiscountId() != null && order.getDiscountId() > 0) {
                ps.setInt(5, order.getDiscountId());
            } else {
                ps.setNull(5, java.sql.Types.INTEGER);
            }
            ps.setString(6, order.getAddress());
            ps.setString(7, order.getWard());
            ps.setString(8, order.getDistrict());
            ps.setString(9, order.getProvince());
            if (order.getShipcod() != null) {
                ps.setDouble(10, order.getShipcod());
            } else {
                ps.setNull(10, java.sql.Types.DECIMAL);
            }

            // Execute insert
            int rowsAffected = ps.executeUpdate();
            System.out.println("[OrderDao] ✅ Rows affected: " + rowsAffected);

            // Lấy generated key (order_id)
            if (rowsAffected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                        System.out.println("[OrderDao] ✅ Created orderId = " + orderId);
                    } else {
                        System.out.println("❌ [OrderDao] Không lấy được generated key!");
                    }
                }
            } else {
                System.out.println("❌ [OrderDao] Không có hàng nào được chèn!");
            }

        } catch (SQLException e) {
            System.out.println("❌ [OrderDao] SQLException: " + e.getMessage());
            e.printStackTrace();
        }

        return orderId;
    }

    public boolean updateOrderStatus(Order order) {
        String sql = "UPDATE Orders SET status = ? WHERE order_id = ?";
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

    // Cập nhật trạng thái đơn hàng theo orderId và status
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE Orders SET status = ? WHERE order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            int rowsAffected = ps.executeUpdate();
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

//    // Test insertOrder
//    public static void main(String[] args) {
//        OrderDao dao = new OrderDao();
//        Order order = new Order();
//        order.setUserId(1); // Thay bằng userId hợp lệ trong DB
//        order.setTotalPrice(123456.78);
//        order.setPromotionId(0); // Nếu không có promotion, để 0 hoặc <0
//
//        int orderId = dao.insertOrder(order);
//        if (orderId != -1) {
//            System.out.println("✅ Insert order thành công! orderId = " + orderId);
//        } else {
//            System.out.println("❌ Insert order thất bại!");
//        }
//    }

    // Test insertOrder
    public static void main(String[] args) {
        OrderDao dao = new OrderDao();
        Order order = new Order();
        order.setUserId(1); // Thay bằng userId hợp lệ trong DB
        order.setTotalPrice(123456.78);
        order.setDiscountId(1); // Nếu không có promotion, để 0 hoặc <0

        int orderId = dao.insertOrder(order);
        if (orderId != -1) {
            System.out.println("✅ Insert order thành công! orderId = " + orderId);
            // Test insertOrderItem
            int productId = 1; // Thay bằng productId hợp lệ trong DB
            int quantity = 2;
            double price = 50000.0;
            boolean itemInserted = dao.insertOrderItem(orderId, productId, quantity, price);
            System.out.println(itemInserted ? "✅ Insert order item thành công!" : "❌ Insert order item thất bại!");
        } else {
            System.out.println("❌ Insert order thất bại!");
        }
    }

    // Lấy danh sách đơn hàng theo user_id
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE user_id = ? ORDER BY order_date DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setAddress(rs.getString("address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setShipcod(rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null);
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting orders by user ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return orders;
    }

    // Lấy đơn hàng theo order_id
    public Order getOrderById(int orderId) {
        String sql = "SELECT * FROM Orders WHERE order_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setAddress(rs.getString("address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setShipcod(rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null);
                    return order;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting order by ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null;
    }

    // Lấy danh sách đơn hàng theo trạng thái
    public List<Order> getOrdersByStatus(String status) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE status = ? ORDER BY order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting orders by status: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Đếm tổng số đơn hàng theo trạng thái
    public int getOrderCountByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM Orders WHERE status = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error counting orders by status: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Lấy toàn bộ danh sách đơn hàng
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM Orders ORDER BY order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setAddress(rs.getString("address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setShipcod(rs.getObject("shipcod") != null ? rs.getDouble("shipcod") : null);
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting all orders: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy toàn bộ danh sách đơn hàng kèm thông tin user
    public List<OrderWithUserInfo> getAllOrdersWithUserInfo() {
        List<OrderWithUserInfo> orders = new ArrayList<>();
        String sql = "SELECT o.order_id, o.user_id, o.order_date, o.total_price, o.status, o.discount_id, " +
                    "u.name as user_name, u.address as user_address, u.ward as ward, u.district as district, u.province as province, u.phone as user_phone " +
                    "FROM Orders o " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "ORDER BY o.order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderWithUserInfo order = new OrderWithUserInfo();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setUserName(rs.getString("user_name"));
                    order.setUserAddress(rs.getString("user_address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setUserPhone(rs.getString("user_phone"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting all orders with user info: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy danh sách đơn hàng kèm thông tin user theo trạng thái (không phân biệt hoa thường)
    public List<OrderWithUserInfo> getOrdersWithUserInfoByStatus(String status) {
        List<OrderWithUserInfo> orders = new ArrayList<>();
        String sql = "SELECT o.order_id, o.user_id, o.order_date, o.total_price, o.status, o.discount_id, " +
                    "o.address as order_address, o.ward as order_ward, o.district as order_district, o.province as order_province, " +
                    "u.name as user_name, u.phone as user_phone " +
                    "FROM Orders o " +
                    "LEFT JOIN Users u ON o.user_id = u.user_id " +
                    "WHERE LOWER(o.status) = LOWER(?) " +
                    "ORDER BY o.order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderWithUserInfo order = new OrderWithUserInfo();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setUserName(rs.getString("user_name"));
                    order.setUserAddress(rs.getString("order_address")); // Lấy địa chỉ từ order
                    order.setWard(rs.getString("order_ward")); // Lấy ward từ order
                    order.setDistrict(rs.getString("order_district")); // Lấy district từ order
                    order.setProvince(rs.getString("order_province")); // Lấy province từ order
                    order.setUserPhone(rs.getString("user_phone"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting orders with user info by status: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy danh sách đơn hàng ReadyToShip chưa gán shipper
    public List<OrderWithUserInfo> getReadyToShipOrdersNotAssigned() {
        List<OrderWithUserInfo> orders = new ArrayList<>();
        String sql = "SELECT o.order_id, o.user_id, o.order_date, o.total_price, o.status, o.discount_id, " +
                     "u.name as user_name, u.address as user_address, u.ward as ward, u.district as district, u.province as province, u.phone as user_phone " +
                     "FROM Orders o " +
                     "LEFT JOIN Users u ON o.user_id = u.user_id " +
                     "WHERE LOWER(o.status) = 'readytoship' " +
                     "AND NOT EXISTS (SELECT 1 FROM DeliveryOrder d WHERE d.order_id = o.order_id) " +
                     "ORDER BY o.order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderWithUserInfo order = new OrderWithUserInfo();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setUserName(rs.getString("user_name"));
                    order.setUserAddress(rs.getString("user_address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setUserPhone(rs.getString("user_phone"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting ReadyToShip orders not assigned: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy danh sách đơn hàng ReadyToShip đã gán shipper (có shipperId)
    public List<OrderWithUserInfo> getConfirmedOrdersAssigned() {
        List<OrderWithUserInfo> orders = new ArrayList<>();
        String sql = "SELECT o.order_id, o.user_id, o.order_date, o.total_price, o.status, o.discount_id, " +
                     "u.name as user_name, u.address as user_address, u.ward as ward, u.district as district, u.province as province, u.phone as user_phone, " +
                     "d.user_id as shipper_id " +
                     "FROM Orders o " +
                     "LEFT JOIN Users u ON o.user_id = u.user_id " +
                     "JOIN DeliveryOrder d ON d.order_id = o.order_id " +
                     "WHERE LOWER(o.status) = 'readytoship' " +
                     "ORDER BY o.order_date DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderWithUserInfo order = new OrderWithUserInfo();
                    order.setOrderId(rs.getInt("order_id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotalPrice(rs.getDouble("total_price"));
                    order.setStatus(rs.getString("status"));
                    order.setDiscountId(rs.getInt("discount_id"));
                    order.setUserName(rs.getString("user_name"));
                    order.setUserAddress(rs.getString("user_address"));
                    order.setWard(rs.getString("ward"));
                    order.setDistrict(rs.getString("district"));
                    order.setProvince(rs.getString("province"));
                    order.setUserPhone(rs.getString("user_phone"));
                    order.setShipperId(rs.getInt("shipper_id"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting ReadyToShip orders assigned: " + e.getMessage());
            e.printStackTrace();
        }
        return orders;
    }

    // Lấy danh sách đơn hàng theo trạng thái (Packed)
    public List<OrderWithUserInfo> getOrdersWithUserInfoPacked() {
        return getOrdersWithUserInfoByStatus("Packed");
    }
    // Lấy danh sách đơn hàng theo trạng thái (ReadyToShip)
    public List<OrderWithUserInfo> getOrdersWithUserInfoReadyToShip() {
        return getOrdersWithUserInfoByStatus("ReadyToShip");
    }

    // You can add other methods like getOrderById, updateOrder, etc. here
} 