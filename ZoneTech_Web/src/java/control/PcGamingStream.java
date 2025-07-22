package control;

import dao.ProductDAO;
import dao.CategoryDAO;
import entity.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/pc-gaming-stream")
public class PcGamingStream extends HttpServlet {
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        ProductDAO productDAO = new ProductDAO();
        String pcGamingCategoryId = request.getParameter("id"); // Get id from Danh mục sản phẩm
        System.out.println("id của PC Gaming: " + pcGamingCategoryId);
        
        List<Product> pcGamingProducts = productDAO.getProductsByCategoryId(Integer.parseInt(pcGamingCategoryId));
        CategoryDAO categoryDAO = new CategoryDAO();
        String categoryName = "";
        try {
            int catId = Integer.parseInt(pcGamingCategoryId);
            entity.Category category = categoryDAO.getCategoryById(catId);
            if (category != null) {
                categoryName = category.getName();
            }
        } catch (Exception e) {
            System.out.println("Error getting category name: " + e.getMessage());
        }
        request.setAttribute("categoryName", categoryName);
        request.setAttribute("productList", pcGamingProducts);
        request.getRequestDispatcher("DetailCategory.jsp").forward(request, response);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        processRequest(request, response);
    }
} 