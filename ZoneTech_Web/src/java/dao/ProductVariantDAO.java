package dao;

import dal.DBContext;
import entity.ProductVariant;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import dao.ProductSpecDAO;
import entity.ProductSpec;

public class ProductVariantDAO extends DBContext {
    
    public List<ProductVariant> getVariantsByProductId(int productId) {
        List<ProductVariant> variants = new ArrayList<>();
        String query = "SELECT * FROM ProductVariant WHERE product_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                ProductVariant variant = new ProductVariant(
                    rs.getInt("variant_id"),
                    rs.getInt("product_id"),
                    rs.getString("spec"),
                    rs.getInt("stock"),
                    rs.getDouble("price")
                );
                variants.add(variant);
            }
        } catch (SQLException e) {
            System.out.println("Error in getVariantsByProductId: " + e.getMessage());
        }
        return variants;
    }
    
    public boolean addProductVariant(ProductVariant variant) {
        String query = "INSERT INTO ProductVariant (product_id, spec, stock, price) VALUES (?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variant.getProductId());
            ps.setString(2, variant.getSpec());
            ps.setInt(3, variant.getStock());
            ps.setDouble(4, variant.getPrice());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProductVariant: " + e.getMessage());
            return false;
        }
    }
    
    public boolean updateProductVariant(ProductVariant variant) {
        String query = "UPDATE ProductVariant SET product_id=?, spec=?, stock=?, price=? WHERE variant_id=?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variant.getProductId());
            ps.setString(2, variant.getSpec());
            ps.setInt(3, variant.getStock());
            ps.setDouble(4, variant.getPrice());
            ps.setInt(5, variant.getVariantId());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProductVariant: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteProductVariant(int variantId) {
        String query = "DELETE FROM ProductVariant WHERE variant_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variantId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteProductVariant: " + e.getMessage());
            return false;
        }
    }
    
    public ProductVariant getVariantById(int variantId) {
        String query = "SELECT * FROM ProductVariant WHERE variant_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, variantId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                ProductVariant variant = new ProductVariant(
                    rs.getInt("variant_id"),
                    rs.getInt("product_id"),
                    rs.getString("spec"),
                    rs.getInt("stock"),
                    rs.getDouble("price")
                );
                ProductSpecDAO specDAO = new ProductSpecDAO();
                List<ProductSpec> specs = specDAO.getSpecsByVariantId(variant.getVariantId());
                variant.setSpecs(specs);
                return variant;
            }
        } catch (SQLException e) {
            System.out.println("Error in getVariantById: " + e.getMessage());
        }
        return null;
    }
    
    // Test method
    public static void main(String[] args) {
        ProductVariantDAO dao = new ProductVariantDAO();
        int testVariantId = 1; // Thay bằng variantId phù hợp với DB của bạn
        ProductVariant variant = dao.getVariantById(testVariantId);
        if (variant != null) {
            System.out.println("VariantId: " + variant.getVariantId()
                + ", ProductId: " + variant.getProductId()
                + ", Spec: " + variant.getSpec()
                + ", Stock: " + variant.getStock()
                + ", Price: " + variant.getPrice());
            if (variant.getSpecs() != null) {
                System.out.println("Specs:");
                for (entity.ProductSpec spec : variant.getSpecs()) {
                    System.out.println("  SpecId: " + spec.getSpecId()
                        + ", SpecTypeId: " + spec.getSpecTypeId()
                        + ", DisplayName: " + spec.getDisplayName()
                        + ", GroupName: " + spec.getGroupName()
                        + ", SpecValue: " + spec.getSpecValue()
                        + ", Unit: " + spec.getUnit()
                        + ", DisplayOrder: " + spec.getDisplayOrder());
                }
            }
        } else {
            System.out.println("No variant found with id " + testVariantId);
        }
    }
} 