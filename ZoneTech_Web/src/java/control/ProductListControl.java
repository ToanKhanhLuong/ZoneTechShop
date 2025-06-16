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

@WebServlet(name="ProductListControl", urlPatterns={"/productList"})
public class ProductListControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        // Get products for category ID 1 (PC Gaming)
        ProductDAO productDAO = new ProductDAO();
        
        List<Product> pcGamingProducts = productDAO.getProductsByCategoryId(1);
        
        // Set the product list as a request attribute
        request.setAttribute("pcGamingProducts", pcGamingProducts);
        
        // Forward the request to HomePage.jsp
        request.getRequestDispatcher("HomePage.jsp").forward(request, response);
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
        return "Product List Control Servlet";
    }
} 