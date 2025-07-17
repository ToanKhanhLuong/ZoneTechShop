package control;

import dao.DeliveryOrderDAO;
import entity.DeliveryOrder;
import entity.account;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ShipperConsoleControl", urlPatterns = {"/shipper-console"})
public class ShipperConsoleControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession();
        account acc = (account) session.getAttribute("acc");

        // Kiểm tra đăng nhập và quyền shipper
        if (acc == null || acc.getRole_id() != 2) {
            response.sendRedirect("Login.jsp");
            return;
        }

        try {
            DeliveryOrderDAO deliveryOrderDAO = new DeliveryOrderDAO();
            
            // Lấy danh sách đơn hàng của shipper
            List<DeliveryOrder> deliveryOrders = deliveryOrderDAO.getDeliveryOrdersByShipperId(acc.getUser_id());
            request.setAttribute("deliveryOrders", deliveryOrders);
            
            // Forward đến ShipperConsole.jsp
            request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
            
        } catch (Exception e) {
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
        }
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
        return "Shipper Console Control Servlet";
    }
} 