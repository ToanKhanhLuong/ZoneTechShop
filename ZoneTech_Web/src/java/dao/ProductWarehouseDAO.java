package dao;

import dal.DBContext;
import entity.Product;
import entity.ProductWarehouse;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Date;

public class ProductWarehouseDAO extends DBContext {
    public List<ProductWarehouse> getProductsByWarehouseId(int warehouseId) {
        List<ProductWarehouse> list = new ArrayList<>();
        String sql = "SELECT pw.id, pw.product_id, pw.warehouse_id, pw.quantity, p.*, " +
            "(SELECT TOP 1 ib.created_at FROM ImportBillDetail ibd " +
            "JOIN ImportBill ib ON ibd.bill_id = ib.id " +
            "WHERE ibd.product_id = pw.product_id AND ib.warehouse_id = pw.warehouse_id " +
            "ORDER BY ib.created_at DESC) AS import_date " +
            "FROM Product_Warehouse pw JOIN Product p ON pw.product_id = p.product_id WHERE pw.warehouse_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, warehouseId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setProduct_id(rs.getInt("product_id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getDouble("price"));
                p.setStock(rs.getInt("stock"));
                p.setCategory_id(rs.getInt("category_id"));
                p.setBrand_id(rs.getInt("brand_id"));
                p.setSupplier_id(rs.getInt("supplier_id"));
                p.setManufacture_date(rs.getDate("manufacture_date"));
                p.setWarranty_period(rs.getInt("warranty_period"));
                p.setOrigin(rs.getString("origin"));
                Date importDate = rs.getTimestamp("import_date");
                ProductWarehouse pw = new ProductWarehouse(
                    rs.getInt("id"),
                    rs.getInt("product_id"),
                    rs.getInt("warehouse_id"),
                    rs.getInt("quantity"),
                    p
                );
                pw.setImportDate(importDate);
                list.add(pw);
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsByWarehouseId: " + e.getMessage());
        }
        return list;
    }

    public boolean addProductToWarehouse(int productId, int warehouseId, int quantity) {
        String sql = "INSERT INTO Product_Warehouse (product_id, warehouse_id, quantity) VALUES (?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, productId);
            ps.setInt(2, warehouseId);
            ps.setInt(3, quantity);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProductToWarehouse: " + e.getMessage());
            return false;
        }
    }
} 