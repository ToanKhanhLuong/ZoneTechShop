package control;

import dao.BannerDAO;
import dao.ProductDAO;
import dao.BrandDAO;
import dao.SupplierDAO;
import entity.Banner;
import entity.Product;
import entity.Brand;
import entity.Supplier;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Set;
import java.util.HashSet;

@WebServlet("/manage-banner-products")
public class ManageBannerProductsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int bannerId = Integer.parseInt(request.getParameter("banner_id"));

        BannerDAO bannerDAO = new BannerDAO();
        ProductDAO productDAO = new ProductDAO();
        BrandDAO brandDAO = new BrandDAO();
        SupplierDAO supplierDAO = new SupplierDAO();

        // Lấy thông tin banner
        Banner banner = bannerDAO.getBannerById(bannerId);

        // Lấy danh sách sản phẩm đã gán với banner
        List<Product> bannerProducts = productDAO.getProductsByBannerId(bannerId);
        // Tạo Set chứa product_id đã gán
        Set<Integer> bannerProductIds = new HashSet<>();
        for (Product p : bannerProducts) {
            bannerProductIds.add(p.getProduct_id());
        }

        // Lấy danh sách brand và supplier
        List<Brand> brands = brandDAO.getAllBrands();
        List<Supplier> suppliers = supplierDAO.getAllSuppliers();

        // Lấy bộ lọc từ request
        String brandIdStr = request.getParameter("brand_id");
        String supplierIdStr = request.getParameter("supplier_id");
        String productName = request.getParameter("product_name");
        Integer brandId = (brandIdStr != null && !brandIdStr.isEmpty()) ? Integer.parseInt(brandIdStr) : null;
        Integer supplierId = (supplierIdStr != null && !supplierIdStr.isEmpty())
                ? Integer.parseInt(supplierIdStr)
                : null;
        String categoryIdStr = request.getParameter("category_id");
        Integer categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty())
                ? Integer.parseInt(categoryIdStr)
                : null;

        // Lọc sản phẩm theo bộ lọc
        List<Product> allProducts = productDAO.getFilteredProducts(categoryId, brandId, supplierId,
                productName);

        // Lấy tất cả product_id đã thuộc bất kỳ banner nào
        List<Product> allProductsInAnyBanner = productDAO.getProductsInAnyBanner();
        Set<Integer> allProductIdsInAnyBanner = new HashSet<>();
        for (Product p : allProductsInAnyBanner) {
            allProductIdsInAnyBanner.add(p.getProduct_id());
        }

        request.setAttribute("banner", banner);
        request.setAttribute("bannerProducts", bannerProducts);
        request.setAttribute("allProducts", allProducts);
        request.setAttribute("brands", brands);
        request.setAttribute("suppliers", suppliers);
        request.setAttribute("selectedBrandId", brandId);
        request.setAttribute("selectedSupplierId", supplierId);
        request.setAttribute("productName", productName);
        request.setAttribute("bannerProductIds", bannerProductIds);
        request.setAttribute("allProductIdsInAnyBanner", allProductIdsInAnyBanner);

        request.getRequestDispatcher("manage-banner-products.jsp").forward(request, response);
    }
}
