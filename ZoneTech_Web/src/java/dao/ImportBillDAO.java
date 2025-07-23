package dao;

import entity.ImportBill;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ImportBillDAO {
    private Connection conn;

    public ImportBillDAO(Connection conn) {
        this.conn = conn;
    }

    // Thêm mới bill
    public int insertImportBill(ImportBill bill) throws SQLException {
        String sql = "INSERT INTO ImportBill (code, supplier_id, warehouse_id, created_by, created_at, updated_at, total_amount, note, status, payment_status, attachment) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, bill.getCode());
            ps.setInt(2, bill.getSupplierId());
            ps.setInt(3, bill.getWarehouseId());
            ps.setInt(4, bill.getCreatedBy());
            ps.setTimestamp(5, new Timestamp(bill.getCreatedAt().getTime()));
            ps.setTimestamp(6, new Timestamp(bill.getUpdatedAt().getTime()));
            ps.setDouble(7, bill.getTotalAmount());
            ps.setString(8, bill.getNote());
            ps.setString(9, bill.getStatus());
            ps.setString(10, bill.getPaymentStatus());
            ps.setString(11, bill.getAttachment());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1); // Trả về id vừa tạo
                }
            }
        }
        return -1;
    }

    // Lấy bill theo id
    public ImportBill getImportBillById(int id) throws SQLException {
        String sql = "SELECT * FROM ImportBill WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ImportBill bill = new ImportBill();
                    bill.setId(rs.getInt("id"));
                    bill.setCode(rs.getString("code"));
                    bill.setSupplierId(rs.getInt("supplier_id"));
                    bill.setWarehouseId(rs.getInt("warehouse_id"));
                    bill.setCreatedBy(rs.getInt("created_by"));
                    bill.setCreatedAt(rs.getTimestamp("created_at"));
                    bill.setUpdatedAt(rs.getTimestamp("updated_at"));
                    bill.setApprovedBy((Integer)rs.getObject("approved_by"));
                    bill.setApprovedAt(rs.getTimestamp("approved_at"));
                    bill.setTotalAmount(rs.getDouble("total_amount"));
                    bill.setNote(rs.getString("note"));
                    bill.setStatus(rs.getString("status"));
                    bill.setPaymentStatus(rs.getString("payment_status"));
                    bill.setAttachment(rs.getString("attachment"));
                    return bill;
                }
            }
        }
        return null;
    }

    // Lấy bill theo code
    public ImportBill getImportBillByCode(String code) throws SQLException {
        String sql = "SELECT * FROM ImportBill WHERE code = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ImportBill bill = new ImportBill();
                    bill.setId(rs.getInt("id"));
                    bill.setCode(rs.getString("code"));
                    bill.setSupplierId(rs.getInt("supplier_id"));
                    bill.setWarehouseId(rs.getInt("warehouse_id"));
                    bill.setCreatedBy(rs.getInt("created_by"));
                    bill.setCreatedAt(rs.getTimestamp("created_at"));
                    bill.setUpdatedAt(rs.getTimestamp("updated_at"));
                    bill.setApprovedBy((Integer)rs.getObject("approved_by"));
                    bill.setApprovedAt(rs.getTimestamp("approved_at"));
                    bill.setTotalAmount(rs.getDouble("total_amount"));
                    bill.setNote(rs.getString("note"));
                    bill.setStatus(rs.getString("status"));
                    bill.setPaymentStatus(rs.getString("payment_status"));
                    bill.setAttachment(rs.getString("attachment"));
                    return bill;
                }
            }
        }
        return null;
    }

    // Lấy danh sách bill
    public List<ImportBill> getAllImportBills() throws SQLException {
        List<ImportBill> list = new ArrayList<>();
        String sql = "SELECT * FROM ImportBill ORDER BY created_at DESC";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ImportBill bill = new ImportBill();
                bill.setId(rs.getInt("id"));
                bill.setCode(rs.getString("code"));
                bill.setSupplierId(rs.getInt("supplier_id"));
                bill.setWarehouseId(rs.getInt("warehouse_id"));
                bill.setCreatedBy(rs.getInt("created_by"));
                bill.setCreatedAt(rs.getTimestamp("created_at"));
                bill.setUpdatedAt(rs.getTimestamp("updated_at"));
                bill.setApprovedBy((Integer)rs.getObject("approved_by"));
                bill.setApprovedAt(rs.getTimestamp("approved_at"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setNote(rs.getString("note"));
                bill.setStatus(rs.getString("status"));
                bill.setPaymentStatus(rs.getString("payment_status"));
                bill.setAttachment(rs.getString("attachment"));
                list.add(bill);
            }
        }
        return list;
    }

    // Cập nhật trạng thái bill
    public void updateStatus(int billId, String status, Integer approvedBy, Timestamp approvedAt) throws SQLException {
        String sql = "UPDATE ImportBill SET status = ?, approved_by = ?, approved_at = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            if (approvedBy != null) {
                ps.setInt(2, approvedBy);
            } else {
                ps.setNull(2, Types.INTEGER);
            }
            ps.setTimestamp(3, approvedAt);
            ps.setInt(4, billId);
            ps.executeUpdate();
        }
    }

    // Cập nhật tổng tiền bill
    public void updateTotalAmount(int billId) throws SQLException {
        String sql = "UPDATE ImportBill SET total_amount = (SELECT ISNULL(SUM(total_price),0) FROM ImportBillDetail WHERE bill_id = ?) WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, billId);
            ps.setInt(2, billId);
            ps.executeUpdate();
        }
    }
} 