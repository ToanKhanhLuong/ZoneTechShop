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
        
        // Lấy tham số lọc/sắp xếp từ request
        String sort = request.getParameter("sort");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");
        Double minPrice = null;
        Double maxPrice = null;
        try {
            if (minPriceStr != null && !minPriceStr.isEmpty()) minPrice = Double.parseDouble(minPriceStr);
            if (maxPriceStr != null && !maxPriceStr.isEmpty()) maxPrice = Double.parseDouble(maxPriceStr);
        } catch (NumberFormatException e) { /* ignore */ }
        // Lấy sản phẩm theo filter mới
        List<Product> availableComponents = productDAO.getProductsByCategoryIdWithFilter(6, minPrice, maxPrice, sort);
        
        double totalPrice = 0;
        for (Product p : selectedComponents) {
            totalPrice += p.getPrice();
        }

        request.setAttribute("availableComponents", availableComponents);
        request.setAttribute("selectedComponents", selectedComponents);
        request.setAttribute("totalPrice", totalPrice);
        request.setAttribute("sort", sort);
        request.setAttribute("minPrice", minPriceStr);
        request.setAttribute("maxPrice", maxPriceStr);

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