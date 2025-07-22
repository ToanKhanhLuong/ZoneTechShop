package dao;

import dal.DBContext;
import entity.PaymentMethod;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PaymentMethodDAO extends DBContext {
    public List<PaymentMethod> getAll() {
        List<PaymentMethod> list = new ArrayList<>();
        String sql = "SELECT * FROM PaymentMethod";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                PaymentMethod pm = new PaymentMethod();
                pm.setPaymentMethodId(rs.getInt("paymentMethod_id"));
                pm.setName(rs.getString("name"));
                pm.setType(rs.getString("type"));
                list.add(pm);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public static void main(String[] args) {
        PaymentMethodDAO dao = new PaymentMethodDAO();
        java.util.List<entity.PaymentMethod> list = dao.getAll();
        System.out.println("Danh sách phương thức thanh toán:");
        for (entity.PaymentMethod pm : list) {
            System.out.println("ID: " + pm.getPaymentMethodId() + ", Name: " + pm.getName() + ", Type: " + pm.getType());
        }
    }
} 