package control;

import dao.ProductDAO;
import entity.Product;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.SpecTypeDAO;
import entity.SpecType;
import java.util.HashMap;
import java.util.Map;
import dao.BrandDAO;
import entity.Brand;

@WebServlet(name = "PCConfig", urlPatterns = {"/pc-config"})
public class PCConfig extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        
        // Use a List to allow adding the same product multiple times
        List<Product> selectedComponents = (List<Product>) session.getAttribute("selectedComponents");
        if (selectedComponents == null) {
            selectedComponents = new ArrayList<>();
            session.setAttribute("selectedComponents", selectedComponents);
        }

        ProductDAO productDAO = new ProductDAO();
        SpecTypeDAO specTypeDAO = new SpecTypeDAO();
        BrandDAO brandDAO = new BrandDAO();
        List<SpecType> specTypes = specTypeDAO.getAllSpecTypes();
        List<Brand> brands = brandDAO.getAllBrands();

        // Lấy tham số lọc mới
        String sort = request.getParameter("sort");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");
        String specTypeIdStr = request.getParameter("specTypeId");
        String brandIdStr = request.getParameter("brandId");
        Double minPrice = null;
        Double maxPrice = null;
        Integer specTypeId = null;
        Integer brandId = null;
        try {
            if (minPriceStr != null && !minPriceStr.isEmpty()) minPrice = Double.parseDouble(minPriceStr);
            if (maxPriceStr != null && !maxPriceStr.isEmpty()) maxPrice = Double.parseDouble(maxPriceStr);
            if (specTypeIdStr != null && !specTypeIdStr.isEmpty()) specTypeId = Integer.parseInt(specTypeIdStr);
            if (brandIdStr != null && !brandIdStr.isEmpty()) brandId = Integer.parseInt(brandIdStr);
        } catch (NumberFormatException e) { /* ignore */ }

        boolean isAll = (specTypeId == null);
        Map<Integer, List<Product>> productsBySpecType = new HashMap<>();
        List<Product> filteredProducts = new ArrayList<>();
        if (isAll) {
            for (SpecType type : specTypes) {
                if (type.getSpec_type_id() >= 1 && type.getSpec_type_id() <= 9) {
                    List<Product> list = productDAO.getFilteredProductsForPCConfig(type.getSpec_type_id(), minPrice, maxPrice, sort, brandId);
                    productsBySpecType.put(type.getSpec_type_id(), list);
                }
            }
        } else {
            filteredProducts = productDAO.getFilteredProductsForPCConfig(specTypeId, minPrice, maxPrice, sort, brandId);
        }

        double totalPrice = 0;
        for (Product p : selectedComponents) {
            totalPrice += p.getPrice();
        }

        request.setAttribute("selectedComponents", selectedComponents);
        request.setAttribute("totalPrice", totalPrice);
        request.setAttribute("sort", sort);
        request.setAttribute("minPrice", minPriceStr);
        request.setAttribute("maxPrice", maxPriceStr);
        request.setAttribute("specTypes", specTypes);
        request.setAttribute("specTypeId", specTypeIdStr);
        request.setAttribute("isAll", isAll);
        request.setAttribute("productsBySpecType", productsBySpecType);
        request.setAttribute("filteredProducts", filteredProducts);
        request.setAttribute("brands", brands);
        request.setAttribute("brandId", brandIdStr);

        request.getRequestDispatcher("PCConfig.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<Product> selectedComponents = (List<Product>) session.getAttribute("selectedComponents");
        if (selectedComponents == null) {
            selectedComponents = new ArrayList<>();
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            try {
                int productId = Integer.parseInt(request.getParameter("productId"));
                ProductDAO productDAO = new ProductDAO();
                Product product = productDAO.getProductById(productId);
                if (product != null) {
                    selectedComponents.add(product);
                }
            } catch (NumberFormatException e) {
                System.err.println("Invalid product ID format: " + e.getMessage());
            }
        } else if ("remove".equals(action)) {
            try {
                int index = Integer.parseInt(request.getParameter("index"));
                // Check if index is valid
                if (index >= 0 && index < selectedComponents.size()) {
                    selectedComponents.remove(index);
                }
            } catch (NumberFormatException e) {
                System.err.println("Invalid index format: " + e.getMessage());
            }
        }

        session.setAttribute("selectedComponents", selectedComponents);
        response.sendRedirect("pc-config");
    }

    @Override
    public String getServletInfo() {
        return "PC Configuration Servlet";
    }
} 