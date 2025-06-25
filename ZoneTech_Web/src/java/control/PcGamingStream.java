package control;

import dao.ProductDAO;
import entity.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/pc-gaming-stream")
public class PcGamingStream extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        ProductDAO productDAO = new ProductDAO();
        String pcGamingCategoryId = request.getParameter("id"); // Get id from Danh mục sản phẩm
        System.out.println("id của PC Gaming: " + pcGamingCategoryId);
        
        List<Product> pcGamingProducts = productDAO.getProductsByCategoryId(Integer.parseInt(pcGamingCategoryId));
        request.setAttribute("categoryName", "PC Gaming");
        request.setAttribute("productList", pcGamingProducts);
        request.getRequestDispatcher("DetailCategory.jsp").forward(request, response);
    }
} 