package control;

import dao.DeliveryOrderDAO;
import entity.DeliveryOrder;
import entity.OrderItem;
import entity.account;
import java.io.IOException;
import java.util.List;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "DeliveryOrderControl", urlPatterns = {"/delivery-order"})
public class DeliveryOrderControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        DeliveryOrderDAO deliveryOrderDAO = new DeliveryOrderDAO();
        HttpSession session = request.getSession();
        account acc = (account) session.getAttribute("acc");

        System.out.println("Debug - Service: " + service);
        System.out.println("Debug - Account: " + (acc != null ? "Logged in" : "Not logged in"));
        if (acc != null) {
            System.out.println("Debug - User ID: " + acc.getUser_id());
            System.out.println("Debug - Role ID: " + acc.getRole_id());
        }

        if (acc == null || acc.getRole_id() != 2) { // Kiểm tra nếu không phải shipper
            System.out.println("Debug - Access denied: Not a shipper");
            response.sendRedirect("Login.jsp");
            return;
        }

        try {
            switch (service) {
                case "view":
                    // Lấy các tham số lọc
                    String statusFilter = request.getParameter("status");
                    String shippingDate = request.getParameter("shippingDate");
                    String customerName = request.getParameter("customerName");
                    String customerPhone = request.getParameter("customerPhone");
                    // Validate shippingDate: chỉ nhận yyyy-MM-dd
                    if (shippingDate != null && !shippingDate.isEmpty()) {
                        if (!shippingDate.matches("\\d{4}-\\d{2}-\\d{2}")) {
                            request.setAttribute("error", "Ngày giao hàng không hợp lệ (định dạng yyyy-MM-dd)");
                            shippingDate = null; // Bỏ filter ngày nếu sai định dạng
                        }
                    }
                    // Lấy danh sách đơn hàng của shipper với filter
                    List<DeliveryOrder> deliveryOrders = deliveryOrderDAO.getDeliveryOrdersByShipperIdWithFilter(
                        acc.getUser_id(), statusFilter, shippingDate, customerName, customerPhone);
                    System.out.println("Debug - Found " + (deliveryOrders != null ? deliveryOrders.size() : 0) + " orders");
                    request.setAttribute("deliveryOrders", deliveryOrders);
                    request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                    break;

                case "search":
                    // Tìm kiếm đơn hàng theo ID
                    String searchId = request.getParameter("searchId");
                    if (searchId != null && !searchId.trim().isEmpty()) {
                        try {
                            int orderId = Integer.parseInt(searchId.trim());
                            DeliveryOrder foundOrder = deliveryOrderDAO.getDeliveryOrderById(orderId);
                            
                            List<DeliveryOrder> searchResults = new ArrayList<>();
                            if (foundOrder != null && foundOrder.getShipperId() == acc.getUser_id()) {
                                searchResults.add(foundOrder);
                            }
                            
                            request.setAttribute("deliveryOrders", searchResults);
                            if (searchResults.isEmpty()) {
                                request.setAttribute("message", "Không tìm thấy đơn hàng với mã: " + orderId);
                            }
                        } catch (NumberFormatException e) {
                            request.setAttribute("error", "Mã đơn hàng không hợp lệ");
                        }
                    } else {
                        // Nếu không có mã tìm kiếm, hiển thị tất cả đơn hàng
                        List<DeliveryOrder> allOrders = deliveryOrderDAO.getDeliveryOrdersByShipperId(acc.getUser_id());
                        request.setAttribute("deliveryOrders", allOrders);
                    }
                    request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                    break;

                case "update-status":
                    int deliveryOrderId = Integer.parseInt(request.getParameter("id"));
                    System.out.println("Test DeliveryOrderId: " + deliveryOrderId);
                    
                    String status = request.getParameter("status");
                    if ("completed".equals(status)) status = "UserConfirmed";
                    if ("cancelled".equals(status)) status = "cancelled";

                    DeliveryOrder currentOrder = deliveryOrderDAO.getDeliveryOrderById(deliveryOrderId);
                    if (currentOrder == null) {
                        if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                            response.setContentType("application/json");
                            response.getWriter().write("{\"success\":false,\"message\":\"Không tìm thấy đơn hàng\"}");
                            return;
                        }
                        request.setAttribute("error", "Không tìm thấy đơn hàng");
                        request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                        return;
                    }
                    if (currentOrder.getShipperId() != acc.getUser_id()) {
                        if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                            response.setContentType("application/json");
                            response.getWriter().write("{\"success\":false,\"message\":\"Bạn không có quyền cập nhật đơn hàng này\"}");
                            return;
                        }
                        request.setAttribute("error", "Bạn không có quyền cập nhật đơn hàng này");
                        request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                        return;
                    }
                    boolean success = deliveryOrderDAO.updateDeliveryStatus(deliveryOrderId, status, null);
                    if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                        response.setContentType("application/json");
                        if (success) {
                            response.getWriter().write("{\"success\":true,\"message\":\"Cập nhật trạng thái đơn hàng thành công\"}");
                        } else {
                            response.getWriter().write("{\"success\":false,\"message\":\"Không thể cập nhật trạng thái đơn hàng\"}");
                        }
                        return;
                    }
                    if (success) {
                        request.setAttribute("message", "Cập nhật trạng thái đơn hàng thành công");
                    } else {
                        request.setAttribute("error", "Không thể cập nhật trạng thái đơn hàng");
                    }
                    List<DeliveryOrder> updatedOrders = deliveryOrderDAO.getDeliveryOrdersByShipperId(acc.getUser_id());
                    request.setAttribute("deliveryOrders", updatedOrders);
                    request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                    break;

                case "view-detail":
                    // Xem chi tiết đơn hàng
                    int orderId = Integer.parseInt(request.getParameter("id"));
                    DeliveryOrder deliveryOrder = deliveryOrderDAO.getDeliveryOrderById(orderId);
                    if (deliveryOrder != null) {
                        // Lấy danh sách sản phẩm trong đơn hàng
                        List<DeliveryOrderDAO.DeliveryOrderItemDetail> orderItems = deliveryOrderDAO.getOrderItems(deliveryOrder.getOrderId());
                        double totalAmount = deliveryOrderDAO.getOrderTotalAmount(deliveryOrder.getOrderId());
                        // Đã có mapping các trường address, ward, district, province trong entity DeliveryOrder
                        request.setAttribute("deliveryOrder", deliveryOrder);
                        request.setAttribute("orderItems", orderItems);
                        request.setAttribute("totalAmount", totalAmount);
                        request.getRequestDispatcher("DeliveryOrderDetail.jsp").forward(request, response);
                    } else {
                        request.setAttribute("error", "Không tìm thấy đơn hàng");
                        request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
                    }
                    break;

                default:
                    response.sendRedirect("shipper-console");
                    break;
            }
        } catch (Exception e) {
            System.out.println("Debug - Error occurred: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            request.getRequestDispatcher("ShipperConsole.jsp").forward(request, response);
        }
    }

    private boolean isValidStatus(String status) {
        return status != null && (status.equals("Hoàn thành") || status.equals("Đã hủy"));
    }

    private boolean canUpdateStatus(String currentStatus, String newStatus) {
        if (currentStatus == null || newStatus == null) {
            return false;
        }
        
        // Nếu đơn hàng đã hoàn thành hoặc đã hủy thì không thể cập nhật
        if (currentStatus.equals("Hoàn thành") || currentStatus.equals("Đã hủy")) {
            return false;
        }
        
        // Chỉ cho phép cập nhật thành "Hoàn thành" hoặc "Đã hủy"
        return newStatus.equals("Hoàn thành") || newStatus.equals("Đã hủy");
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
        return "Delivery Order Control Servlet";
    }
} 