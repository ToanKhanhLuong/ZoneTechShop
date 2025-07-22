package dao;

import entity.ProductSpec;
import dal.DBContext;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductSpecDAO extends DBContext {

    public List<ProductSpec> getSpecsByVariantId(int variantId) {
        List<ProductSpec> specs = new ArrayList<>();
        String sql = "SELECT ps.spec_id, ps.spec_type_id, ps.spec_value, ps.display_order, st.display_name, st.group_name, st.unit "
                + "FROM ProductSpec ps "
                + "JOIN SpecType st ON ps.spec_type_id = st.spec_type_id "
                + "WHERE ps.variant_id = ? "
                + "ORDER BY ps.display_order ASC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProductSpec spec = new ProductSpec();
                    spec.setSpecId(rs.getInt("spec_id"));
                    spec.setSpecTypeId(rs.getInt("spec_type_id"));
                    spec.setSpecValue(rs.getString("spec_value"));
                    spec.setDisplayOrder(rs.getInt("display_order"));
                    spec.setDisplayName(rs.getString("display_name"));
                    spec.setGroupName(rs.getString("group_name"));
                    spec.setUnit(rs.getString("unit"));
                    specs.add(spec);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getSpecsByVariantId: " + e.getMessage());
        }
        return specs;
    }
    public boolean addProductSpec(ProductSpec pspec) {
        String query = "INSERT INTO ProductSpec (variant_id, spec_type_id, spec_value, display_order) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, pspec.getVariantId());
            ps.setInt(2, pspec.getSpecTypeId());
            ps.setString(3, pspec.getSpecValue());
            ps.setInt(4, pspec.getDisplayOrder());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProductSpec: " + e.getMessage());
            return false;
        }
    }


    public boolean insertProductSpec(ProductSpec spec, int variantId) {
        String sql = "INSERT INTO ProductSpec (variant_id, spec_type_id, spec_value, display_order) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            ps.setInt(2, spec.getSpecTypeId());
            ps.setString(3, spec.getSpecValue());
            ps.setInt(4, spec.getDisplayOrder());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in insertProductSpec: " + e.getMessage());
            return false;
        }
    }

    public boolean updateProductSpec(ProductSpec spec) {
        String sql = "UPDATE ProductSpec SET spec_type_id=?, spec_value=?, display_order=? WHERE spec_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, spec.getSpecTypeId());
            ps.setString(2, spec.getSpecValue());
            ps.setInt(3, spec.getDisplayOrder());
            ps.setInt(4, spec.getSpecId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProductSpec: " + e.getMessage());
            return false;
        }
    }

    public boolean insertSpecsByVariantId(int variantId, List<ProductSpec> specs) {
        String sql = "INSERT INTO ProductSpec (variant_id, spec_type_id, spec_value, display_order) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            for (ProductSpec spec : specs) {
                ps.setInt(1, variantId);
                ps.setInt(2, spec.getSpecTypeId());
                ps.setString(3, spec.getSpecValue());
                ps.setInt(4, spec.getDisplayOrder());
                ps.addBatch();
            }
            ps.executeBatch();
            return true;
        } catch (SQLException e) {
            System.out.println("Error in insertSpecsByVariantId: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteByVariantId(int variantId) {
        String sql = "DELETE FROM ProductSpec WHERE variant_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, variantId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteByVariantId: " + e.getMessage());
            return false;
        }
    }

    public static void main(String[] args) {
        ProductSpecDAO dao = new ProductSpecDAO();
        int testVariantId = 1; // Thay bằng variantId phù hợp với DB của bạn
        List<ProductSpec> specs = dao.getSpecsByVariantId(testVariantId);
        for (ProductSpec spec : specs) {
            System.out.println("SpecId: " + spec.getSpecId()
                + ", SpecTypeId: " + spec.getSpecTypeId()
                + ", DisplayName: " + spec.getDisplayName()
                + ", GroupName: " + spec.getGroupName()
                + ", SpecValue: " + spec.getSpecValue()
                + ", Unit: " + spec.getUnit()
                + ", DisplayOrder: " + spec.getDisplayOrder());
        }
    }
}
