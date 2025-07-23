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
        String query = "SELECT supplierID, supplierName, warehouse_id, phone, email FROM Supplier";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                supplierList.add(new Supplier(
                    rs.getInt("supplierID"),
                    rs.getString("supplierName"),
                    rs.getInt("warehouse_id"),
                    rs.getString("phone"),
                    rs.getString("email")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllSuppliers: " + e.getMessage());
        }
        return supplierList;
    }
    public Supplier getSupplierById(int supplierId) {
        String query = "SELECT * FROM Supplier WHERE supplierID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, supplierId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Supplier(
                    rs.getInt("supplierID"),
                    rs.getString("supplierName"),
                    rs.getInt("warehouse_id"),
                    rs.getString("phone"),
                    rs.getString("email")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getSupplierById: " + e.getMessage());
        }
        return null;
    }

    public boolean addSupplier(Supplier supplier) {
        String query = "INSERT INTO Supplier (supplierName, warehouse_id, phone, email) VALUES (?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, supplier.getSupplierName());
            ps.setInt(2, supplier.getWarehouseId());
            ps.setString(3, supplier.getPhone());
            ps.setString(4, supplier.getEmail());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addSupplier: " + e.getMessage());
            return false;
        }
    }

    public boolean updateSupplier(Supplier supplier) {
        String query = "UPDATE Supplier SET supplierName = ?, warehouse_id = ?, phone = ?, email = ? WHERE supplierID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, supplier.getSupplierName());
            ps.setInt(2, supplier.getWarehouseId());
            ps.setString(3, supplier.getPhone());
            ps.setString(4, supplier.getEmail());
            ps.setInt(5, supplier.getSupplierID());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateSupplier: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteSupplier(int supplierId) {
        String query = "DELETE FROM Supplier WHERE supplierID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, supplierId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteSupplier: " + e.getMessage());
            return false;
        }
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