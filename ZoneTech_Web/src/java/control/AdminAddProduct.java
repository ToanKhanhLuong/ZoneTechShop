/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.BrandDAO;
import dao.CategoryDAO;
import dao.ProductDAO;
import dao.SupplierDAO;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Collection;
import java.sql.Date;
import java.util.List;
import java.util.UUID;

/**
 *
 * @author admin
 */
@WebServlet(name="AdminAddProduct", urlPatterns={"/admin-add-product"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AdminAddProduct extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Load danh sách categories, brands, suppliers cho form
        CategoryDAO categoryDAO = new CategoryDAO();
        BrandDAO brandDAO = new BrandDAO();
        SupplierDAO supplierDAO = new SupplierDAO();
        
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("brands", brandDAO.getAllBrands());
        request.setAttribute("suppliers", supplierDAO.getAllSuppliers());
        
        request.getRequestDispatcher("AddProductAdmin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            // Lấy dữ liệu cơ bản của sản phẩm
            String name = getParameter(request, "name");
            String description = getParameter(request, "description");
            double price = Double.parseDouble(getParameter(request, "price"));
            int stock = Integer.parseInt(getParameter(request, "stock"));
            int category_id = Integer.parseInt(getParameter(request, "categoryId"));
            int brand_id = Integer.parseInt(getParameter(request, "brandId"));
            int supplier_id = Integer.parseInt(getParameter(request, "supplierId"));
            Date manufacture_date = Date.valueOf(getParameter(request, "manufactureDate"));
            int warranty_period = Integer.parseInt(getParameter(request, "warrantyPeriod"));
            String origin = getParameter(request, "origin");

            // Tạo đối tượng Product
            Product product = new Product();
            product.setName(name);
            product.setDescription(description);
            product.setPrice(price);
            product.setStock(stock);
            product.setCategory_id(category_id);
            product.setBrand_id(brand_id);
            product.setSupplier_id(supplier_id);
            product.setManufacture_date(manufacture_date);
            product.setWarranty_period(warranty_period);
            product.setOrigin(origin);

            // Xử lý variants
            List<ProductVariant> variants = new ArrayList<>();
            String[] specs = request.getParameterValues("specs[]");
            String[] variantPrices = request.getParameterValues("variantPrices[]");
            String[] variantStocks = request.getParameterValues("variantStocks[]");
            
            if (specs != null && variantPrices != null && variantStocks != null) {
                for (int i = 0; i < specs.length; i++) {
                    if (specs[i] != null && !specs[i].trim().isEmpty()) {
                        ProductVariant variant = new ProductVariant();
                        variant.setSpec(specs[i].trim());
                        variant.setPrice(Double.parseDouble(variantPrices[i].trim()));
                        variant.setStock(Integer.parseInt(variantStocks[i].trim()));
                        variants.add(variant);
                    }
                }
            }

            // Xử lý images
            List<ProductImage> images = new ArrayList<>();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            Collection<Part> fileParts = request.getParts();
            int mainImageIndex = Integer.parseInt(getParameter(request, "mainImage"));
            int currentImageIndex = 0;

            for (Part part : fileParts) {
                if (part.getName().equals("images[]") && part.getSize() > 0) {
                    String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
                    String filePath = uploadPath + File.separator + uniqueFileName;
                    part.write(filePath);

                    ProductImage image = new ProductImage(
                        0, // new image, no ID yet
                        0, // product_id will be set after product is created
                        "uploads/" + uniqueFileName,
                        currentImageIndex == mainImageIndex
                    );
                    images.add(image);
                    currentImageIndex++;
                }
            }

            // Lưu vào database
            ProductDAO productDAO = new ProductDAO();
//            boolean success = productDAO.addProductWithImagesAndVariants(product, images, variants);

//            if (success) {
//                response.sendRedirect("manager-product");
//            } else {
//                request.setAttribute("errorMessage", "Failed to add product. Please try again.");
//                doGet(request, response);
//            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid number format. Please check your input.");
            doGet(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("errorMessage", "Invalid date format. Please check your input.");
            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            doGet(request, response);
        }
    }

    private String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return value != null ? value.trim() : "";
    }
} 
