package control;

import dao.OrderDao;
import dao.OrderItemDao;
import dao.ProductDAO;
import dao.FeedbackDAO;
import dao.DeliveryOrderDAO;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import entity.account;
import entity.Feedback;
import entity.DeliveryOrder;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name="OrderViewServlet", urlPatterns={"/orderView"})
public class OrderViewServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        account user = (account) session.getAttribute("acc");
        
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        try {
            OrderDao orderDao = new OrderDao();
            OrderItemDao orderItemDao = new OrderItemDao();
            ProductDAO productDao = new ProductDAO();
            
            System.out.println("🔍 [OrderViewServlet] Getting orders for user ID: " + user.getUser_id());
            
            // Lấy danh sách đơn hàng của user
            List<Order> orders = orderDao.getOrdersByUserId(user.getUser_id());
            System.out.println("📦 [OrderViewServlet] Found " + orders.size() + " orders");
            
            // Tạo map để lưu trữ order items cho mỗi order
            Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();
            Map<Integer, List<Product>> orderProductsMap = new HashMap<>();
            
            // Lấy order items và products cho mỗi order
            for (Order order : orders) {
                System.out.println("🔍 [OrderViewServlet] Processing order ID: " + order.getOrderId());
                
                List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                orderItemsMap.put(order.getOrderId(), orderItems);
                
                List<Product> products = new ArrayList<>();
                for (OrderItem item : orderItems) {
                    Product product = productDao.getProductById(item.getProductId());
                    if (product != null) {
                        products.add(product);
                    }
                }
                orderProductsMap.put(order.getOrderId(), products);
            }
            
            // Đếm số lượng đơn hàng theo trạng thái
            Map<String, Integer> statusCounts = new HashMap<>();
            statusCounts.put("all", orders.size());
            statusCounts.put("waiting", 0);
            statusCounts.put("confirmed", 0);
            statusCounts.put("shipping", 0);
            statusCounts.put("completed", 0);
            statusCounts.put("cancelled", 0);
            statusCounts.put("userconfirmed", 0);
            
            
            for (Order order : orders) {
                String status = order.getStatus();
                if (status.equals("Pending") || status.equals("Waiting")) {
                    statusCounts.put("waiting", statusCounts.get("waiting") + 1);
                } else if (status.equals("Confirmed")) {
                    statusCounts.put("confirmed", statusCounts.get("confirmed") + 1);
                } else if (status.equals("Shipping") || status.equals("Delivering")) {
                    statusCounts.put("shipping", statusCounts.get("shipping") + 1);
                } else if (status.equals("Completed") || status.equals("Delivered")) {
                    statusCounts.put("completed", statusCounts.get("completed") + 1);
                } else if (status.equals("Cancelled") || status.equals("Canceled")) {
                    statusCounts.put("cancelled", statusCounts.get("cancelled") + 1);
                } else if(status.equals("UserConfirmed")) {
                    statusCounts.put("userconfirmed", statusCounts.get("userconfirmed") + 1);
                }
            }
            
            // Set attributes cho JSP
            request.setAttribute("orders", orders);
            request.setAttribute("orderItemsMap", orderItemsMap);
            request.setAttribute("orderProductsMap", orderProductsMap);
            request.setAttribute("statusCounts", statusCounts);

            // Lấy feedbacks của user cho các sản phẩm trong các đơn hàng hoàn thành
            FeedbackDAO feedbackDAO = new FeedbackDAO();
            Map<Integer, Feedback> feedbacksByProductId = new HashMap<>();
            for (Order order : orders) {
                if (order.getStatus().equals("Completed") || order.getStatus().equals("Delivered")) {
                    List<OrderItem> orderItems = orderItemsMap.get(order.getOrderId());
                    if (orderItems != null) {
                        for (OrderItem item : orderItems) {
                            Feedback fb = feedbackDAO.getFeedbackByUserAndProduct(user.getUser_id(), item.getProductId());
                            if (fb != null) {
                                feedbacksByProductId.put(item.getProductId(), fb);
                            }
                        }
                    }
                }
            }
            request.setAttribute("feedbacksByProductId", feedbacksByProductId);
            
            // Lấy thông tin delivery order cho các đơn hàng đã hủy
            DeliveryOrderDAO deliveryOrderDAO = new DeliveryOrderDAO();
            Map<Integer, DeliveryOrder> deliveryOrdersMap = new HashMap<>();
            for (Order order : orders) {
                if (order.getStatus().equals("Cancelled") || order.getStatus().equals("Canceled")) {
                    DeliveryOrder deliveryOrder = deliveryOrderDAO.getDeliveryOrderByOrderId(order.getOrderId());
                    if (deliveryOrder != null) {
                        deliveryOrdersMap.put(order.getOrderId(), deliveryOrder);
                    }
                }
            }
            request.setAttribute("deliveryOrdersMap", deliveryOrdersMap);
            
            System.out.println("✅ [OrderViewServlet] Forwarding to OrderView.jsp");
            request.getRequestDispatcher("OrderView.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("❌ [OrderViewServlet] Error: " + e.getMessage());
            e.printStackTrace();
            
            // Tạo response đơn giản thay vì forward
            response.setContentType("text/html;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                out.println("<!DOCTYPE html>");
                out.println("<html>");
                out.println("<head>");
                out.println("<title>Lỗi</title>");
                out.println("<link rel='stylesheet' href='css/bootstrap.min.css'/>");
                out.println("</head>");
                out.println("<body>");
                out.println("<div class='container mt-4'>");
                out.println("<h2>Có lỗi xảy ra khi tải danh sách đơn hàng</h2>");
                out.println("<p>Chi tiết lỗi: " + e.getMessage() + "</p>");
                out.println("<a href='HomePage.jsp' class='btn btn-primary'>Quay về trang chủ</a>");
                out.println("</div>");
                out.println("</body>");
                out.println("</html>");
            }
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
        return "Servlet để hiển thị danh sách đơn hàng của user";
    }
} 