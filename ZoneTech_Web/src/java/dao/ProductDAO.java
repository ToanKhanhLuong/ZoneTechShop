package dao;

import dal.DBContext;
import entity.Brand;
import entity.Category;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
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
                        0, // supplier_id
                        null, // manufacture_date
                        0, // warranty_period
                        null, // origin
                        category, // category object
                        brand, // brand object
                        mainImage // main image object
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
                        0, // supplier_id
                        null, // manufacture_date
                        0, // warranty_period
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
                       "p.supplier_id, p.manufacture_date, p.warranty_period, p.origin, " +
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
                            rs.getInt("supplier_id"),
                            rs.getDate("manufacture_date"),
                            rs.getInt("warranty_period"),
                            rs.getString("origin"),
                            category,
                            brand,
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

    public Integer addProductWithImagesAndVariants(Product product, List<ProductImage> images, List<ProductVariant> variants) {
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
            productPs.setInt(5, product.getCategory_id());
            productPs.setInt(6, product.getBrand_id());
            productPs.setInt(7, product.getSupplier_id());
            productPs.setDate(8, product.getManufacture_date());
            productPs.setInt(9, product.getWarranty_period());
            productPs.setString(10, product.getOrigin());
            int affectedRows = productPs.executeUpdate();
            if (affectedRows == 0) {
                connection.rollback();
                return null;
            }
            ResultSet generatedKeys = productPs.getGeneratedKeys();
            int productId;
            if (generatedKeys.next()) {
                productId = generatedKeys.getInt(1);
                product.setProduct_id(productId);
            } else {
                connection.rollback();
                return null;
            }
            // Add images
            if (images != null && !images.isEmpty()) {
                String imageQuery = "INSERT INTO ProductImage (product_id, image_url, is_main) VALUES (?, ?, ?)";
                PreparedStatement imagePs = connection.prepareStatement(imageQuery);
                for (ProductImage image : images) {
                    imagePs.setInt(1, productId);
                    imagePs.setString(2, image.getImage_url());
                    imagePs.setBoolean(3, image.isIs_main());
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
            return productId;
        } catch (SQLException e) {
            try {
                if (connection != null) {
                    connection.rollback();
                }
            } catch (SQLException ex) {
                System.out.println("Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Error in addProductWithImagesAndVariants: " + e.getMessage());
            return null;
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
                try (PreparedStatement imagePs = connection.prepareStatement(imageQuery)) {
                    imagePs.setInt(1, productId);
                    try (ResultSet imageRs = imagePs.executeQuery()) {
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
                        product.setImages(images);
                    }
                }
                
                // Get variants
                String variantQuery = "SELECT * FROM ProductVariant WHERE product_id = ?";
                try (PreparedStatement variantPs = connection.prepareStatement(variantQuery)) {
                    variantPs.setInt(1, productId);
                    try (ResultSet variantRs = variantPs.executeQuery()) {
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
                        product.setVariants(variants);
                    }
                }
            } catch (SQLException e) {
                System.out.println("Error in getProductWithImagesAndVariants: " + e.getMessage());
                e.printStackTrace();
                return null;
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
            productPs.setInt(5, product.getCategory_id());
            productPs.setInt(6, product.getBrand_id());
            productPs.setInt(7, product.getSupplier_id());
            productPs.setDate(8, product.getManufacture_date());
            productPs.setInt(9, product.getWarranty_period());
            productPs.setString(10, product.getOrigin());
            productPs.setInt(11, product.getProduct_id());
            int affectedRows = productPs.executeUpdate();
            if (affectedRows == 0) {
                connection.rollback();
                return false;
            }

            // Lấy tất cả variant_id của product này
            String getVariantsQuery = "SELECT variant_id FROM ProductVariant WHERE product_id = ?";
            PreparedStatement getVariantsPs = connection.prepareStatement(getVariantsQuery);
            getVariantsPs.setInt(1, product.getProduct_id());
            ResultSet rs = getVariantsPs.executeQuery();
            List<Integer> variantIds = new ArrayList<>();
            while (rs.next()) {
                variantIds.add(rs.getInt("variant_id"));
            }
            // Xóa ProductSpec trước
            dao.ProductSpecDAO specDAO = new dao.ProductSpecDAO();
            for (int variantId : variantIds) {
                specDAO.deleteSpecsByVariantId(variantId);
            }
            // Xóa ProductVariant
            String deleteVariantsQuery = "DELETE FROM ProductVariant WHERE product_id = ?";
            PreparedStatement deleteVariantsPs = connection.prepareStatement(deleteVariantsQuery);
            deleteVariantsPs.setInt(1, product.getProduct_id());
            deleteVariantsPs.executeUpdate();
            // Xóa ProductImage
            String deleteImagesQuery = "DELETE FROM ProductImage WHERE product_id = ?";
            PreparedStatement deleteImagesPs = connection.prepareStatement(deleteImagesQuery);
            deleteImagesPs.setInt(1, product.getProduct_id());
            deleteImagesPs.executeUpdate();
            // Thêm lại ProductImage
            if (images != null && !images.isEmpty()) {
                String imageQuery = "INSERT INTO ProductImage (product_id, image_url, is_main) VALUES (?, ?, ?)";
                PreparedStatement imagePs = connection.prepareStatement(imageQuery);
                for (ProductImage image : images) {
                    imagePs.setInt(1, product.getProduct_id());
                    imagePs.setString(2, image.getImage_url());
                    imagePs.setBoolean(3, image.isIs_main());
                    imagePs.addBatch();
                }
                imagePs.executeBatch();
            }
            // Thêm lại ProductVariant
            if (variants != null && !variants.isEmpty()) {
                String variantQuery = "INSERT INTO ProductVariant (product_id, spec, stock, price) VALUES (?, ?, ?, ?)";
                PreparedStatement variantPs = connection.prepareStatement(variantQuery);
                for (ProductVariant variant : variants) {
                    variantPs.setInt(1, product.getProduct_id());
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

    public List<Product> getAllProducts() {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                      "p.supplier_id, p.manufacture_date, p.warranty_period, p.origin, " +
                      "c.category_id, c.name AS category_name, " +
                      "b.brand_id, b.name AS brand_name, " +
                      "pi.image_url " +
                      "FROM Product p " +
                      "JOIN Category c ON p.category_id = c.category_id " +
                      "JOIN Brand b ON p.brand_id = b.brand_id " +
                      "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1";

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
                        rs.getInt("supplier_id"),
                        rs.getDate("manufacture_date"),
                        rs.getInt("warranty_period"),
                        rs.getString("origin"),
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllProducts: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    public boolean deleteProduct(int productId) {
        try {
            connection.setAutoCommit(false);
            // Lấy tất cả variant_id của product này
            String getVariantsQuery = "SELECT variant_id FROM ProductVariant WHERE product_id = ?";
            PreparedStatement getVariantsPs = connection.prepareStatement(getVariantsQuery);
            getVariantsPs.setInt(1, productId);
            ResultSet rs = getVariantsPs.executeQuery();
            List<Integer> variantIds = new ArrayList<>();
            while (rs.next()) {
                variantIds.add(rs.getInt("variant_id"));
            }
            // Xóa ProductSpec trước
            dao.ProductSpecDAO specDAO = new dao.ProductSpecDAO();
            for (int variantId : variantIds) {
                specDAO.deleteSpecsByVariantId(variantId);
            }
            // Xóa ProductVariant
            String deleteVariantsQuery = "DELETE FROM ProductVariant WHERE product_id = ?";
            PreparedStatement deleteVariantsPs = connection.prepareStatement(deleteVariantsQuery);
            deleteVariantsPs.setInt(1, productId);
            deleteVariantsPs.executeUpdate();
            // Xóa ProductImage
            String deleteImagesQuery = "DELETE FROM ProductImage WHERE product_id = ?";
            PreparedStatement deleteImagesPs = connection.prepareStatement(deleteImagesQuery);
            deleteImagesPs.setInt(1, productId);
            deleteImagesPs.executeUpdate();
            // Xóa Product
            String deleteProductQuery = "DELETE FROM Product WHERE product_id = ?";
            PreparedStatement deleteProductPs = connection.prepareStatement(deleteProductQuery);
            deleteProductPs.setInt(1, productId);
            int affectedRows = deleteProductPs.executeUpdate();
            if (affectedRows > 0) {
                connection.commit();
                return true;
            } else {
                connection.rollback();
                return false;
            }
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
    
    public List<Product> searchByName(String txtSearch) {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, "
                + "p.supplier_id, p.manufacture_date, p.warranty_period, p.origin, "
                + "c.category_id, c.name AS category_name, "
                + "b.brand_id, b.name AS brand_name, "
                + "pi.image_url "
                + "FROM Product p "
                + "JOIN Category c ON p.category_id = c.category_id "
                + "JOIN Brand b ON p.brand_id = b.brand_id "
                + "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 "
                + "WHERE p.name LIKE ? OR p.description LIKE ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, "%" + txtSearch + "%");
            ps.setString(2, "%" + txtSearch + "%");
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
                            rs.getInt("supplier_id"),
                            rs.getDate("manufacture_date"),
                            rs.getInt("warranty_period"),
                            rs.getString("origin"),
                            category,
                            brand,
                            mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in searchByName: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    public List<Product> getProductsByBrandId(int brandId) {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                      "c.category_id, c.name AS category_name, " +
                      "b.brand_id, b.name AS brand_name, " +
                      "pi.image_url " +
                      "FROM Product p " +
                      "JOIN Category c ON p.category_id = c.category_id " +
                      "JOIN Brand b ON p.brand_id = b.brand_id " +
                      "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                      "WHERE p.brand_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, brandId);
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
                        0, // supplier_id
                        null, // manufacture_date
                        0, // warranty_period
                        null, // origin
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsByBrandId: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    public List<Product> getProductsBySupplierId(int supplierId) {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                      "c.category_id, c.name AS category_name, " +
                      "b.brand_id, b.name AS brand_name, " +
                      "pi.image_url " +
                      "FROM Product p " +
                      "JOIN Category c ON p.category_id = c.category_id " +
                      "JOIN Brand b ON p.brand_id = b.brand_id " +
                      "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                      "WHERE p.supplier_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, supplierId);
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
                        supplierId,
                        null, // manufacture_date
                        0, // warranty_period
                        null, // origin
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsBySupplierId: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    public List<Product> getProductsByPriceRange(double minPrice, double maxPrice) {
        List<Product> productList = new ArrayList<>();
        String query = "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
                      "c.category_id, c.name AS category_name, " +
                      "b.brand_id, b.name AS brand_name, " +
                      "pi.image_url " +
                      "FROM Product p " +
                      "JOIN Category c ON p.category_id = c.category_id " +
                      "JOIN Brand b ON p.brand_id = b.brand_id " +
                      "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                      "WHERE p.price BETWEEN ? AND ?";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setDouble(1, minPrice);
            ps.setDouble(2, maxPrice);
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
                        0, // supplier_id
                        null, // manufacture_date
                        0, // warranty_period
                        null, // origin
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsByPriceRange: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    public List<Product> getFilteredProducts(Integer categoryId, Integer brandId, Integer supplierId) {
        List<Product> productList = new ArrayList<>();
        StringBuilder query = new StringBuilder(
            "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
            "p.supplier_id, p.manufacture_date, p.warranty_period, p.origin, " +
            "c.category_id, c.name AS category_name, " +
            "b.brand_id, b.name AS brand_name, " +
            "pi.image_url " +
            "FROM Product p " +
            "JOIN Category c ON p.category_id = c.category_id " +
            "JOIN Brand b ON p.brand_id = b.brand_id " +
            "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
            "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();
        
        if (categoryId != null) {
            query.append("AND p.category_id = ? ");
            params.add(categoryId);
        }
        if (brandId != null) {
            query.append("AND p.brand_id = ? ");
            params.add(brandId);
        }
        if (supplierId != null) {
            query.append("AND p.supplier_id = ? ");
            params.add(supplierId);
        }

        try (PreparedStatement ps = connection.prepareStatement(query.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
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
                        rs.getInt("supplier_id"),
                        rs.getDate("manufacture_date"),
                        rs.getInt("warranty_period"),
                        rs.getString("origin"),
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFilteredProducts: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    /**
     * Lấy danh sách sản phẩm có filter và phân trang
     * @param categoryId
     * @param brandId
     * @param supplierId
     * @param page (bắt đầu từ 1)
     * @param pageSize
     * @return List<Product>
     */
    public List<Product> getFilteredProductsPaged(Integer categoryId, Integer brandId, Integer supplierId, int page, int pageSize) {
        List<Product> productList = new ArrayList<>();
        StringBuilder query = new StringBuilder(
            "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
            "p.supplier_id, p.manufacture_date, p.warranty_period, p.origin, " +
            "c.category_id, c.name AS category_name, " +
            "b.brand_id, b.name AS brand_name, " +
            "pi.image_url " +
            "FROM Product p " +
            "JOIN Category c ON p.category_id = c.category_id " +
            "JOIN Brand b ON p.brand_id = b.brand_id " +
            "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
            "WHERE 1=1 "
        );
        List<Object> params = new ArrayList<>();
        if (categoryId != null) {
            query.append("AND p.category_id = ? ");
            params.add(categoryId);
        }
        if (brandId != null) {
            query.append("AND p.brand_id = ? ");
            params.add(brandId);
        }
        if (supplierId != null) {
            query.append("AND p.supplier_id = ? ");
            params.add(supplierId);
        }
        query.append("ORDER BY p.product_id DESC ");
        query.append("OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        try (PreparedStatement ps = connection.prepareStatement(query.toString())) {
            int idx = 1;
            for (Object param : params) {
                ps.setObject(idx++, param);
            }
            int offset = (page - 1) * pageSize;
            ps.setInt(idx++, offset);
            ps.setInt(idx, pageSize);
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
                        rs.getInt("supplier_id"),
                        rs.getDate("manufacture_date"),
                        rs.getInt("warranty_period"),
                        rs.getString("origin"),
                        category,
                        brand,
                        mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFilteredProductsPaged: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    /**
     * Lấy sản phẩm theo categoryId, lọc khoảng giá và sắp xếp
     */
    public List<Product> getProductsByCategoryIdWithFilter(int categoryId, Double minPrice, Double maxPrice, String sort) {
        List<Product> productList = new ArrayList<>();
        StringBuilder query = new StringBuilder(
            "SELECT p.product_id, p.name, p.description, p.price, p.stock, " +
            "c.category_id, c.name AS category_name, " +
            "b.brand_id, b.name AS brand_name, " +
            "pi.image_url " +
            "FROM Product p " +
            "JOIN Category c ON p.category_id = c.category_id " +
            "JOIN Brand b ON p.brand_id = b.brand_id " +
            "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
            "WHERE p.category_id = ? "
        );
        if (minPrice != null) {
            query.append("AND p.price >= ? ");
        }
        if (maxPrice != null) {
            query.append("AND p.price <= ? ");
        }
        if (sort != null) {
            switch (sort) {
                case "price_asc":
                    query.append("ORDER BY p.price ASC ");
                    break;
                case "price_desc":
                    query.append("ORDER BY p.price DESC ");
                    break;
                case "name_az":
                    query.append("ORDER BY p.name ASC ");
                    break;
                default:
                    query.append("ORDER BY p.product_id DESC ");
            }
        } else {
            query.append("ORDER BY p.product_id DESC ");
        }
        try (PreparedStatement ps = connection.prepareStatement(query.toString())) {
            int idx = 1;
            ps.setInt(idx++, categoryId);
            if (minPrice != null) ps.setDouble(idx++, minPrice);
            if (maxPrice != null) ps.setDouble(idx++, maxPrice);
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
                        0, null, 0, null,
                        category, brand, mainImage
                    );
                    productList.add(product);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getProductsByCategoryIdWithFilter: " + e.getMessage());
            e.printStackTrace();
        }
        return productList;
    }

    // Test method
    public static void main(String[] args) {
    ProductDAO dao = new ProductDAO();
    try {
        if (dao.connection != null && !dao.connection.isClosed()) {
            System.out.println("✅ Database connection successful!");

            int testProductId = 2; // 👉 Bạn có thể thay đổi productId này theo dữ liệu có thật trong DB
            Product product = dao.getProductWithImagesAndVariants(testProductId);

            if (product != null) {
                System.out.println("----- PRODUCT DETAILS -----");
                System.out.println("ID: " + product.getProduct_id());
                System.out.println("Name: " + product.getName());
                System.out.println("Description: " + product.getDescription());
                System.out.println("Price: $" + product.getPrice());
                System.out.println("Stock: " + product.getStock());
                System.out.println("Category ID: " + product.getCategory_id());
                System.out.println("Brand ID: " + product.getBrand_id());
                System.out.println("Supplier ID: " + product.getSupplier_id());
                System.out.println("Manufacture Date: " + product.getManufacture_date());
                System.out.println("Warranty Period: " + product.getWarranty_period() + " months");
                System.out.println("Origin: " + product.getOrigin());

                System.out.println("\nImages:");
                if (product.getImages() != null) {
                    for (ProductImage img : product.getImages()) {
                        System.out.println(" - ID: " + img.getImage_id()
                                + ", URL: " + img.getImage_url()
                                + ", Main: " + img.isIs_main());
                    }
                } else {
                    System.out.println("No images found.");
                }

                System.out.println("\nVariants:");
                if (product.getVariants() != null) {
                    for (ProductVariant v : product.getVariants()) {
                        System.out.println(" - ID: " + v.getVariantId()
                                + ", Spec: " + v.getSpec()
                                + ", Stock: " + v.getStock()
                                + ", Price: $" + v.getPrice());
                    }
                } else {
                    System.out.println("No variants found.");
                }
            } else {
                System.out.println("❌ Product not found.");
            }
        } else {
            System.out.println("❌ Database connection failed!");
        }
    } catch (Exception e) {
        System.out.println("❌ Error testing getProductWithImagesAndVariants: " + e.getMessage());
        e.printStackTrace();
    }
}

} 