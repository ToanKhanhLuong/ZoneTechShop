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

@WebServlet(name = "ManagerProductServlet", urlPatterns = {"/manager-product"})
public class ManagerProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ProductDAO productDAO = new ProductDAO();
            List<Product> listProducts = productDAO.getAllProducts();
            
            request.setAttribute("listProducts", listProducts);
            request.getRequestDispatcher("ManagerShop.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in ManagerProductServlet: " + e.getMessage());
            response.sendRedirect("error.jsp"); // Bạn cần tạo trang error.jsp
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
} 