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
            System.out.println("test manager order: " + orderId);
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
                    // Không thêm gì vào mảng nếu product null
                    continue;
                }
                List<ProductImage> imgs = imageDAO.getImagesByProductId(item.getProductId());
                String imgUrl = imgs != null && !imgs.isEmpty() ? imgs.get(0).getImage_url() : null;
                
                // Chỉ thêm vào mảng nếu product hợp lệ
                java.util.Map<String, Object> productInfo = new java.util.LinkedHashMap<>();
                productInfo.put("name", p.getName());
                productInfo.put("image", imgUrl);
                productInfo.put("quantity", item.getQuantity());
                productInfo.put("price", item.getPrice());
                products.add(productInfo);
                
                System.out.println("Added product: " + p.getName() + " with quantity: " + item.getQuantity());
            }
            // Không cần removeIf nữa vì chỉ thêm sản phẩm hợp lệ
            System.out.println("Final products list size: " + products.size());
            java.util.Map<String, Object> result = new java.util.LinkedHashMap<>();
            result.put("orderId", (order != null && order.getOrderId() != 0) ? order.getOrderId() : null);
            result.put("userName", (order != null && order.getUserName() != null) ? order.getUserName() : "");
            result.put("status", (order != null && order.getStatus() != null) ? order.getStatus() : "");
            result.put("totalPrice", (order != null && order.getTotalPrice() != 0) ? order.getTotalPrice() : 0);
            result.put("products", products);
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().print(new Gson().toJson(result));
            return;
        } else if ("shippingmanage".equals(service)) {
            // Hiển thị trang quản lý vận chuyển với nhiều tab
            OrderDao orderDao = new OrderDao();
            List<OrderWithUserInfo> readyToShipNotAssigned = orderDao.getReadyToShipOrdersNotAssigned();
            List<OrderWithUserInfo> assignedConfirmedOrders = orderDao.getConfirmedOrdersAssigned();
            List<OrderWithUserInfo> packedOrders = orderDao.getOrdersWithUserInfoPacked();
            List<OrderWithUserInfo> readyToShipOrders = orderDao.getOrdersWithUserInfoReadyToShip();
            List<OrderWithUserInfo> shippingOrders = orderDao.getOrdersWithUserInfoByStatus("Shipping");
            List<OrderWithUserInfo> deliveredOrders = orderDao.getOrdersWithUserInfoByStatus("Delivered");
            // Lấy danh sách shipper
            dao.DAOUser userDao = new dao.DAOUser();
            List<entity.account> shippers = userDao.getAllShippers();
            request.setAttribute("readyToShipNotAssigned", readyToShipNotAssigned);
            request.setAttribute("assignedConfirmedOrders", assignedConfirmedOrders);
            request.setAttribute("packedOrders", packedOrders);
            request.setAttribute("readyToShipOrders", readyToShipOrders);
            request.setAttribute("shippingOrders", shippingOrders);
            request.setAttribute("deliveredOrders", deliveredOrders);
            request.setAttribute("shippers", shippers);
            request.getRequestDispatcher("Manager/ShippingManagement.jsp").forward(request, response);
        } else if ("assignShipper".equals(service)) {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            int shipperId = Integer.parseInt(request.getParameter("shipperId"));
            dao.DeliveryOrderDAO deliveryOrderDAO = new dao.DeliveryOrderDAO();
            boolean success = deliveryOrderDAO.assignShipperToOrder(orderId, shipperId);
            
            if (success) {
                // Thêm thông báo thành công vào session
                request.getSession().setAttribute("successMessage", "Đã gán shipper thành công cho đơn hàng #" + orderId);
            } else {
                // Thêm thông báo lỗi vào session
                request.getSession().setAttribute("errorMessage", "Gán shipper thất bại cho đơn hàng #" + orderId);
            }
            
            response.sendRedirect("manager?service=shippingmanage");
            return;
        } else {
            // Hiển thị dashboard mặc định
            OrderDao orderDao = new OrderDao();
            int pendingCount = orderDao.getOrderCountByStatus("Pending");
            int confirmedCount = orderDao.getOrderCountByStatus("Confirmed");
            int deliveredCount = orderDao.getOrderCountByStatus("Delivered");
            int canceledCount = orderDao.getOrderCountByStatus("Cancelled");
            List<OrderWithUserInfo> allOrdersWithUserInfo = orderDao.getAllOrdersWithUserInfo();
            
            
            // Thêm số liệu vận chuyển
            dao.DeliveryOrderDAO deliveryOrderDAO = new dao.DeliveryOrderDAO();
            int unassignedConfirmedCount = deliveryOrderDAO.countUnassignedConfirmedOrders();
            int shippingCount = deliveryOrderDAO.countShippingOrders();
            int deliveredShippingCount = orderDao.getOrderCountByStatus("Delivered");
            request.setAttribute("pendingCount", pendingCount);
            request.setAttribute("confirmedCount", confirmedCount);
            request.setAttribute("deliveredCount", deliveredCount);
            request.setAttribute("canceledCount", canceledCount);
            request.setAttribute("allOrders", allOrdersWithUserInfo);
            request.setAttribute("unassignedConfirmedCount", unassignedConfirmedCount);
            request.setAttribute("shippingCount", shippingCount);
            request.setAttribute("deliveredShippingCount", deliveredShippingCount);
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
            // Không còn cho phép cập nhật trạng thái đơn hàng từ Manager
            out.print("{\"success\":false,\"message\":\"Chức năng cập nhật trạng thái đơn hàng đã bị vô hiệu hóa!\"}");
        } catch (Exception e) {
            response.getWriter().print("{\"success\":false,\"message\":\"Lỗi hệ thống!\"}");
        }
    }
} 