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
import java.io.File;
import java.nio.file.Paths;
import java.util.Collection;
import java.util.UUID;
import dao.SpecTypeDAO;
import dao.ProductSpecDAO;
import entity.SpecType;
import entity.ProductSpec;
import dal.DBContext;
import dao.WarehouseDAO;
import entity.Warehouse;
import dao.ProductWarehouseDAO;

@WebServlet(name = "AddProductServlet", urlPatterns = {"/add-product"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 100 // 100 MB
)
public class AddProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Load danh sách categories, brands, suppliers cho form
        CategoryDAO categoryDAO = new CategoryDAO();
        BrandDAO brandDAO = new BrandDAO();
        SupplierDAO supplierDAO = new SupplierDAO();
        SpecTypeDAO specTypeDAO = new SpecTypeDAO();
        // Lấy danh sách kho
        WarehouseDAO warehouseDAO = new WarehouseDAO();
        List<Warehouse> warehouses = warehouseDAO.getAllWarehouses();
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("brands", brandDAO.getAllBrands());
        request.setAttribute("suppliers", supplierDAO.getAllSuppliers());
        request.setAttribute("specTypes", specTypeDAO.getAllSpecTypes());
        request.setAttribute("warehouses", warehouses);
        request.getRequestDispatcher("AddProduct.jsp").forward(request, response);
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
                    // Bỏ qua nếu value rỗng
                    if (specValues[i] == null || specValues[i].trim().isEmpty()) continue;
                    // Bỏ qua nếu displayOrder không hợp lệ
                    int displayOrder = 1;
                    try {
                        displayOrder = Integer.parseInt(displayOrders[i]);
                    } catch (NumberFormatException e) {
                        continue;
                    }
                    int vIdx = Integer.parseInt(specVariantIndexes[i]);
                    ProductSpec ps = new ProductSpec();
                    ps.setSpecTypeId(Integer.parseInt(specTypeIds[i]));
                    ps.setSpecValue(specValues[i]);
                    ps.setDisplayOrder(displayOrder);
                    allSpecs.get(vIdx).add(ps);
                }
            }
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
            String mainImageParam = getParameter(request, "mainImage");
            int mainImageIndex = 0;
            try {
                mainImageIndex = Integer.parseInt(mainImageParam);
            } catch (Exception ex) {
                mainImageIndex = 0; // Nếu không chọn, mặc định là ảnh đầu tiên
            }
            int currentImageIndex = 0;
            boolean mainImageSet = false;
            for (Part part : fileParts) {
                if (part.getName().equals("images[]") && part.getSize() > 0) {
                    String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
                    String filePath = uploadPath + File.separator + uniqueFileName;
                    part.write(filePath);

                    boolean isMain = false;
                    if (!mainImageSet && currentImageIndex == mainImageIndex) {
                        isMain = true;
                        mainImageSet = true;
                    }
                    ProductImage image = new ProductImage(
                        0, // new image, no ID yet
                        0, // product_id will be set after product is created
                        "uploads/" + uniqueFileName,
                        isMain
                    );
                    images.add(image);
                    currentImageIndex++;
                }
            }
            // Nếu không có ảnh nào được set là chính, set ảnh đầu tiên là chính
            if (!images.isEmpty() && images.stream().noneMatch(ProductImage::isIs_main)) {
                images.get(0).setIs_main(true);
            }

            // Lưu vào database
            ProductDAO productDAO = new ProductDAO();
            Integer productId = productDAO.addProductWithImagesAndVariants(product, images, variants);
            if (productId != null) {
                product.setProduct_id(productId);
                // Get the last inserted product's variants (assume order preserved)
                List<ProductVariant> savedVariants = productDAO.getProductWithImagesAndVariants(productId).getVariants();
                ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                for (int i = 0; i < savedVariants.size(); i++) {
                    ProductVariant v = savedVariants.get(i);
                    List<ProductSpec> specsForVariant = allSpecs.get(i);
                    for (ProductSpec ps : specsForVariant) {
                        ps.setVariantId(v.getVariantId());
                        productSpecDAO.addProductSpec(ps);
                    }
                }

                // Thêm vào Product_Warehouse
                int warehouseId = Integer.parseInt(getParameter(request, "warehouseId"));
                ProductWarehouseDAO pwDAO = new ProductWarehouseDAO();
                pwDAO.addProductToWarehouse(productId, warehouseId, stock);

                // Lấy mã bill từ form
                String billCode = getParameter(request, "billCode");
                int importQuantity = stock; // Số lượng nhập kho (có thể lấy từ stock hoặc trường riêng)
                double importPrice = price; // Giá nhập (có thể lấy từ price hoặc trường riêng)
                String batchCode = null; // Có thể bổ sung trường batchCode nếu cần
                java.util.Date expiredDate = null; // Có thể bổ sung trường expiredDate nếu cần
                String detailNote = null; // Có thể bổ sung trường note nếu cần

                // Nếu có billCode thì thêm vào ImportBillDetail
                if (billCode != null && !billCode.isEmpty()) {
                    try (java.sql.Connection conn = new DBContext().getConnection()) {
                        dao.ImportBillDAO billDAO = new dao.ImportBillDAO(conn);
                        entity.ImportBill bill = billDAO.getImportBillByCode(billCode);
                        if (bill != null) {
                            dao.ImportBillDetailDAO detailDAO = new dao.ImportBillDetailDAO(conn);
                            entity.ImportBillDetail detail = new entity.ImportBillDetail(
                                bill.getId(),
                                productId,
                                importQuantity,
                                importPrice,
                                importQuantity * importPrice,
                                batchCode,
                                expiredDate,
                                detailNote
                            );
                            detailDAO.insertImportBillDetail(detail);
                            // Cập nhật tổng tiền bill
                            billDAO.updateTotalAmount(bill.getId());
                        } else {
                            request.setAttribute("errorMessage", "Không tìm thấy bill với mã: " + billCode);
                            doGet(request, response);
                            return;
                        }
                    } catch (Exception ex) {
                        request.setAttribute("errorMessage", "Lỗi khi thêm sản phẩm vào bill: " + ex.getMessage());
                        doGet(request, response);
                        return;
                    }
                }
                response.sendRedirect("manager-product");
            } else {
                request.setAttribute("errorMessage", "Failed to add product. Please try again.");
                doGet(request, response);
            }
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