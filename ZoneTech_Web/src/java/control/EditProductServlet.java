package control;

import dao.BrandDAO;
import dao.CategoryDAO;
import dao.ProductDAO;
import dao.ProductImageDAO;
import dao.ProductVariantDAO;
import dao.SupplierDAO;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import java.io.File;
import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.nio.file.Paths;
import java.util.Collection;
import java.util.UUID;

@WebServlet(name = "EditProductServlet", urlPatterns = {"/edit-product"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class EditProductServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int productId = Integer.parseInt(request.getParameter("id"));
            
            // Get product details with images and variants
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductWithImagesAndVariants(productId);
            
            if (product != null) {
                // Get lists for dropdowns
                CategoryDAO categoryDAO = new CategoryDAO();
                BrandDAO brandDAO = new BrandDAO();
                SupplierDAO supplierDAO = new SupplierDAO();
                
                request.setAttribute("product", product);
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.setAttribute("brands", brandDAO.getAllBrands());
                request.setAttribute("suppliers", supplierDAO.getAllSuppliers());
                
                request.getRequestDispatcher("EditProduct.jsp").forward(request, response);
            } else {
                response.sendRedirect("manager-product");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("manager-product");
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
            Product product = new Product(productId, name, description, price, stock,
                    categoryId, brandId, supplierId, manufactureDate, warrantyPeriod, origin);
            
            // Handle existing images
            List<ProductImage> images = new ArrayList<>();
            String[] existingImageIds = request.getParameterValues("existingImageIds[]");
            int mainImageIndex = Integer.parseInt(request.getParameter("mainImage"));
            int currentImageIndex = 0;
            
            // Process existing images
            if (existingImageIds != null) {
                for (String imageId : existingImageIds) {
                    ProductImage image = new ProductImage();
                    image.setImageId(Integer.parseInt(imageId));
                    image.setProductId(productId);
                    image.setIsMain(currentImageIndex == mainImageIndex);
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
                    
                    ProductImage image = new ProductImage();
                    image.setProductId(productId);
                    image.setImageUrl("uploads/" + uniqueFileName);
                    image.setIsMain(currentImageIndex == mainImageIndex);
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
            
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error updating product: " + e.getMessage());
        }
        
        response.sendRedirect("manager-product");
    }
} 