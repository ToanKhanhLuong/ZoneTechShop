package dao;

import entity.ImportBillDetail;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Date;

public class ImportBillDetailDAO {
    private Connection conn;
    public ImportBillDetailDAO(Connection conn) {
        this.conn = conn;
    }

    public boolean insertImportBillDetail(ImportBillDetail detail) throws SQLException {
        String sql = "INSERT INTO ImportBillDetail (bill_id, product_id, quantity, import_price, batch_code, expired_date, note) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, detail.getBillId());
            ps.setInt(2, detail.getProductId());
            ps.setInt(3, detail.getQuantity());
            ps.setDouble(4, detail.getImportPrice());
            ps.setString(5, detail.getBatchCode());
            if (detail.getExpiredDate() != null) {
                ps.setDate(6, new Date(detail.getExpiredDate().getTime()));
            } else {
                ps.setNull(6, java.sql.Types.DATE);
            }
            ps.setString(7, detail.getNote());
            return ps.executeUpdate() > 0;
        }
    }
} 