package dao;

import dal.DBContext;
import entity.ProductSpec;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductSpecDAO extends DBContext {
    public List<ProductSpec> getSpecsByVariantId(int variantId) {
        List<ProductSpec> list = new ArrayList<>();
        String query = "SELECT * FROM ProductSpec WHERE variant_id = ? ORDER BY display_order";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variantId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProductSpec pspec = new ProductSpec(
                    rs.getInt("spec_id"),
                    rs.getInt("variant_id"),
                    rs.getInt("spec_type_id"),
                    rs.getString("spec_value"),
                    rs.getInt("display_order")
                );
                list.add(pspec);
            }
        } catch (SQLException e) {
            System.out.println("Error in getSpecsByVariantId: " + e.getMessage());
        }
        return list;
    }

    public boolean addProductSpec(ProductSpec pspec) {
        String query = "INSERT INTO ProductSpec (variant_id, spec_type_id, spec_value, display_order) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, pspec.getVariant_id());
            ps.setInt(2, pspec.getSpec_type_id());
            ps.setString(3, pspec.getSpec_value());
            ps.setInt(4, pspec.getDisplay_order());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProductSpec: " + e.getMessage());
            return false;
        }
    }

    public boolean updateProductSpec(ProductSpec pspec) {
        String query = "UPDATE ProductSpec SET variant_id=?, spec_type_id=?, spec_value=?, display_order=? WHERE spec_id=?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, pspec.getVariant_id());
            ps.setInt(2, pspec.getSpec_type_id());
            ps.setString(3, pspec.getSpec_value());
            ps.setInt(4, pspec.getDisplay_order());
            ps.setInt(5, pspec.getSpec_id());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProductSpec: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteProductSpec(int specId) {
        String query = "DELETE FROM ProductSpec WHERE spec_id=?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, specId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteProductSpec: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteSpecsByVariantId(int variantId) {
        String query = "DELETE FROM ProductSpec WHERE variant_id=?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variantId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteSpecsByVariantId: " + e.getMessage());
            return false;
        }
    }
}
