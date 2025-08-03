package control;

import dao.ManagerNotificationDAO;
import dao.OrderDao;
import entity.ManagerNotification;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.google.gson.Gson;
import com.google.gson.JsonObject;

/**
 * Servlet để xử lý các thao tác với ManagerNotification
 */
@WebServlet(name="ManagerNotificationServlet", urlPatterns={"/manager-notification"})
public class ManagerNotificationServlet extends HttpServlet {

    private ManagerNotificationDAO notificationDAO;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        notificationDAO = new ManagerNotificationDAO();
        gson = new Gson();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        // Set UTF-8 encoding for request and response
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        try {
            String action = request.getParameter("action");
            
            if ("get-pending".equals(action)) {
                getPendingNotifications(request, response);
            } else if ("acknowledge".equals(action)) {
                acknowledgeNotification(request, response);
            } else if ("resolve".equals(action)) {
                resolveNotification(request, response);
            } else if ("get-count".equals(action)) {
                getPendingCount(request, response);
            } else if ("create".equals(action)) {
                createNotification(request, response);
            } else if ("dashboard".equals(action)) {
                showDashboard(request, response);
            } else if ("cancel-order".equals(action)) {
                cancelOrder(request, response);
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                sendErrorResponse(response, "Invalid action");
            }
            
        } catch (Exception e) {
            System.err.println("Error in ManagerNotificationServlet: " + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            sendErrorResponse(response, "Internal server error: " + e.getMessage());
        }
    }

    /**
     * Lấy danh sách thông báo pending
     */
    private void getPendingNotifications(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        List<ManagerNotification> notifications = notificationDAO.getPendingNotifications();
        
        JsonObject result = new JsonObject();
        result.addProperty("success", true);
        result.add("notifications", gson.toJsonTree(notifications));
        
        sendJsonResponse(response, result);
    }

    /**
     * Đánh dấu thông báo đã được xem
     */
    private void acknowledgeNotification(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String notificationIdStr = request.getParameter("notificationId");
        
        if (notificationIdStr == null || notificationIdStr.trim().isEmpty()) {
            sendErrorResponse(response, "Missing notificationId");
            return;
        }
        
        try {
            int notificationId = Integer.parseInt(notificationIdStr);
            boolean success = notificationDAO.acknowledgeNotification(notificationId);
            
            JsonObject result = new JsonObject();
            result.addProperty("success", success);
            result.addProperty("message", success ? "Notification acknowledged" : "Failed to acknowledge notification");
            
            sendJsonResponse(response, result);
            
        } catch (NumberFormatException e) {
            sendErrorResponse(response, "Invalid notificationId");
        }
    }

    /**
     * Đánh dấu thông báo đã được xử lý và cập nhật trạng thái đơn hàng thành Confirmed
     */
    private void resolveNotification(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String notificationIdStr = request.getParameter("notificationId");
        String actionNote = request.getParameter("actionNote");
        
        if (notificationIdStr == null || notificationIdStr.trim().isEmpty()) {
            sendErrorResponse(response, "Missing notificationId");
            return;
        }
        
        if (actionNote == null || actionNote.trim().isEmpty()) {
            sendErrorResponse(response, "Missing actionNote");
            return;
        }
        
        try {
            int notificationId = Integer.parseInt(notificationIdStr);
            
            // Lấy thông tin notification để biết orderId
            ManagerNotification notification = notificationDAO.getNotificationById(notificationId);
            if (notification == null) {
                sendErrorResponse(response, "Notification not found");
                return;
            }
            
            // Create OrderDao instance
            OrderDao orderDao = new OrderDao();
            
            // Cập nhật trạng thái đơn hàng thành "Confirmed"
            boolean orderConfirmed = orderDao.updateOrderStatus(notification.getOrderId(), "Confirmed");
            
            // Đánh dấu thông báo đã xử lý
            boolean notificationResolved = notificationDAO.resolveNotification(notificationId, actionNote);
            
            JsonObject result = new JsonObject();
            
            if (orderConfirmed && notificationResolved) {
                result.addProperty("success", true);
                result.addProperty("message", "Order confirmed and notification resolved successfully");
            } else {
                result.addProperty("success", false);
                result.addProperty("message", "Failed to confirm order or resolve notification");
            }
            
            sendJsonResponse(response, result);
            
        } catch (NumberFormatException e) {
            sendErrorResponse(response, "Invalid notificationId");
        }
    }

    /**
     * Lấy số lượng thông báo pending
     */
    private void getPendingCount(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int count = notificationDAO.getPendingNotificationCount();
        
        JsonObject result = new JsonObject();
        result.addProperty("success", true);
        result.addProperty("count", count);
        
        sendJsonResponse(response, result);
    }

    /**
     * Tạo thông báo mới cho Manager
     */
    private void createNotification(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String orderIdStr = request.getParameter("orderId");
        String productIdStr = request.getParameter("productId");
        String productName = request.getParameter("productName");
        String requiredQuantityStr = request.getParameter("requiredQuantity");
        String currentStockStr = request.getParameter("currentStock");
        
        // Debug logging for UTF-8 encoding
        System.out.println("Received productName: " + productName);
        System.out.println("ProductName bytes: " + java.util.Arrays.toString(productName.getBytes("UTF-8")));
        
        if (orderIdStr == null || productIdStr == null || productName == null || 
            requiredQuantityStr == null || currentStockStr == null) {
            sendErrorResponse(response, "Missing required parameters");
            return;
        }
        
        try {
            int orderId = Integer.parseInt(orderIdStr);
            int productId = Integer.parseInt(productIdStr);
            int requiredQuantity = Integer.parseInt(requiredQuantityStr);
            int currentStock = Integer.parseInt(currentStockStr);
            
            ManagerNotification notification = new ManagerNotification();
            notification.setOrderId(orderId);
            notification.setProductId(productId);
            notification.setProductName(productName);
            notification.setRequiredQuantity(requiredQuantity);
            notification.setCurrentStock(currentStock);
            notification.setNotificationType("out_of_stock");
            notification.setStatus("pending");
            notification.setCreatedAt(new java.util.Date());
            
            boolean success = notificationDAO.createNotification(notification);
            
            JsonObject result = new JsonObject();
            result.addProperty("success", success);
            result.addProperty("message", success ? "Notification created successfully" : "Failed to create notification");
            
            sendJsonResponse(response, result);
            
        } catch (NumberFormatException e) {
            sendErrorResponse(response, "Invalid numeric parameters");
        }
    }

    /**
     * Hiển thị dashboard thông báo
     */
    private void showDashboard(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<ManagerNotification> pendingNotifications = notificationDAO.getPendingNotifications();
        List<ManagerNotification> acknowledgedNotifications = notificationDAO.getNotificationsByStatus("acknowledged");
        List<ManagerNotification> resolvedNotifications = notificationDAO.getNotificationsByStatus("resolved");
        List<ManagerNotification> cancelledNotifications = notificationDAO.getNotificationsByStatus("cancelled");
        
        request.setAttribute("pendingNotifications", pendingNotifications);
        request.setAttribute("acknowledgedNotifications", acknowledgedNotifications);
        request.setAttribute("resolvedNotifications", resolvedNotifications);
        request.setAttribute("cancelledNotifications", cancelledNotifications);
        
        request.getRequestDispatcher("Manager/ManagerNotificationDashboard.jsp").forward(request, response);
    }

    /**
     * Huỷ đơn hàng
     */
    private void cancelOrder(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String orderIdStr = request.getParameter("orderId");
        String notificationIdStr = request.getParameter("notificationId");
        String actionNote = request.getParameter("actionNote");
        
        if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
            sendErrorResponse(response, "Missing orderId");
            return;
        }
        
        if (actionNote == null || actionNote.trim().isEmpty()) {
            sendErrorResponse(response, "Missing actionNote");
            return;
        }
        
        try {
            int orderId = Integer.parseInt(orderIdStr);
            int notificationId = notificationIdStr != null ? Integer.parseInt(notificationIdStr) : 0;
            
            // Create OrderDao instance
            OrderDao orderDao = new OrderDao();
            
            // Cập nhật trạng thái đơn hàng thành "Cancelled"
            boolean orderCancelled = orderDao.updateOrderStatus(orderId, "Cancelled");
            
            JsonObject result = new JsonObject();
            
            if (orderCancelled) {
                // Nếu có notificationId, cập nhật thông báo thành cancelled
                if (notificationId > 0) {
                    notificationDAO.cancelNotification(notificationId, actionNote);
                }
                
                result.addProperty("success", true);
                result.addProperty("message", "Order cancelled successfully");
            } else {
                result.addProperty("success", false);
                result.addProperty("message", "Failed to cancel order");
            }
            
            sendJsonResponse(response, result);
            
        } catch (NumberFormatException e) {
            sendErrorResponse(response, "Invalid orderId or notificationId");
        }
    }

    /**
     * Gửi JSON response
     */
    private void sendJsonResponse(HttpServletResponse response, JsonObject json) throws IOException {
        try (PrintWriter out = response.getWriter()) {
            out.print(gson.toJson(json));
            out.flush();
        }
    }

    /**
     * Gửi error response
     */
    private void sendErrorResponse(HttpServletResponse response, String message) throws IOException {
        JsonObject error = new JsonObject();
        error.addProperty("success", false);
        error.addProperty("message", message);
        sendJsonResponse(response, error);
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
        return "Manager Notification Servlet";
    }
} 