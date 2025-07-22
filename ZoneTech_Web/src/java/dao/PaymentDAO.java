package dao;

import dal.DBContext;
import entity.Payment;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class PaymentDAO extends DBContext {

        public int insert(Payment payment) {
        String sql = "INSERT INTO Payment (user_id, order_id, paymentDate, transaction_id, amount, paymentMethod_id, paymentStatus) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, payment.getUserId());
            ps.setInt(2, payment.getOrderId());
            ps.setDate(3, new java.sql.Date(System.currentTimeMillis())); // paymentDate
            ps.setString(4, payment.getTransactionId());
            ps.setDouble(5, payment.getAmount());
            ps.setInt(6, payment.getPaymentMethodId());
            ps.setString(7, payment.getPaymentStatus());
            
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1);
                    }
                }
            }
        } catch (SQLException e) {
            System.out.println("Error inserting payment: " + e.getMessage());
            e.printStackTrace();
        }
        return -1;
    }

        public boolean update(Payment payment) {
        String sql = "UPDATE Payment SET paymentStatus = ? WHERE payment_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setString(1, payment.getPaymentStatus());
            ps.setInt(2, payment.getPaymentId());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error updating payment: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

        public Optional<Payment> getByTransactionId(String transactionId) {
        String sql = "SELECT * FROM Payment WHERE transaction_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setString(1, transactionId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Payment payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setUserId(rs.getInt("user_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setAmount(rs.getDouble("amount"));
                payment.setPaymentMethodId(rs.getInt("paymentMethod_id"));
                payment.setPaymentStatus(rs.getString("paymentStatus"));
                payment.setCreatedAt(rs.getDate("paymentDate"));
                
                return Optional.of(payment);
            }
        } catch (SQLException e) {
            System.out.println("Error getting payment by transaction ID: " + e.getMessage());
            e.printStackTrace();
        }
        return Optional.empty();
    }

        public List<Payment> getByUserId(int userId) {
        String sql = "SELECT * FROM Payment WHERE user_id = ? ORDER BY paymentDate DESC";
        List<Payment> payments = new ArrayList<>();
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Payment payment = new Payment();
                payment.setPaymentId(rs.getInt("payment_id"));
                payment.setUserId(rs.getInt("user_id"));
                payment.setOrderId(rs.getInt("order_id"));
                payment.setTransactionId(rs.getString("transaction_id"));
                payment.setAmount(rs.getDouble("amount"));
                payment.setPaymentMethodId(rs.getInt("paymentMethod_id"));
                payment.setPaymentStatus(rs.getString("paymentStatus"));
                payment.setCreatedAt(rs.getDate("paymentDate"));
                
                payments.add(payment);
            }
        } catch (SQLException e) {
            System.out.println("Error getting payments by user ID: " + e.getMessage());
            e.printStackTrace();
        }
        return payments;
    }

    public static void main(String[] args) {
        PaymentDAO dao = new PaymentDAO();

        // ====== Test 1: INSERT ======
        Payment newPayment = new Payment();
        newPayment.setUserId(3);                  // Giả sử user_id = 1 tồn tại
        newPayment.setOrderId(1093);              // Giả sử order_id = 1001 tồn tại
        newPayment.setTransactionId("txn_test_" + System.currentTimeMillis()); // Tạo mã giao dịch duy nhất
        newPayment.setAmount(150000.0);           // Số tiền thanh toán
        newPayment.setPaymentMethodId(1);         // Giả sử method_id = 1 là VNPay
        newPayment.setPaymentStatus("Success");

        int paymentId = dao.insert(newPayment);
        System.out.println("👉 Inserted payment ID: " + paymentId);

        // ====== Test 2: GET BY TRANSACTION ID ======
        dao.getByTransactionId(newPayment.getTransactionId()).ifPresentOrElse(
                p -> {
                    System.out.println("✅ Retrieved Payment by TxnId:");
                    System.out.println("TxnId: " + p.getTransactionId());
                    System.out.println("    ID: " + p.getPaymentId());
                    System.out.println("    Status: " + p.getPaymentStatus());
                    System.out.println("    Amount: " + p.getAmount());
                },
                () -> System.out.println("❌ Could not find payment with transaction ID.")
        );

        // ====== Test 3: UPDATE STATUS TO SUCCESS ======
        dao.getByTransactionId(newPayment.getTransactionId()).ifPresent(p -> {
            p.setPaymentStatus("Success");
            boolean updated = dao.update(p);
            System.out.println(updated ? "✅ Payment updated to Success" : "❌ Failed to update payment");
        });

        // ====== Test 4: GET ALL PAYMENTS BY USER ID ======
        List<Payment> userPayments = dao.getByUserId(1);
        System.out.println("📄 Payments for user ID 1:");
        for (Payment p : userPayments) {
            System.out.printf("  - ID: %d, OrderID: %d, Status: %s, Amount: %.2f%n",
                    p.getPaymentId(), p.getOrderId(), p.getPaymentStatus(), p.getAmount());
        }
    }

}
