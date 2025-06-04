package dao;

import dal.DBContext;
import entity.ProductVariant;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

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
                return new ProductVariant(
                    rs.getInt("variant_id"),
                    rs.getInt("product_id"),
                    rs.getString("spec"),
                    rs.getInt("stock"),
                    rs.getDouble("price")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getVariantById: " + e.getMessage());
        }
        return null;
    }
    
    // Test method
    public static void main(String[] args) {
        ProductVariantDAO dao = new ProductVariantDAO();
        List<ProductVariant> variants = dao.getVariantsByProductId(1); // Test with product ID 1
        for (ProductVariant variant : variants) {
            System.out.println(variant.getVariantId() + ": " + variant.getSpec() + 
                    " - Price: " + variant.getPrice() + 
                    " - Stock: " + variant.getStock());
        }
    }
} 