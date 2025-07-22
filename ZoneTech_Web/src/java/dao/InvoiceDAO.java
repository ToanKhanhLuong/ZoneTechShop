package dao;

import entity.Invoice;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import dal.DBContext;

public class InvoiceDAO extends DBContext {
    // Tạo mới hóa đơn
    public boolean createInvoice(Invoice invoice) {
        String sql = "INSERT INTO Invoice (order_id, user_id, paymentMethod_id, total_amount, status) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, invoice.getOrderId());
            ps.setInt(2, invoice.getUserId());
            ps.setInt(3, invoice.getPaymentMethodId());
            ps.setDouble(4, invoice.getTotalAmount());
            ps.setString(5, invoice.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Lấy hóa đơn theo orderId
    public Invoice getInvoiceByOrderId(int orderId) {
        String sql = "SELECT i.*, u.name as userName, pm.name as paymentMethodName FROM Invoice i " +
                     "JOIN Users u ON i.user_id = u.user_id " +
                     "LEFT JOIN PaymentMethod pm ON i.paymentMethod_id = pm.paymentMethod_id " +
                     "WHERE i.order_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Invoice invoice = new Invoice();
                    invoice.setInvoiceId(rs.getInt("invoice_id"));
                    invoice.setOrderId(rs.getInt("order_id"));
                    invoice.setUserId(rs.getInt("user_id"));
                    invoice.setUserName(rs.getString("userName"));
                    invoice.setInvoiceDate(rs.getTimestamp("invoice_date"));
                    invoice.setPaymentMethodId(rs.getInt("paymentMethod_id"));
                    invoice.setPaymentMethodName(rs.getString("paymentMethodName"));
                    invoice.setTotalAmount(rs.getDouble("total_amount"));
                    invoice.setStatus(rs.getString("status"));
                    return invoice;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Cập nhật trạng thái hóa đơn
    public boolean updateInvoiceStatus(int invoiceId, String status) {
        String sql = "UPDATE Invoice SET status = ? WHERE invoice_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, invoiceId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
} 