package dao;

import dal.DBContext;
import entity.Supplier;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SupplierDAO extends DBContext {

    public List<Supplier> getAllSuppliers() {
        List<Supplier> supplierList = new ArrayList<>();
        String query = "SELECT supplierID, supplierName, warehouse_id FROM Supplier";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                supplierList.add(new Supplier(
                    rs.getInt("supplierID"),
                    rs.getString("supplierName"),
                    rs.getInt("warehouse_id")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllSuppliers: " + e.getMessage());
        }
        return supplierList;
    }

    // Test method
    public static void main(String[] args) {
        SupplierDAO dao = new SupplierDAO();
        List<Supplier> suppliers = dao.getAllSuppliers();
        for (Supplier supplier : suppliers) {
            System.out.println(supplier.getSupplierID() + ": " + supplier.getSupplierName() + 
                    " - Warehouse: " + supplier.getWarehouseId());
        }
    }
} 