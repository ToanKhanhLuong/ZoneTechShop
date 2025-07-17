package control;

import dao.ProductDAO;
import dao.CategoryDAO;
import dao.BrandDAO;
import dao.SupplierDAO;
import entity.Product;
import entity.Category;
import entity.Brand;
import entity.Supplier;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ManagerProductServlet", urlPatterns = {"/manager-product"})
public class ManagerProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Get filter parameters
            String categoryIdStr = request.getParameter("categoryId");
            String brandIdStr = request.getParameter("brandId");
            String supplierIdStr = request.getParameter("supplierId");
            String pageStr = request.getParameter("page");
            int page = 1;
            int pageSize = 10;
            if (pageStr != null) {
                try {
                    page = Integer.parseInt(pageStr);
                    if (page < 1) page = 1;
                } catch (NumberFormatException e) {
                    page = 1;
                }
            }
            // Convert parameters to Integer (null if empty)
            Integer categoryId = categoryIdStr != null && !categoryIdStr.isEmpty() ? Integer.parseInt(categoryIdStr) : null;
            Integer brandId = brandIdStr != null && !brandIdStr.isEmpty() ? Integer.parseInt(brandIdStr) : null;
            Integer supplierId = supplierIdStr != null && !supplierIdStr.isEmpty() ? Integer.parseInt(supplierIdStr) : null;

            // Get filtered products (paged)
            ProductDAO productDAO = new ProductDAO();
            List<Product> listProducts = productDAO.getFilteredProductsPaged(categoryId, brandId, supplierId, page, pageSize);
            // Lấy tổng số sản phẩm để tính tổng số trang
            List<Product> allFiltered = productDAO.getFilteredProducts(categoryId, brandId, supplierId);
            int totalProducts = allFiltered.size();
            int totalPage = (int) Math.ceil((double) totalProducts / pageSize);

            // Get all categories, brands, and suppliers for the filter dropdowns
            CategoryDAO categoryDAO = new CategoryDAO();
            BrandDAO brandDAO = new BrandDAO();
            SupplierDAO supplierDAO = new SupplierDAO();

            List<Category> categories = categoryDAO.getAllCategories();
            List<Brand> brands = brandDAO.getAllBrands();
            List<Supplier> suppliers = supplierDAO.getAllSuppliers();

            // Set attributes for the JSP
            request.setAttribute("listProducts", listProducts);
            request.setAttribute("categories", categories);
            request.setAttribute("brands", brands);
            request.setAttribute("suppliers", suppliers);
            request.setAttribute("page", page);
            request.setAttribute("totalPage", totalPage);

            // Forward to the JSP
            request.getRequestDispatcher("ManagerShop.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in ManagerProductServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
} 