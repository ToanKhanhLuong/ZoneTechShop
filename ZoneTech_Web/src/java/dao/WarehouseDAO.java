package dao;

import dal.DBContext;
import entity.Warehouse;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WarehouseDAO extends DBContext {
    public List<Warehouse> getAllWarehouses() {
        List<Warehouse> list = new ArrayList<>();
        String sql = "SELECT warehouse_id, name, location, user_id FROM Warehouse";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Warehouse(
                    rs.getInt("warehouse_id"),
                    rs.getString("name"),
                    rs.getString("location"),
                    rs.getInt("user_id")
                ));
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllWarehouses: " + e.getMessage());
        }
        return list;
    }

    public Warehouse getWarehouseById(int id) {
        String sql = "SELECT warehouse_id, name, location, user_id FROM Warehouse WHERE warehouse_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Warehouse(
                        rs.getInt("warehouse_id"),
                        rs.getString("name"),
                        rs.getString("location"),
                        rs.getInt("user_id")
                    );
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getWarehouseById: " + e.getMessage());
        }
        return null;
    }

    public boolean addWarehouse(Warehouse warehouse) {
        String sql = "INSERT INTO Warehouse (name, location, user_id) VALUES (?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, warehouse.getName());
            ps.setString(2, warehouse.getLocation());
            ps.setInt(3, warehouse.getUserId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addWarehouse: " + e.getMessage());
            return false;
        }
    }

    public boolean updateWarehouse(Warehouse warehouse) {
        String sql = "UPDATE Warehouse SET name = ?, location = ?, user_id = ? WHERE warehouse_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, warehouse.getName());
            ps.setString(2, warehouse.getLocation());
            ps.setInt(3, warehouse.getUserId());
            ps.setInt(4, warehouse.getWarehouseId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateWarehouse: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteWarehouse(int id) {
        String sql = "DELETE FROM Warehouse WHERE warehouse_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteWarehouse: " + e.getMessage());
            return false;
        }
    }
} 