package control;

import dao.OrderDao;
import dao.OrderItemDao;
import dao.ProductDAO;
import entity.Order;
import entity.OrderItem;
import entity.Product;
import entity.account;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name="OrderDetailServlet", urlPatterns={"/orderDetail"})
public class OrderDetailServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        HttpSession session = request.getSession();
        account user = (account) session.getAttribute("acc");
        
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        String orderIdParam = request.getParameter("orderId");
        if (orderIdParam == null || orderIdParam.trim().isEmpty()) {
            response.sendRedirect("orderView");
            return;
        }
        
        String action = request.getParameter("action");
        try {
            int orderId = Integer.parseInt(orderIdParam);
            
            System.out.println("🔍 [OrderDetailServlet] Getting details for order ID: " + orderId);
            
            OrderDao orderDao = new OrderDao();
            OrderItemDao orderItemDao = new OrderItemDao();
            ProductDAO productDao = new ProductDAO();
            
            // Lấy thông tin đơn hàng
            Order order = orderDao.getOrderById(orderId);
            
            if (order == null) {
                System.out.println("❌ [OrderDetailServlet] Order not found for ID: " + orderId);
                request.setAttribute("error", "Không tìm thấy đơn hàng");
                request.getRequestDispatcher("OrderView.jsp").forward(request, response);
                return;
            }
            
            // Kiểm tra xem đơn hàng có thuộc về user hiện tại không
            if (order.getUserId() != user.getUser_id()) {
                request.setAttribute("error", "Bạn không có quyền xem đơn hàng này");
                request.getRequestDispatcher("OrderView.jsp").forward(request, response);
                return;
            }
            
            // Handle cancel order action
            if ("cancelOrder".equals(action) && "Pending".equals(order.getStatus())) {
                boolean cancelled = orderDao.updateOrderStatus(orderId, "Cancelled");
                if (cancelled) {
                    request.setAttribute("message", "Đơn hàng đã được huỷ thành công.");
                } else {
                    request.setAttribute("error", "Không thể huỷ đơn hàng. Vui lòng thử lại.");
                }
                // Reload order after update
                order = orderDao.getOrderById(orderId);
            }

            // Handle confirm received action
            if ("confirmReceived".equals(action)) {
                dao.DeliveryOrderDAO deliveryOrderDAO = new dao.DeliveryOrderDAO();
                boolean confirmed = deliveryOrderDAO.updateShippingStatus(orderId, "Delivered");
                if (confirmed) {
                    request.setAttribute("message", "Cảm ơn bạn đã xác nhận đã nhận hàng!");
                } else {
                    request.setAttribute("error", "Không thể xác nhận nhận hàng. Vui lòng thử lại.");
                }
            }
            
            // Lấy danh sách order items
            List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
            System.out.println("📦 [OrderDetailServlet] Found " + orderItems.size() + " order items");
            
            // Lấy thông tin sản phẩm cho mỗi order item
            List<Product> products = new ArrayList<>();
            for (OrderItem item : orderItems) {
                System.out.println("🔍 [OrderDetailServlet] Getting product for product ID: " + item.getProductId());
                Product product = productDao.getProductById(item.getProductId());
                if (product != null) {
                    products.add(product);
                    System.out.println("✅ [OrderDetailServlet] Found product: " + product.getName());
                } else {
                    System.out.println("❌ [OrderDetailServlet] Product not found for ID: " + item.getProductId());
                }
            }
            
            System.out.println("📦 [OrderDetailServlet] Total products found: " + products.size());
            
            // Set attributes cho JSP
            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("products", products);
            
            request.getRequestDispatcher("OrderDetail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID đơn hàng không hợp lệ");
            request.getRequestDispatcher("OrderView.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra khi tải chi tiết đơn hàng");
            request.getRequestDispatcher("OrderView.jsp").forward(request, response);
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
        return "Servlet để hiển thị chi tiết đơn hàng";
    }
} 