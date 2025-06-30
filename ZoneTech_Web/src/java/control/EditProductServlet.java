package control;

import dao.BrandDAO;
import dao.CategoryDAO;
import dao.ProductDAO;
import dao.ProductImageDAO;
import dao.ProductVariantDAO;
import dao.SupplierDAO;
import dao.ProductSpecDAO;
import entity.Brand;
import entity.Category;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import entity.Supplier;
import entity.ProductSpec;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Date;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.UUID;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet(name = "EditProductServlet", urlPatterns = {"/edit-product"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10, // 10 MB
    maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class EditProductServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String productIdStr = request.getParameter("productId");
            System.out.println("Received productId: " + productIdStr);
            
            if (productIdStr == null || productIdStr.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Product ID is required");
                request.getRequestDispatcher("manager-product").forward(request, response);
                return;
            }
            
            int productId = Integer.parseInt(productIdStr);
            System.out.println("Parsed productId: " + productId);
            
            // Get product details with images and variants
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductWithImagesAndVariants(productId);
            System.out.println("Retrieved product: " + (product != null ? product.toString() : "null"));
            
            if (product == null) {
                request.setAttribute("errorMessage", "Product not found with ID: " + productId);
                request.getRequestDispatcher("manager-product").forward(request, response);
                return;
            }
            
            // Get lists for dropdowns
            CategoryDAO categoryDAO = new CategoryDAO();
            BrandDAO brandDAO = new BrandDAO();
            SupplierDAO supplierDAO = new SupplierDAO();
            
            List<Category> categories = categoryDAO.getAllCategories();
            List<Brand> brands = brandDAO.getAllBrands();
            List<Supplier> suppliers = supplierDAO.getAllSuppliers();
            
            System.out.println("Retrieved categories: " + (categories != null ? categories.size() : "null"));
            System.out.println("Retrieved brands: " + (brands != null ? brands.size() : "null"));
            System.out.println("Retrieved suppliers: " + (suppliers != null ? suppliers.size() : "null"));
            
            if (categories == null || brands == null || suppliers == null) {
                request.setAttribute("errorMessage", "Failed to load required data for dropdowns");
                request.getRequestDispatcher("manager-product").forward(request, response);
                return;
            }
            
            request.setAttribute("product", product);
            request.setAttribute("categories", categories);
            request.setAttribute("brands", brands);
            request.setAttribute("suppliers", suppliers);
            
            request.getRequestDispatcher("EditProduct.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            System.out.println("NumberFormatException: " + e.getMessage());
            request.setAttribute("errorMessage", "Invalid product ID format");
            request.getRequestDispatcher("manager-product").forward(request, response);
        } catch (IllegalArgumentException e) {
            System.out.println("IllegalArgumentException: " + e.getMessage());
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("manager-product").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in EditProductServlet doGet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("errorMessage", "An unexpected error occurred: " + e.getMessage());
            request.getRequestDispatcher("manager-product").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            
            // Get basic product information
            int productId = Integer.parseInt(request.getParameter("productId"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            int brandId = Integer.parseInt(request.getParameter("brandId"));
            int supplierId = Integer.parseInt(request.getParameter("supplierId"));
            Date manufactureDate = Date.valueOf(request.getParameter("manufactureDate"));
            int warrantyPeriod = Integer.parseInt(request.getParameter("warrantyPeriod"));
            String origin = request.getParameter("origin");
            
            // Create Product object
            Product product = new Product();
            product.setProduct_id(productId);
            product.setName(name);
            product.setDescription(description);
            product.setPrice(price);
            product.setStock(stock);
            product.setCategory_id(categoryId);
            product.setBrand_id(brandId);
            product.setSupplier_id(supplierId);
            product.setManufacture_date(manufactureDate);
            product.setWarranty_period(warrantyPeriod);
            product.setOrigin(origin);
            
            // Handle existing images
            List<ProductImage> images = new ArrayList<>();
            String[] existingImageIds = request.getParameterValues("existingImageIds[]");
            int mainImageIndex = Integer.parseInt(request.getParameter("mainImage"));
            int currentImageIndex = 0;
            
            // Process existing images
            if (existingImageIds != null) {
                for (String imageId : existingImageIds) {
                    ProductImage image = new ProductImage(
                        Integer.parseInt(imageId),
                        productId,
                        null, // image_url will be set later
                        currentImageIndex == mainImageIndex
                    );
                    images.add(image);
                    currentImageIndex++;
                }
            }
            
            // Process new images
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            
            Collection<Part> fileParts = request.getParts();
            for (Part part : fileParts) {
                if (part.getName().equals("images[]") && part.getSize() > 0) {
                    String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
                    String filePath = uploadPath + File.separator + uniqueFileName;
                    part.write(filePath);
                    
                    ProductImage image = new ProductImage(
                        0, // new image, no ID yet
                        productId,
                        "uploads/" + uniqueFileName,
                        currentImageIndex == mainImageIndex
                    );
                    images.add(image);
                    currentImageIndex++;
                }
            }
            
            // Handle variants
            List<ProductVariant> variants = new ArrayList<>();
            String[] specs = request.getParameterValues("specs[]");
            String[] variantPrices = request.getParameterValues("variantPrices[]");
            String[] variantStocks = request.getParameterValues("variantStocks[]");
            String[] variantIds = request.getParameterValues("variantIds[]");
            
            if (specs != null && variantPrices != null && variantStocks != null) {
                for (int i = 0; i < specs.length; i++) {
                    if (specs[i] != null && !specs[i].trim().isEmpty()) {
                        ProductVariant variant = new ProductVariant();
                        if (variantIds != null && i < variantIds.length) {
                            variant.setVariantId(Integer.parseInt(variantIds[i]));
                        }
                        variant.setProductId(productId);
                        variant.setSpec(specs[i].trim());
                        variant.setPrice(Double.parseDouble(variantPrices[i].trim()));
                        variant.setStock(Integer.parseInt(variantStocks[i].trim()));
                        variants.add(variant);
                    }
                }
            }
            
            // Update everything
            ProductDAO productDAO = new ProductDAO();
            boolean success = productDAO.updateProductWithImagesAndVariants(product, images, variants);
            
            if (success) {
                request.getSession().setAttribute("successMessage", "Product updated successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update product. Please try again.");
            }
            
            // Sau khi update product và variants, xử lý update/insert specs
            String[] specTypeIds = request.getParameterValues("specTypeIds[]");
            String[] specValues = request.getParameterValues("specValues[]");
            String[] displayOrders = request.getParameterValues("displayOrders[]");
            String[] specIds = request.getParameterValues("specIds[]"); // Nếu có truyền spec_id để update
            if (specTypeIds != null && specValues != null && displayOrders != null && variantIds != null) {
                ProductSpecDAO specDAO = new ProductSpecDAO();
                for (int i = 0; i < specTypeIds.length; i++) {
                    ProductSpec spec = new ProductSpec();
                    spec.setSpecTypeId(Integer.parseInt(specTypeIds[i]));
                    spec.setSpecValue(specValues[i]);
                    spec.setDisplayOrder(Integer.parseInt(displayOrders[i]));
                    int variantId = 0;
                    if (variantIds[i] != null && !variantIds[i].isEmpty()) {
                        try { variantId = Integer.parseInt(variantIds[i]); } catch (Exception ex) { variantId = 0; }
                    }
                    // Nếu có spec_id thì update, không thì insert
                    if (specIds != null && i < specIds.length && specIds[i] != null && !specIds[i].isEmpty()) {
                        spec.setSpecId(Integer.parseInt(specIds[i]));
                        specDAO.updateProductSpec(spec);
                    } else if (variantId > 0) {
                        specDAO.insertProductSpec(spec, variantId);
                    }
                }
            }
            
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error updating product: " + e.getMessage());
        }
        
        response.sendRedirect("manager-product");
    }
} 