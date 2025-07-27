package control;

import dao.OrderDao;
import dao.OrderItemDao;
import dao.FeedbackDAO;
import dao.ProductDAO;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import entity.Feedback;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.nio.file.Paths;
import java.io.File;

@WebServlet(name = "OrderFeedbackServlet", urlPatterns = {"/OrderFeedbackServlet"})
@MultipartConfig(fileSizeThreshold=1024*1024*2, // 2MB
                 maxFileSize=1024*1024*10,      // 10MB
                 maxRequestSize=1024*1024*50)   // 50MB
public class OrderFeedbackServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String orderIdParam = request.getParameter("order_id");
        String productIdParam = request.getParameter("product_id");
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
            FeedbackDAO feedbackDAO = new FeedbackDAO();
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
            // Nếu sửa 1 feedback cụ thể
            if (productIdParam != null) {
                int productId = Integer.parseInt(productIdParam);
                Feedback feedbackOld = feedbackDAO.getFeedbackByUserAndProduct(user.getUser_id(), productId);
                request.setAttribute("feedbackOld", feedbackOld);
                request.setAttribute("editProductId", productId);
            } else {
                // Map feedbacks cho tất cả sản phẩm trong order
                java.util.Map<Integer, Feedback> feedbacksByProductId = new java.util.HashMap<>();
                for (Product product : products) {
                    Feedback fb = feedbackDAO.getFeedbackByUserAndProduct(user.getUser_id(), product.getProduct_id());
                    if (fb != null) {
                        feedbacksByProductId.put(product.getProduct_id(), fb);
                    }
                }
                request.setAttribute("feedbacksByProductId", feedbacksByProductId);
            }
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
            String uploadPath = getServletContext().getRealPath("/uploads/feedback");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            for (OrderItem item : orderItems) {
                int productId = item.getProductId();
                String ratingStr = request.getParameter("rating_" + productId);
                String comment = request.getParameter("comment_" + productId);
                String imageUrl = "";
                Part imagePart = request.getPart("image_" + productId);
                if (imagePart != null && imagePart.getSize() > 0) {
                    String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                    String uniqueFileName = System.currentTimeMillis() + "_" + productId + "_" + fileName;
                    String filePath = uploadPath + File.separator + uniqueFileName;
                    imagePart.write(filePath);
                    imageUrl = "uploads/feedback/" + uniqueFileName;
                }
                if (ratingStr != null && !ratingStr.isEmpty()) {
                    int rating = Integer.parseInt(ratingStr);
                    
                    // Kiểm tra xem feedback đã tồn tại chưa
                    Feedback existingFeedback = feedbackDAO.getFeedbackByUserAndProduct(user.getUser_id(), productId);
                    boolean success;
                    
                    if (existingFeedback != null) {
                        // Nếu đã có feedback thì update
                        success = feedbackDAO.updateProductFeedback(user.getUser_id(), productId, comment, rating, imageUrl);
                    } else {
                        // Nếu chưa có thì insert mới
                        success = feedbackDAO.insertProductFeedback(user.getUser_id(), productId, comment, rating, imageUrl);
                    }
                    
                    if (!success) {
                        throw new Exception("Failed to save feedback for product ID: " + productId);
                    }
                }
            }
            // Lưu thông báo thành công vào session
            session.setAttribute("msg", "Đã cập nhật đánh giá thành công!");
            response.sendRedirect("orderView");
        } catch (Exception e) {
            e.printStackTrace();
            // Lưu thông báo lỗi vào session
            session.setAttribute("msg", "Có lỗi xảy ra: " + e.getMessage());
            response.sendRedirect("orderView");
        }
    }
} 