package control;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.OrderDao;
import dao.OrderItemDao;
import dao.ProductDAO;
import entity.OrderItem;
import entity.OrderWithUserInfo;
import entity.Product;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 *
 * @author admin
 */
@WebServlet(name="OrderPackingServlet", urlPatterns={"/order-packing"})
public class OrderPackingServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        try {
            String service = request.getParameter("service");
            if ("packOrder".equals(service)) {
                String orderIdStr = request.getParameter("orderId");
                System.out.println("Test orderId String: " + orderIdStr);
                if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write("{\"success\": false, \"message\": \"Thiếu orderId!\"}");
                    return;
                }
                int orderId = Integer.parseInt(orderIdStr);
                System.out.println("Test orderId: " + orderId);
                OrderDao orderDao = new OrderDao();
                boolean ok = orderDao.updateOrderStatus(orderId, "Packed");
                
                // Trừ stock trong kho
                dao.ProductStockDAO stockDAO = new dao.ProductStockDAO();
                stockDAO.reduceStockForOrder(orderId);
                
                //Gửi AJAX 
                response.setContentType("application/json;charset=UTF-8");
                response.getWriter().write("{\"success\": " + ok + ", \"message\": \"" + (ok ? "" : "Không thể cập nhật trạng thái!") + "\"}");
                return;
            }
            // Xử lý gửi shipper: cập nhật trạng thái ReadyToShip
            if ("send-to-shipper".equals(service)) {
                String orderIdStr = request.getParameter("orderId");
                if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write("{\"success\": false, \"message\": \"Thiếu orderId!\"}");
                    return;
                }
                int orderId = Integer.parseInt(orderIdStr);
                OrderDao orderDao = new OrderDao();
                boolean ok = orderDao.updateOrderStatus(orderId, "ReadyToShip");
                response.setContentType("application/json;charset=UTF-8");
                response.getWriter().write("{\"success\": " + ok + ", \"message\": \"" + (ok ? "" : "Không thể cập nhật trạng thái!") + "\"}");
                return;
            }
            if ("order-control".equals(service)) {
                OrderDao orderDao = new OrderDao();
                OrderItemDao orderItemDao = new OrderItemDao();
                ProductDAO productDAO = new ProductDAO();
                List<OrderWithUserInfo> confirmedOrders = orderDao.getOrdersWithUserInfoByStatus("Pending");
                List<OrderWithUserInfo> packedOrders = orderDao.getOrdersWithUserInfoByStatus("Packed");
                List<OrderWithUserInfo> shippingOrders = orderDao.getOrdersWithUserInfoByStatus("Shipping");
                request.setAttribute("confirmedOrders", confirmedOrders);
                request.setAttribute("packedOrders", packedOrders);
                request.setAttribute("shippingOrders", shippingOrders);
                // Map orderId -> List<OrderItemDetail> (bao gồm ảnh, tên, giá, SL)
                Map<Integer, List<Map<String, Object>>> orderItemsMap = new HashMap<>();
                for (OrderWithUserInfo order : confirmedOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    orderItemsMap.put(order.getOrderId(), enrichOrderItems(items, productDAO));
                }
                for (OrderWithUserInfo order : packedOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    orderItemsMap.put(order.getOrderId(), enrichOrderItems(items, productDAO));
                }
                for (OrderWithUserInfo order : shippingOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    orderItemsMap.put(order.getOrderId(), enrichOrderItems(items, productDAO));
                }
                request.setAttribute("orderItemsMap", orderItemsMap);
            }
            // Forward to the OrderPacking.jsp page
            request.getRequestDispatcher("OrderPacking.jsp").forward(request, response);
            
        } catch (Exception e) {
            // Log the error
            System.err.println("Error in OrderPackingServlet: " + e.getMessage());
            e.printStackTrace();
            
            // Set error message
            HttpSession session = request.getSession();
            session.setAttribute("errorMessage", "Có lỗi xảy ra khi tải trang quản lý đơn hàng: " + e.getMessage());
            
            // Redirect back to manager page
            response.sendRedirect("manager-product");
        }
    }

    // Hàm tiện ích enrichOrderItems: trả về list map chứa ảnh, tên, giá, SL cho từng item
    private List<Map<String, Object>> enrichOrderItems(List<OrderItem> items, ProductDAO productDAO) {
        List<Map<String, Object>> result = new java.util.ArrayList<>();
        for (OrderItem item : items) {
            Map<String, Object> map = new HashMap<>();
            map.put("quantity", item.getQuantity());
            map.put("price", item.getPrice());
            map.put("productName", item.getProductName());
            Product product = productDAO.getProductById(item.getProductId());
            String imageUrl = (product != null && product.getMainImage() != null) ? product.getMainImage().getImage_url() : null;
            map.put("imageUrl", imageUrl);
            result.add(map);
        }
        return result;
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Order Packing Management Servlet";
    }// </editor-fold>

} 