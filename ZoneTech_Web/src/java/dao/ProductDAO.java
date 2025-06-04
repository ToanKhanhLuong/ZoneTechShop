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

    // You can add methods here later to get ProductVariants and Feedbacks for a specific product

    public static void main(String[] args) {
        // Example usage:
        ProductDAO dao = new ProductDAO();
        List<Product> pcGamingProducts = dao.getProductsByCategoryId(1);

        if (pcGamingProducts.isEmpty()) {
            System.out.println("No PC Gaming products found.");
        } else {
            System.out.println("PC Gaming Products:");
            for (Product product : pcGamingProducts) {
                System.out.println("Product ID: " + product.getProduct_id());
                System.out.println("Name: " + product.getName());
                System.out.println("Price: " + product.getPrice());
                System.out.println("Category: " + product.getCategory().getName());
                System.out.println("Brand: " + product.getBrand().getName());
                if (product.getMainImage() != null) {
                    System.out.println("Main Image URL: " + product.getMainImage().getImage_url());
                } else {
                    System.out.println("No main image found.");
                }
                System.out.println("---");
            }
        }
    }

} 