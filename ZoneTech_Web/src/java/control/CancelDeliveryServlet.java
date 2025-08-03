package control;

import dao.DeliveryOrderDAO;
import entity.account;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name = "CancelDeliveryServlet", urlPatterns = {"/cancel-delivery"})
public class CancelDeliveryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            System.out.println("=== CancelDeliveryServlet Debug ===");
            
            // Kiểm tra đăng nhập và quyền shipper
            HttpSession session = request.getSession();
            account acc = (account) session.getAttribute("acc");
            
            System.out.println("Session account: " + (acc != null ? "User ID: " + acc.getUser_id() + ", Role: " + acc.getRole_id() : "null"));
            
            if (acc == null) {
                System.out.println("User not logged in");
                out.println("{\"success\": false, \"message\": \"Vui lòng đăng nhập\"}");
                return;
            }
            
            if (acc.getRole_id() != 2) {
                System.out.println("User is not a shipper (Role ID: " + acc.getRole_id() + ")");
                out.println("{\"success\": false, \"message\": \"Bạn không có quyền thực hiện chức năng này\"}");
                return;
            }
            
            // Lấy tham số từ request
            String deliveryOrderIdStr = request.getParameter("deliveryOrderId");
            String cancelReason = request.getParameter("cancelReason");
            
            System.out.println("Raw parameters:");
            System.out.println("deliveryOrderIdStr: '" + deliveryOrderIdStr + "'");
            System.out.println("cancelReason: '" + cancelReason + "'");
            
            // Nếu parameters là null, thử đọc từ JSON body
            if (deliveryOrderIdStr == null || cancelReason == null) {
                System.out.println("Parameters are null, trying to read from JSON body...");
                try {
                    // Đọc JSON body
                    StringBuilder sb = new StringBuilder();
                    String line;
                    try (java.io.BufferedReader reader = request.getReader()) {
                        while ((line = reader.readLine()) != null) {
                            sb.append(line);
                        }
                    }
                    String jsonBody = sb.toString();
                    System.out.println("JSON body: " + jsonBody);
                    
                    if (!jsonBody.isEmpty()) {
                        // Parse JSON (simple parsing)
                        if (jsonBody.contains("deliveryOrderId") && jsonBody.contains("cancelReason")) {
                            // Extract values using simple string manipulation
                            int deliveryOrderIdStart = jsonBody.indexOf("\"deliveryOrderId\":") + 18;
                            int deliveryOrderIdEnd = jsonBody.indexOf(",", deliveryOrderIdStart);
                            if (deliveryOrderIdEnd == -1) deliveryOrderIdEnd = jsonBody.indexOf("}", deliveryOrderIdStart);
                            
                            int cancelReasonStart = jsonBody.indexOf("\"cancelReason\":") + 15;
                            int cancelReasonEnd = jsonBody.indexOf(",", cancelReasonStart);
                            if (cancelReasonEnd == -1) cancelReasonEnd = jsonBody.indexOf("}", cancelReasonStart);
                            
                            if (deliveryOrderIdStart > 17 && cancelReasonStart > 14) {
                                deliveryOrderIdStr = jsonBody.substring(deliveryOrderIdStart, deliveryOrderIdEnd).replace("\"", "").trim();
                                cancelReason = jsonBody.substring(cancelReasonStart, cancelReasonEnd).replace("\"", "").trim();
                                
                                System.out.println("Extracted from JSON:");
                                System.out.println("deliveryOrderIdStr: '" + deliveryOrderIdStr + "'");
                                System.out.println("cancelReason: '" + cancelReason + "'");
                            }
                        }
                    }
                } catch (Exception e) {
                    System.out.println("Error reading JSON body: " + e.getMessage());
                }
            }
            
            // Validate tham số
            if (deliveryOrderIdStr == null || deliveryOrderIdStr.trim().isEmpty()) {
                System.out.println("deliveryOrderIdStr is null or empty");
                out.println("{\"success\": false, \"message\": \"ID đơn hàng không hợp lệ\"}");
                return;
            }
            
            if (cancelReason == null || cancelReason.trim().isEmpty()) {
                System.out.println("cancelReason is null or empty");
                out.println("{\"success\": false, \"message\": \"Vui lòng nhập lý do hủy đơn hàng\"}");
                return;
            }
            
            // Parse deliveryOrderId
            int deliveryOrderId;
            try {
                deliveryOrderId = Integer.parseInt(deliveryOrderIdStr.trim());
                System.out.println("Parsed deliveryOrderId: " + deliveryOrderId);
            } catch (NumberFormatException e) {
                System.out.println("NumberFormatException: " + e.getMessage());
                out.println("{\"success\": false, \"message\": \"ID đơn hàng không hợp lệ\"}");
                return;
            }
            
            // Thực hiện hủy đơn hàng
            System.out.println("Calling DAO with: deliveryOrderId=" + deliveryOrderId + ", status=Cancelled, reason=" + cancelReason.trim());
            DeliveryOrderDAO dao = new DeliveryOrderDAO();
            boolean success = dao.updateDeliveryStatusWithCancelReason(
                deliveryOrderId, 
                "Cancelled", 
                cancelReason.trim()
            );
            
            System.out.println("DAO result: " + success);
            
            if (success) {
                out.println("{\"success\": true, \"message\": \"Hủy đơn hàng thành công\"}");
            } else {
                out.println("{\"success\": false, \"message\": \"Không thể hủy đơn hàng. Vui lòng thử lại\"}");
            }
            
        } catch (Exception e) {
            System.out.println("Error in CancelDeliveryServlet: " + e.getMessage());
            e.printStackTrace();
            out.println("{\"success\": false, \"message\": \"Lỗi hệ thống. Vui lòng thử lại\"}");
        }
    }
} 