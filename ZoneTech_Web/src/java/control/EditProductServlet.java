package control;

import dao.BrandDAO;
import dao.CategoryDAO;
import dao.ProductDAO;
import dao.ProductImageDAO;
import dao.ProductVariantDAO;
import dao.SupplierDAO;
import dao.SpecTypeDAO;
import dao.ProductSpecDAO;
import dal.DBContext;
import entity.Brand;
import entity.Category;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import entity.Supplier;
import entity.SpecType;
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
            int productId = Integer.parseInt(request.getParameter("productId"));
            
            // Get product details with images and variants
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductWithImagesAndVariants(productId);
            System.out.println("Retrieved product: " + (product != null ? product.toString() : "null"));
            
            if (product != null) {
                // Get lists for dropdowns
                CategoryDAO categoryDAO = new CategoryDAO();
                BrandDAO brandDAO = new BrandDAO();
                SupplierDAO supplierDAO = new SupplierDAO();
                SpecTypeDAO specTypeDAO = new SpecTypeDAO();
                // Lấy specs cho từng variant
                ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                if (product.getVariants() != null) {
                    for (entity.ProductVariant v : product.getVariants()) {
                        v.setSpecs(productSpecDAO.getSpecsByVariantId(v.getVariantId()));
                    }
                }
                request.setAttribute("product", product);
                request.setAttribute("categories", categoryDAO.getAllCategories());
                request.setAttribute("brands", brandDAO.getAllBrands());
                request.setAttribute("suppliers", supplierDAO.getAllSuppliers());
                request.setAttribute("specTypes", specTypeDAO.getAllSpecTypes());
                
                request.getRequestDispatcher("EditProduct.jsp").forward(request, response);
            } else {
                response.sendRedirect("manager-product");
            }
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
        request.setCharacterEncoding("UTF-8");
        try {
            // Get basic product information
            int productId = Integer.parseInt(request.getParameter("productId"));
            String name = getParameter(request, "name");
            String description = getParameter(request, "description");
            double price = Double.parseDouble(getParameter(request, "price"));
            int stock = Integer.parseInt(getParameter(request, "stock"));
            int categoryId = Integer.parseInt(getParameter(request, "categoryId"));
            int brandId = Integer.parseInt(getParameter(request, "brandId"));
            int supplierId = Integer.parseInt(getParameter(request, "supplierId"));
            Date manufactureDate = Date.valueOf(getParameter(request, "manufactureDate"));
            int warrantyPeriod = Integer.parseInt(getParameter(request, "warrantyPeriod"));
            String origin = getParameter(request, "origin");
            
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
            String mainImageValue = getParameter(request, "mainImage");
            int mainImageIndex = 0;
            boolean hasNewImage = false;
            int firstNewImageIndex = -1;
            
            // Process existing images
            if (existingImageIds != null) {
                ProductImageDAO imageDAO = new ProductImageDAO();
                for (String imageId : existingImageIds) {
                    ProductImage existingImage = imageDAO.getImageById(Integer.parseInt(imageId));
                    if (existingImage != null) {
                        existingImage.setIs_main(false); // Tạm thời set false, sẽ xử lý lại sau
                        images.add(existingImage);
                    }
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
                        false // Tạm thời set false, sẽ xử lý lại sau
                    );
                    if (!hasNewImage) {
                        hasNewImage = true;
                        firstNewImageIndex = images.size(); // vị trí ảnh mới đầu tiên trong list images
                    }
                    images.add(image);
                }
            }
            
            // Xác định ảnh chính
            if (mainImageValue != null && !mainImageValue.isEmpty()) {
                if (mainImageValue.startsWith("new_")) {
                    // Nếu chọn ảnh mới làm main
                    int newImageIndex = Integer.parseInt(mainImageValue.substring(4));
                    for (int i = 0; i < images.size(); i++) {
                        images.get(i).setIs_main(i == (existingImageIds != null ? existingImageIds.length + newImageIndex : newImageIndex));
                    }
                } else {
                    // Nếu chọn ảnh cũ làm main
                    int existingIndex = Integer.parseInt(mainImageValue);
                    for (int i = 0; i < images.size(); i++) {
                        images.get(i).setIs_main(i == existingIndex);
                    }
                }
            }
            
            // Handle variants
            List<ProductVariant> variants = new ArrayList<>();
            String[] specs = request.getParameterValues("specs[]");
            String[] variantPrices = request.getParameterValues("variantPrices[]");
            String[] variantStocks = request.getParameterValues("variantStocks[]");
            String[] variantIds = request.getParameterValues("variantIds[]");
            // Lấy thông tin specs cho từng variant
            String[] specTypeIds = request.getParameterValues("specTypeIds[]");
            String[] specValues = request.getParameterValues("specValues[]");
            String[] displayOrders = request.getParameterValues("displayOrders[]");
            String[] specVariantIndexes = request.getParameterValues("specVariantIndexes[]");
            List<List<ProductSpec>> allSpecs = new ArrayList<>();
            int variantCount = (specs != null) ? specs.length : 0;
            for (int i = 0; i < variantCount; i++) {
                allSpecs.add(new ArrayList<>());
            }
            if (specTypeIds != null && specValues != null && displayOrders != null && specVariantIndexes != null) {
                for (int i = 0; i < specTypeIds.length; i++) {
                    if (specValues[i] == null || specValues[i].trim().isEmpty()) continue;
                    int displayOrder = 1;
                    try {
                        displayOrder = Integer.parseInt(displayOrders[i]);
                    } catch (NumberFormatException e) {
                        continue;
                    }
                    int vIdx = Integer.parseInt(specVariantIndexes[i]);
                    ProductSpec ps = new ProductSpec();
                    ps.setSpec_type_id(Integer.parseInt(specTypeIds[i]));
                    ps.setSpec_value(specValues[i]);
                    ps.setDisplay_order(displayOrder);
                    allSpecs.get(vIdx).add(ps);
                }
            }
            if (specs != null && variantPrices != null && variantStocks != null) {
                for (int i = 0; i < specs.length; i++) {
                    if (specs[i] != null && !specs[i].trim().isEmpty()) {
                        ProductVariant variant = new ProductVariant();
                        if (variantIds != null && i < variantIds.length && !variantIds[i].isEmpty()) {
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
            // Sau khi update variants, insert lại ProductSpec cho từng variant mới
            if (success) {
                // Lấy lại danh sách variant mới (đã insert vào DB, có id)
                List<ProductVariant> savedVariants = productDAO.getProductWithImagesAndVariants(productId).getVariants();
                ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                for (int i = 0; i < savedVariants.size(); i++) {
                    ProductVariant v = savedVariants.get(i);
                    List<ProductSpec> specsForVariant = allSpecs.get(i);
                    for (ProductSpec ps : specsForVariant) {
                        ps.setVariant_id(v.getVariantId());
                        productSpecDAO.addProductSpec(ps);
                    }
                }
                request.getSession().setAttribute("successMessage", "Product updated successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to update product. Please try again.");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid number format. Please check your input.");
        } catch (IllegalArgumentException e) {
            request.getSession().setAttribute("errorMessage", "Invalid date format. Please check your input.");
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Error updating product: " + e.getMessage());
        }
        
        response.sendRedirect("manager-product");
    }
    
    private String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return value != null ? value.trim() : "";
    }
} 