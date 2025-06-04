package dao;

import dal.DBContext;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO extends DBContext {

    public List<Product> getAllProducts() {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.*, c.name as category_name, b.name as brand_name, s.supplierName " +
                      "FROM Product p " +
                      "LEFT JOIN Category c ON p.category_id = c.category_id " +
                      "LEFT JOIN Brand b ON p.brand_id = b.brand_id " +
                      "LEFT JOIN Supplier s ON p.supplier_id = s.supplierID";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Product product = new Product(
                    rs.getInt("product_id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("stock"),
                    rs.getInt("category_id"),
                    rs.getInt("brand_id"),
                    rs.getInt("supplier_id"),
                    rs.getDate("manufacture_date"),
                    rs.getInt("warranty_period"),
                    rs.getString("origin")
                );
                // Set additional information
                product.setCategoryName(rs.getString("category_name"));
                product.setBrandName(rs.getString("brand_name"));
                product.setSupplierName(rs.getString("supplierName"));
                
                productList.add(product);
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllProducts: " + e.getMessage());
        }
        return productList;
    }

    public boolean addProduct(Product product) {
        String query = "INSERT INTO Product (name, description, price, stock, " +
                      "category_id, brand_id, supplier_id, manufacture_date, " +
                      "warranty_period, origin) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getDescription());
            ps.setDouble(3, product.getPrice());
            ps.setInt(4, product.getStock());
            ps.setInt(5, product.getCategoryId());
            ps.setInt(6, product.getBrandId());
            ps.setInt(7, product.getSupplierId());
            ps.setDate(8, product.getManufactureDate());
            ps.setInt(9, product.getWarrantyPeriod());
            ps.setString(10, product.getOrigin());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addProduct: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteProduct(int productId) {
        try {
            connection.setAutoCommit(false);
            
            // Delete product variants first
            String deleteVariantsQuery = "DELETE FROM ProductVariant WHERE product_id = ?";
            PreparedStatement deleteVariantsPs = connection.prepareStatement(deleteVariantsQuery);
            deleteVariantsPs.setInt(1, productId);
            deleteVariantsPs.executeUpdate();
            
            // Delete product images
            String deleteImagesQuery = "DELETE FROM ProductImage WHERE product_id = ?";
            PreparedStatement deleteImagesPs = connection.prepareStatement(deleteImagesQuery);
            deleteImagesPs.setInt(1, productId);
            deleteImagesPs.executeUpdate();
            
            // Finally delete the product
            String deleteProductQuery = "DELETE FROM Product WHERE product_id = ?";
            PreparedStatement deleteProductPs = connection.prepareStatement(deleteProductQuery);
            deleteProductPs.setInt(1, productId);
            int result = deleteProductPs.executeUpdate();
            
            connection.commit();
            return result > 0;
            
        } catch (SQLException e) {
            try {
                if (connection != null) {
                    connection.rollback();
                }
            } catch (SQLException ex) {
                System.out.println("Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Error in deleteProduct: " + e.getMessage());
            return false;
        } finally {
            try {
                if (connection != null) {
                    connection.setAutoCommit(true);
                }
            } catch (SQLException e) {
                System.out.println("Error resetting auto-commit: " + e.getMessage());
            }
        }
    }

    public boolean updateProduct(Product product) {
        String query = "UPDATE Product SET name=?, description=?, price=?, stock=?, " +
                      "category_id=?, brand_id=?, supplier_id=?, manufacture_date=?, " +
                      "warranty_period=?, origin=? WHERE product_id=?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, product.getName());
            ps.setString(2, product.getDescription());
            ps.setDouble(3, product.getPrice());
            ps.setInt(4, product.getStock());
            ps.setInt(5, product.getCategoryId());
            ps.setInt(6, product.getBrandId());
            ps.setInt(7, product.getSupplierId());
            ps.setDate(8, product.getManufactureDate());
            ps.setInt(9, product.getWarrantyPeriod());
            ps.setString(10, product.getOrigin());
            ps.setInt(11, product.getProductId());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProduct: " + e.getMessage());
            return false;
        }
    }

    public Product getProductById(int productId) {
        String query = "SELECT * FROM Product WHERE product_id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return new Product(
                    rs.getInt("product_id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getInt("stock"),
                    rs.getInt("category_id"),
                    rs.getInt("brand_id"),
                    rs.getInt("supplier_id"),
                    rs.getDate("manufacture_date"),
                    rs.getInt("warranty_period"),
                    rs.getString("origin")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductById: " + e.getMessage());
        }
        return null;
    }

    public boolean addProductWithImagesAndVariants(Product product, List<ProductImage> images, List<ProductVariant> variants) {
        try {
            connection.setAutoCommit(false);
            
            // Add product first
            String productQuery = "INSERT INTO Product (name, description, price, stock, " +
                          "category_id, brand_id, supplier_id, manufacture_date, " +
                          "warranty_period, origin) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement productPs = connection.prepareStatement(productQuery, PreparedStatement.RETURN_GENERATED_KEYS);
            productPs.setString(1, product.getName());
            productPs.setString(2, product.getDescription());
            productPs.setDouble(3, product.getPrice());
            productPs.setInt(4, product.getStock());
            productPs.setInt(5, product.getCategoryId());
            productPs.setInt(6, product.getBrandId());
            productPs.setInt(7, product.getSupplierId());
            productPs.setDate(8, product.getManufactureDate());
            productPs.setInt(9, product.getWarrantyPeriod());
            productPs.setString(10, product.getOrigin());
            
            int affectedRows = productPs.executeUpdate();
            
            if (affectedRows == 0) {
                connection.rollback();
                return false;
            }
            
            ResultSet generatedKeys = productPs.getGeneratedKeys();
            int productId;
            if (generatedKeys.next()) {
                productId = generatedKeys.getInt(1);
            } else {
                connection.rollback();
                return false;
            }
            
            // Add images
            if (images != null && !images.isEmpty()) {
                String imageQuery = "INSERT INTO ProductImage (product_id, image_url, is_main) VALUES (?, ?, ?)";
                PreparedStatement imagePs = connection.prepareStatement(imageQuery);
                
                for (ProductImage image : images) {
                    imagePs.setInt(1, productId);
                    imagePs.setString(2, image.getImageUrl());
                    imagePs.setBoolean(3, image.isIsMain());
                    imagePs.addBatch();
                }
                imagePs.executeBatch();
            }
            
            // Add variants
            if (variants != null && !variants.isEmpty()) {
                String variantQuery = "INSERT INTO ProductVariant (product_id, spec, stock, price) VALUES (?, ?, ?, ?)";
                PreparedStatement variantPs = connection.prepareStatement(variantQuery);
                
                for (ProductVariant variant : variants) {
                    variantPs.setInt(1, productId);
                    variantPs.setString(2, variant.getSpec());
                    variantPs.setInt(3, variant.getStock());
                    variantPs.setDouble(4, variant.getPrice());
                    variantPs.addBatch();
                }
                variantPs.executeBatch();
            }
            
            connection.commit();
            return true;
            
        } catch (SQLException e) {
            try {
                if (connection != null) {
                    connection.rollback();
                }
            } catch (SQLException ex) {
                System.out.println("Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Error in addProductWithImagesAndVariants: " + e.getMessage());
            return false;
        } finally {
            try {
                if (connection != null) {
                    connection.setAutoCommit(true);
                }
            } catch (SQLException e) {
                System.out.println("Error resetting auto-commit: " + e.getMessage());
            }
        }
    }
    
    public Product getProductWithImagesAndVariants(int productId) {
        Product product = getProductById(productId);
        if (product != null) {
            try {
                // Get images
                String imageQuery = "SELECT * FROM ProductImage WHERE product_id = ?";
                PreparedStatement imagePs = connection.prepareStatement(imageQuery);
                imagePs.setInt(1, productId);
                ResultSet imageRs = imagePs.executeQuery();
                
                List<ProductImage> images = new ArrayList<>();
                while (imageRs.next()) {
                    ProductImage image = new ProductImage(
                        imageRs.getInt("image_id"),
                        productId,
                        imageRs.getString("image_url"),
                        imageRs.getBoolean("is_main")
                    );
                    images.add(image);
                }
                
                // Get variants
                String variantQuery = "SELECT * FROM ProductVariant WHERE product_id = ?";
                PreparedStatement variantPs = connection.prepareStatement(variantQuery);
                variantPs.setInt(1, productId);
                ResultSet variantRs = variantPs.executeQuery();
                
                List<ProductVariant> variants = new ArrayList<>();
                while (variantRs.next()) {
                    ProductVariant variant = new ProductVariant(
                        variantRs.getInt("variant_id"),
                        productId,
                        variantRs.getString("spec"),
                        variantRs.getInt("stock"),
                        variantRs.getDouble("price")
                    );
                    variants.add(variant);
                }
                
                // Set the lists to the product object
                // Note: You'll need to add these fields and methods to the Product class
                product.setImages(images);
                product.setVariants(variants);
                
            } catch (SQLException e) {
                System.out.println("Error in getProductWithImagesAndVariants: " + e.getMessage());
            }
        }
        return product;
    }

    public boolean updateProductWithImagesAndVariants(Product product, List<ProductImage> images, List<ProductVariant> variants) {
        try {
            connection.setAutoCommit(false);
            
            // Update product first
            String productQuery = "UPDATE Product SET name=?, description=?, price=?, stock=?, " +
                          "category_id=?, brand_id=?, supplier_id=?, manufacture_date=?, " +
                          "warranty_period=?, origin=? WHERE product_id=?";
            
            PreparedStatement productPs = connection.prepareStatement(productQuery);
            productPs.setString(1, product.getName());
            productPs.setString(2, product.getDescription());
            productPs.setDouble(3, product.getPrice());
            productPs.setInt(4, product.getStock());
            productPs.setInt(5, product.getCategoryId());
            productPs.setInt(6, product.getBrandId());
            productPs.setInt(7, product.getSupplierId());
            productPs.setDate(8, product.getManufactureDate());
            productPs.setInt(9, product.getWarrantyPeriod());
            productPs.setString(10, product.getOrigin());
            productPs.setInt(11, product.getProductId());
            
            int affectedRows = productPs.executeUpdate();
            if (affectedRows == 0) {
                connection.rollback();
                return false;
            }
            
            // Delete all existing variants
            String deleteVariantsQuery = "DELETE FROM ProductVariant WHERE product_id = ?";
            PreparedStatement deleteVariantsPs = connection.prepareStatement(deleteVariantsQuery);
            deleteVariantsPs.setInt(1, product.getProductId());
            deleteVariantsPs.executeUpdate();
            
            // Delete all existing images
            String deleteImagesQuery = "DELETE FROM ProductImage WHERE product_id = ?";
            PreparedStatement deleteImagesPs = connection.prepareStatement(deleteImagesQuery);
            deleteImagesPs.setInt(1, product.getProductId());
            deleteImagesPs.executeUpdate();
            
            // Add new images
            if (images != null && !images.isEmpty()) {
                String imageQuery = "INSERT INTO ProductImage (product_id, image_url, is_main) VALUES (?, ?, ?)";
                PreparedStatement imagePs = connection.prepareStatement(imageQuery);
                
                for (ProductImage image : images) {
                    imagePs.setInt(1, product.getProductId());
                    imagePs.setString(2, image.getImageUrl());
                    imagePs.setBoolean(3, image.isIsMain());
                    imagePs.addBatch();
                }
                imagePs.executeBatch();
            }
            
            // Add new variants
            if (variants != null && !variants.isEmpty()) {
                String variantQuery = "INSERT INTO ProductVariant (product_id, spec, stock, price) VALUES (?, ?, ?, ?)";
                PreparedStatement variantPs = connection.prepareStatement(variantQuery);
                
                for (ProductVariant variant : variants) {
                    variantPs.setInt(1, product.getProductId());
                    variantPs.setString(2, variant.getSpec());
                    variantPs.setInt(3, variant.getStock());
                    variantPs.setDouble(4, variant.getPrice());
                    variantPs.addBatch();
                }
                variantPs.executeBatch();
            }
            
            connection.commit();
            return true;
            
        } catch (SQLException e) {
            try {
                if (connection != null) {
                    connection.rollback();
                }
            } catch (SQLException ex) {
                System.out.println("Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Error in updateProductWithImagesAndVariants: " + e.getMessage());
            return false;
        } finally {
            try {
                if (connection != null) {
                    connection.setAutoCommit(true);
                }
            } catch (SQLException e) {
                System.out.println("Error resetting auto-commit: " + e.getMessage());
            }
        }
    }

    // Test method
    public static void main(String[] args) {
        ProductDAO dao = new ProductDAO();
        List<Product> products = dao.getAllProducts();
        for (Product product : products) {
            System.out.println(product.getProductId() + ": " + product.getName() + 
                    " - Price: " + product.getPrice() + 
                    " - Stock: " + product.getStock());
        }
    }
} 