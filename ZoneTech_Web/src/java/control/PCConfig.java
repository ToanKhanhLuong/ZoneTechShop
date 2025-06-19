package control;

import dao.ProductDAO;
import entity.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "PCConfig", urlPatterns = {"/pc-config"})
public class PCConfig extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        ProductDAO productDAO = new ProductDAO();
        
        // Get all products from category ID 5 (PC Components)
        List<Product> components = productDAO.getProductsByCategoryId(6);
        
        // Set the components list as an attribute to be used in the JSP
        request.setAttribute("components", components);
        
        // Forward to the PCConfig.jsp page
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
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "PC Configuration Servlet";
    }
} 