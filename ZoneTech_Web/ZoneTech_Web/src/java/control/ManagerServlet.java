package control;

import dao.OrderDao;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import entity.Order;
import entity.OrderWithUserInfo;
import java.io.PrintWriter;
import dao.OrderItemDao;
import dao.ProductDAO;
import dao.ProductImageDAO;
import entity.OrderItem;
import entity.Product;
import entity.ProductImage;
import com.google.gson.Gson;
import java.util.ArrayList;

@WebServlet(name = "ManagerServlet", urlPatterns = {"/manager"})
public class ManagerServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String service = request.getParameter("service");
        
        if ("ordermanage".equals(service)) {
            // Hiển thị trang quản lý đơn hàng
            OrderDao orderDao = new OrderDao();
            List<OrderWithUserInfo> allOrdersWithUserInfo = orderDao.getAllOrdersWithUserInfo();
            request.setAttribute("allOrders", allOrdersWithUserInfo);
            request.getRequestDispatcher("Manager/OrderManagement.jsp").forward(request, response);
        } else if ("orderdetail".equals(service)) {
            // API trả về JSON chi tiết đơn hàng
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            OrderDao orderDao = new OrderDao();
            OrderWithUserInfo order = orderDao.getAllOrdersWithUserInfo().stream().filter(o -> o.getOrderId() == orderId).findFirst().orElse(null);
            OrderItemDao orderItemDao = new OrderItemDao();
            ProductDAO productDAO = new ProductDAO();
            ProductImageDAO imageDAO = new ProductImageDAO();
            List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(orderId);
            System.out.println("Test Order: " + items);
            List<Object> products = new ArrayList<>();
            for (OrderItem item : items) {
                Product p = productDAO.getProductById(item.getProductId());
                if (p == null) {
                    System.out.println("Product null for productId: " + item.getProductId());
                    continue;
                }
                List<ProductImage> imgs = imageDAO.getImagesByProductId(item.getProductId());
                String imgUrl = imgs != null && !imgs.isEmpty() ? imgs.get(0).getImage_url() : null;
                products.add(new java.util.LinkedHashMap<String, Object>() {{
                    put("name", p.getName());
                    put("image", imgUrl);
                    put("quantity", item.getQuantity());
                    put("price", item.getPrice());
                }});
            }
            // Lọc lại mảng để loại bỏ null nếu có
            products.removeIf(java.util.Objects::isNull);
            java.util.Map<String, Object> result = new java.util.LinkedHashMap<>();
            result.put("orderId", orderId);
            result.put("userName", order != null ? order.getUserName() : "");
            result.put("status", order != null ? order.getStatus() : "");
            result.put("totalPrice", order != null ? order.getTotalPrice() : 0);
            result.put("products", products);
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().print(new Gson().toJson(result));
            return;
        } else {
            // Hiển thị dashboard mặc định
            OrderDao orderDao = new OrderDao();
            int pendingCount = orderDao.getOrderCountByStatus("Pending");
            int confirmedCount = orderDao.getOrderCountByStatus("Confirmed");
            int deliveredCount = orderDao.getOrderCountByStatus("Delivered");
            int canceledCount = orderDao.getOrderCountByStatus("Cancelled");
            List<OrderWithUserInfo> allOrdersWithUserInfo = orderDao.getAllOrdersWithUserInfo();
            request.setAttribute("pendingCount", pendingCount);
            request.setAttribute("confirmedCount", confirmedCount);
            request.setAttribute("deliveredCount", deliveredCount);
            request.setAttribute("canceledCount", canceledCount);
            request.setAttribute("allOrders", allOrdersWithUserInfo);
            request.getRequestDispatcher("Manager/Manager.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderIdStr = request.getParameter("orderId");
        String status = request.getParameter("status");
        response.setContentType("application/json;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            if (orderIdStr == null || status == null) {
                out.print("{\"success\":false,\"message\":\"Thiếu tham số!\"}");
                return;
            }
            int orderId = Integer.parseInt(orderIdStr);
            OrderDao dao = new OrderDao();
            boolean ok = dao.updateOrderStatus(orderId, status);
            if (ok) {
                out.print("{\"success\":true}");
            } else {
                out.print("{\"success\":false,\"message\":\"Cập nhật thất bại!\"}");
            }
        } catch (Exception e) {
            response.getWriter().print("{\"success\":false,\"message\":\"Lỗi hệ thống!\"}");
        }
    }
} 