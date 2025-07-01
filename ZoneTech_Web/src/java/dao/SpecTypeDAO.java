package dao;

import dal.DBContext;
import entity.SpecType;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SpecTypeDAO extends DBContext {
    public List<SpecType> getAllSpecTypes() {
        List<SpecType> list = new ArrayList<>();
        String query = "SELECT * FROM SpecType";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SpecType st = new SpecType(
                    rs.getInt("spec_type_id"),
                    rs.getString("name"),
                    rs.getString("display_name"),
                    rs.getString("group_name"),
                    rs.getString("unit")
                );
                list.add(st);
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllSpecTypes: " + e.getMessage());
        }
        return list;
    }

    public SpecType getSpecTypeById(int id) {
        String query = "SELECT * FROM SpecType WHERE spec_type_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new SpecType(
                    rs.getInt("spec_type_id"),
                    rs.getString("name"),
                    rs.getString("display_name"),
                    rs.getString("group_name"),
                    rs.getString("unit")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getSpecTypeById: " + e.getMessage());
        }
        return null;
    }

    public boolean addSpecType(SpecType st) {
        String query = "INSERT INTO SpecType (name, display_name, group_name, unit) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, st.getName());
            ps.setString(2, st.getDisplay_name());
            ps.setString(3, st.getGroup_name());
            ps.setString(4, st.getUnit());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addSpecType: " + e.getMessage());
            return false;
        }
    }

    public boolean updateSpecType(SpecType st) {
        String query = "UPDATE SpecType SET name=?, display_name=?, group_name=?, unit=? WHERE spec_type_id=?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, st.getName());
            ps.setString(2, st.getDisplay_name());
            ps.setString(3, st.getGroup_name());
            ps.setString(4, st.getUnit());
            ps.setInt(5, st.getSpec_type_id());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateSpecType: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteSpecType(int id) {
        String query = "DELETE FROM SpecType WHERE spec_type_id=?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteSpecType: " + e.getMessage());
            return false;
        }
    }
}
