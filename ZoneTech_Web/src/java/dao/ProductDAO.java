package dao;

import dal.DBContext;
import entity.Brand;
import entity.Category;
import entity.Product;
import entity.ProductImage;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO extends DBContext {

    // Method to get a list of products by category ID
    public List<Product> getProductsByCategoryId(int categoryId) {
        List<Product> productList = new ArrayList<>();
        // SQL query to join Product, Category, Brand, and ProductImage (main image)
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                       "c.category_id, c.name AS category_name, " +
                       "b.brand_id, b.name AS brand_name, " +
                       "pi.image_url " +
                       "FROM Product p " +
                       "JOIN Category c ON p.category_id = c.category_id " +
                       "JOIN Brand b ON p.brand_id = b.brand_id " +
                       "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                       "WHERE p.category_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, categoryId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Category category = new Category(rs.getInt("category_id"), rs.getString("category_name"));
                    Brand brand = new Brand(rs.getInt("brand_id"), rs.getString("brand_name"), null);
                    ProductImage mainImage = new ProductImage(0, rs.getInt("product_id"), rs.getString("image_url"), true);

                    Product product = new Product(
                        rs.getInt("product_id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock"),
                        category.getCategory_id(),
                        brand.getBrand_id(),
                        null, // manufacture_date
                        null, // warranty_period
                        null, // origin
                        category, // category object
                        brand, // brand object
                        mainImage // main image object
                        // Note: ProductVariants and Feedbacks are not included in this initial query
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsByCategoryId: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    // Method to get top 5 newest products
    public List<Product> getTop5NewestProducts() {
        List<Product> productList = new ArrayList<>();
        // SQL query to join Product, Category, Brand, and ProductImage (main image)
        String query = "SELECT TOP 5 p.product_id, p.name, p.description, p.price, p.stock, " +
                       "c.category_id, c.name AS category_name, " +
                       "b.brand_id, b.name AS brand_name, " +
                       "pi.image_url " +
                       "FROM Product p " +
                       "JOIN Category c ON p.category_id = c.category_id " +
                       "JOIN Brand b ON p.brand_id = b.brand_id " +
                       "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                       "ORDER BY p.product_id DESC";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Category category = new Category(rs.getInt("category_id"), rs.getString("category_name"));
                    Brand brand = new Brand(rs.getInt("brand_id"), rs.getString("brand_name"), null);
                    ProductImage mainImage = new ProductImage(0, rs.getInt("product_id"), rs.getString("image_url"), true);

                    Product product = new Product(
                        rs.getInt("product_id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock"),
                        category.getCategory_id(),
                        brand.getBrand_id(),
                        null, // manufacture_date
                        null, // warranty_period
                        null, // origin
                        category, // category object
                        brand, // brand object
                        mainImage // main image object
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getTop5NewestProducts: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    // Method to get a single product by ID with all its details
    public Product getProductById(int productId) {
        // SQL query to join Product, Category, Brand, and all ProductImages
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                       "c.category_id, c.name AS category_name, " +
                       "b.brand_id, b.name AS brand_name, " +
                       "pi.image_id, pi.image_url, pi.is_main " +
                       "FROM Product p " +
                       "JOIN Category c ON p.category_id = c.category_id " +
                       "JOIN Brand b ON p.brand_id = b.brand_id " +
                       "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id " +
                       "WHERE p.product_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                Product product = null;
                List<ProductImage> images = new ArrayList<>();
                
                while (rs.next()) {
                    if (product == null) {
                        Category category = new Category(rs.getInt("category_id"), rs.getString("category_name"));
                        Brand brand = new Brand(rs.getInt("brand_id"), rs.getString("brand_name"), null);
                        
                        product = new Product(
                            rs.getInt("product_id"),
                            rs.getString("name"),
                            rs.getString("description"),
                            rs.getDouble("price"),
                            rs.getInt("stock"),
                            category.getCategory_id(),
                            brand.getBrand_id(),
                            null, // manufacture_date
                            null, // warranty_period
                            null, // origin
                            category, // category object
                            brand, // brand object
                            null // main image will be set after processing all images
                        );
                    }
                    
                    // Add image to the list
                    if (rs.getString("image_url") != null) {
                        ProductImage image = new ProductImage(
                            rs.getInt("image_id"),
                            rs.getInt("product_id"),
                            rs.getString("image_url"),
                            rs.getBoolean("is_main")
                        );
                        images.add(image);
                        
                        // If this is the main image, set it in the product
                        if (image.isIs_main()) {
                            product.setMainImage(image);
                        }
                    }
                }
                
                if (product != null) {
                    product.setImages(images);
                }
                
                return product;
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductById: " + e.getMessage());
            e.printStackTrace();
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