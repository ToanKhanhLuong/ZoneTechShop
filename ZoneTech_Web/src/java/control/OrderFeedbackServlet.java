package control;

import dao.OrderDao;
import dao.OrderItemDao;
import dao.FeedbackDAO;
import dao.ProductDAO;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "OrderFeedbackServlet", urlPatterns = {"/OrderFeedbackServlet"})
public class OrderFeedbackServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdParam = request.getParameter("orderId");
        HttpSession session = request.getSession();
        entity.account user = (entity.account) session.getAttribute("acc");
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        if (orderIdParam == null) {
            response.sendRedirect("orderView");
            return;
        }
        try {
            int orderId = Integer.parseInt(orderIdParam);
            OrderDao orderDao = new OrderDao();
            OrderItemDao orderItemDao = new OrderItemDao();
            ProductDAO productDao = new ProductDAO();
            Order order = orderDao.getOrderById(orderId);
            if (order == null || order.getUserId() != user.getUser_id()) {
                response.sendRedirect("orderView");
                return;
            }
            List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
            List<Product> products = new ArrayList<>();
            for (OrderItem item : orderItems) {
                Product product = productDao.getProductById(item.getProductId());
                if (product != null) {
                    products.add(product);
                }
            }
            request.setAttribute("products", products);
            request.setAttribute("order_id", orderId);
            request.getRequestDispatcher("OrderFeedback.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("orderView");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdParam = request.getParameter("order_id");
        HttpSession session = request.getSession();
        entity.account user = (entity.account) session.getAttribute("acc");
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        if (orderIdParam == null) {
            response.sendRedirect("orderView");
            return;
        }
        try {
            int orderId = Integer.parseInt(orderIdParam);
            OrderItemDao orderItemDao = new OrderItemDao();
            List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
            FeedbackDAO feedbackDAO = new FeedbackDAO();
            for (OrderItem item : orderItems) {
                int productId = item.getProductId();
                String ratingStr = request.getParameter("rating_" + productId);
                String comment = request.getParameter("comment_" + productId);
                if (ratingStr != null && !ratingStr.isEmpty()) {
                    int rating = Integer.parseInt(ratingStr);
                    feedbackDAO.insertProductFeedback(user.getUser_id(), productId, comment, rating);
                }
            }
            request.setAttribute("msg", "Đã gửi đánh giá thành công!");
            response.sendRedirect("orderView");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Có lỗi xảy ra khi gửi đánh giá!");
            response.sendRedirect("orderView");
        }
    }
} 