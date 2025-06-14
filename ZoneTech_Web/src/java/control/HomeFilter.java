/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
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
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import java.util.ArrayList;
import java.util.stream.Collectors;

/**
 *
 * @author admin
 */
@WebServlet(name = "HomeFilter", urlPatterns = {"/home-filter"})
public class HomeFilter extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Lấy các tham số lọc từ request
        String category = request.getParameter("category");
        String brand = request.getParameter("brand");
        String supplier = request.getParameter("supplier");
        String priceRange = request.getParameter("price");

// Khởi tạo các DAO để truy xuất dữ liệu
        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();
        BrandDAO brandDAO = new BrandDAO();
        SupplierDAO supplierDAO = new SupplierDAO();

// Lấy danh sách đầy đủ để hiển thị trong bộ lọc
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.setAttribute("brands", brandDAO.getAllBrands());
        request.setAttribute("suppliers", supplierDAO.getAllSuppliers());

// Lọc sản phẩm theo điều kiện
        List<Product> filteredProducts = productDAO.getAllProducts().stream().filter(product -> {
            boolean match = true;

            if (category != null && !category.isEmpty()) {
                match &= product.getCategory_id() == Integer.parseInt(category);
            }

            if (brand != null && !brand.isEmpty()) {
                match &= product.getBrand_id() == Integer.parseInt(brand);
            }

            if (supplier != null && !supplier.isEmpty()) {
                match &= product.getSupplier_id() == Integer.parseInt(supplier);
            }

            if (priceRange != null && !priceRange.isEmpty()) {
                String[] prices = priceRange.split("-");
                double min = Double.parseDouble(prices[0]);
                double max = Double.parseDouble(prices[1]);
                match &= product.getPrice() >= min && product.getPrice() <= max;
            }

            return match;
        }).collect(Collectors.toList());

// Truyền dữ liệu và chuyển tiếp sang JSP
        request.setAttribute("listProducts", filteredProducts);
        request.setAttribute("selectedCategory", category);
        request.setAttribute("selectedBrand", brand);
        request.setAttribute("selectedSupplier", supplier);
        request.setAttribute("selectedPrice", priceRange);

        request.getRequestDispatcher("HomeFilter.jsp").forward(request, response);

    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Product Filter Servlet";
    }// </editor-fold>

}
