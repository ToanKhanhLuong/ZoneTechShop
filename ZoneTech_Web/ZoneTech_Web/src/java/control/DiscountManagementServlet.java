package control;

import dao.DiscountDAO;
import entity.Discount;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "DiscountManagementServlet", urlPatterns = { "/discount-management" })
public class DiscountManagementServlet extends HttpServlet {
    
    

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy danh sách tất cả discount
            DiscountDAO discountDAO = new DiscountDAO();
            List<Discount> discounts = discountDAO.getAllDiscounts();

            // Set danh sách vào request attribute
            request.setAttribute("discounts", discounts);

            // Forward đến trang JSP
            request.getRequestDispatcher("DiscountManagement.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Lỗi khi tải danh sách discount: " + e.getMessage());
            request.getRequestDispatcher("DiscountManagement.jsp").forward(request, response);
        }
    }
    
    

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect về GET để tránh form resubmission
        doGet(request, response);
    }
}

