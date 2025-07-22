package dao;

import dal.DBContext;
import entity.ProductImage;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductImageDAO extends DBContext {
    
    public List<ProductImage> getImagesByProductId(int productId) {
        List<ProductImage> images = new ArrayList<>();
        String query = "SELECT * FROM ProductImage WHERE product_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                ProductImage image = new ProductImage(
                    rs.getInt("image_id"),
                    rs.getInt("product_id"),
                    rs.getString("image_url"),
                    rs.getBoolean("is_main")
                );
                images.add(image);
            }
        } catch (SQLException e) {
            System.out.println("Error in getImagesByProductId: " + e.getMessage());
        }
        return images;
    }
    
    public boolean addProductImage(ProductImage image) {
        String query = "INSERT INTO ProductImage (product_id, image_url, is_main) VALUES (?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, image.getProduct_id());
            ps.setString(2, image.getImage_url());
            ps.setBoolean(3, image.isIs_main());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProductImage: " + e.getMessage());
            return false;
        }
    }
    
    public boolean updateProductImage(ProductImage image) {
        String query = "UPDATE ProductImage SET product_id=?, image_url=?, is_main=? WHERE image_id=?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, image.getProduct_id());
            ps.setString(2, image.getImage_url());
            ps.setBoolean(3, image.isIs_main());
            ps.setInt(4, image.getImage_id());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProductImage: " + e.getMessage());
            return false;
        }
    }
    
    public boolean deleteProductImage(int imageId) {
        String query = "DELETE FROM ProductImage WHERE image_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, imageId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteProductImage: " + e.getMessage());
            return false;
        }
    }
    
    public ProductImage getMainImage(int productId) {
        String query = "SELECT * FROM ProductImage WHERE product_id = ? AND is_main = 1";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return new ProductImage(
                    rs.getInt("image_id"),
                    rs.getInt("product_id"),
                    rs.getString("image_url"),
                    rs.getBoolean("is_main")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getMainImage: " + e.getMessage());
        }
        return null;
    }
    
    public ProductImage getImageById(int imageId) {
        String query = "SELECT * FROM ProductImage WHERE image_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, imageId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return new ProductImage(
                    rs.getInt("image_id"),
                    rs.getInt("product_id"),
                    rs.getString("image_url"),
                    rs.getBoolean("is_main")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getImageById: " + e.getMessage());
        }
        return null;
    }

    
    // Test method
    public static void main(String[] args) {
        ProductImageDAO dao = new ProductImageDAO();
        List<ProductImage> images = dao.getImagesByProductId(1); // Test with product ID 1
        for (ProductImage image : images) {
            System.out.println(image.getImage_id() + ": " + image.getImage_url() + 
                    " - Is Main: " + image.isIs_main());
        }
    }
} 