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
import java.util.ArrayList;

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
            // ========================================
            // XỬ LÝ ĐÓNG GÓI ĐƠN HÀNG (PACK ORDER)
            // ========================================
            if ("packOrder".equals(service)) {
                // Lấy orderId từ request parameter
                String orderIdStr = request.getParameter("orderId");
                System.out.println("Test orderId String: " + orderIdStr);
                
                // VALIDATION: Kiểm tra orderId có tồn tại không
                if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write("{\"success\": false, \"message\": \"Thiếu orderId!\"}");
                    return;
                }
                
                // Parse orderId từ String sang int
                int orderId = Integer.parseInt(orderIdStr);
                System.out.println("Test orderId: " + orderId);
                
                // ========================================
                // KIỂM TRA STOCK TRƯỚC KHI ĐÓNG GÓI
                // ========================================
                dao.ProductStockDAO stockDAO = new dao.ProductStockDAO();
                OrderItemDao orderItemDao = new OrderItemDao();
                
                // Lấy danh sách tất cả sản phẩm trong order cần đóng gói
                List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
                
                // Biến để kiểm tra có thể đóng gói hay không
                boolean canPack = true;
                // Danh sách sản phẩm hết hàng để hiển thị thông báo lỗi
                List<String> outOfStockProducts = new java.util.ArrayList<>();
                
                // Duyệt qua từng sản phẩm trong order để kiểm tra stock
                for (OrderItem item : orderItems) {
                    int productId = item.getProductId();
                    Integer variantId = null; // TODO: Nếu có variant thì lấy từ item.getVariantId()
                    
                    // Lấy số lượng stock hiện tại trong kho
                    int currentStock = stockDAO.getCurrentStock(productId, variantId);
                    // Số lượng sản phẩm mà order yêu cầu
                    int requestedQuantity = item.getQuantity();
                    
                    // KIỂM TRA: Nếu stock hiện tại < số lượng yêu cầu
                    if (currentStock < requestedQuantity) {
                        canPack = false; // Không thể đóng gói
                        
                        // Lấy tên sản phẩm để hiển thị trong thông báo lỗi
                        dao.ProductDAO productDAO = new dao.ProductDAO();
                        entity.Product product = productDAO.getProductById(productId);
                        String productName = (product != null) ? product.getName() : "Sản phẩm ID: " + productId;
                        
                        // Thêm thông tin sản phẩm hết hàng vào danh sách
                        outOfStockProducts.add(productName + " (Cần: " + requestedQuantity + ", Có: " + currentStock + ")");
                    }
                }
                
                // ========================================
                // XỬ LÝ KHI KHÔNG ĐỦ STOCK
                // ========================================
                if (!canPack) {
                    // Tạo thông báo cho Manager về sản phẩm hết hàng
                    dao.ManagerNotificationDAO notificationDAO = new dao.ManagerNotificationDAO();
                    dao.ProductDAO productDAO = new dao.ProductDAO();
                    
                    for (OrderItem item : orderItems) {
                        int productId = item.getProductId();
                        Integer variantId = null; // TODO: Nếu có variant thì lấy từ item.getVariantId()
                        int currentStock = stockDAO.getCurrentStock(productId, variantId);
                        int requestedQuantity = item.getQuantity();
                        
                        if (currentStock < requestedQuantity) {
                            // Tạo thông báo cho Manager
                            entity.ManagerNotification notification = new entity.ManagerNotification();
                            notification.setOrderId(orderId);
                            notification.setProductId(productId);
                            notification.setProductName(item.getProductName());
                            notification.setRequiredQuantity(requestedQuantity);
                            notification.setCurrentStock(currentStock);
                            notification.setNotificationType("out_of_stock");
                            notification.setStatus("pending");
                            notification.setCreatedAt(new java.util.Date());
                            
                            notificationDAO.createNotification(notification);
                        }
                    }
                    
                    // Không đủ stock, trả về lỗi JSON cho AJAX
                    response.setContentType("application/json;charset=UTF-8");
                    String errorMessage = "Không thể đóng gói! Sản phẩm hết hàng: " + String.join(", ", outOfStockProducts);
                    response.getWriter().write("{\"success\": false, \"message\": \"" + errorMessage + "\"}");
                    return; // Dừng xử lý, không đóng gói
                }
                
                // ========================================
                // XỬ LÝ KHI ĐỦ STOCK - TIẾN HÀNH ĐÓNG GÓI
                // ========================================
                OrderDao orderDao = new OrderDao();
                // Cập nhật trạng thái order thành "Packed"
                boolean ok = orderDao.updateOrderStatus(orderId, "Packed");
                
                // Nếu cập nhật trạng thái thành công thì trừ stock
                if (ok) {
                    // Trừ số lượng sản phẩm khỏi kho theo order
                    stockDAO.reduceStockForOrder(orderId);
                }
                
                // ========================================
                // TRẢ VỀ KẾT QUẢ CHO AJAX
                // ========================================
                response.setContentType("application/json;charset=UTF-8");
                String successMessage = (ok ? "Đóng gói thành công!" : "Không thể cập nhật trạng thái!");
                response.getWriter().write("{\"success\": " + ok + ", \"message\": \"" + successMessage + "\"}");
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
            // ========================================
            // XỬ LÝ HIỂN THỊ TRANG QUẢN LÝ ĐÓNG GÓI (ORDER CONTROL)
            // ========================================
            if ("order-control".equals(service)) {
                // Khởi tạo các DAO cần thiết
                OrderDao orderDao = new OrderDao();
                OrderItemDao orderItemDao = new OrderItemDao();
                ProductDAO productDAO = new ProductDAO();
                
                // Lấy danh sách đơn hàng theo từng trạng thái
                List<OrderWithUserInfo> confirmedOrders = orderDao.getOrdersWithUserInfoByStatus("Pending"); // Đơn hàng chờ đóng gói
                List<OrderWithUserInfo> packedOrders = orderDao.getOrdersWithUserInfoByStatus("Packed"); // Đơn hàng đã đóng gói
                List<OrderWithUserInfo> shippingOrders = orderDao.getOrdersWithUserInfoByStatus("Shipping"); // Đơn hàng đang giao
                
                // Set các danh sách đơn hàng vào request để hiển thị trong JSP
                request.setAttribute("confirmedOrders", confirmedOrders != null ? confirmedOrders : new java.util.ArrayList<>());
                request.setAttribute("packedOrders", packedOrders != null ? packedOrders : new java.util.ArrayList<>());
                request.setAttribute("shippingOrders", shippingOrders != null ? shippingOrders : new java.util.ArrayList<>());
                
                // ========================================
                // TẠO MAP CHỨA THÔNG TIN CHI TIẾT SẢN PHẨM CHO TỪNG ORDER
                // ========================================
                // Map: orderId -> List<OrderItemDetail> (bao gồm ảnh, tên, giá, SL, stock)
                Map<Integer, List<Map<String, Object>>> orderItemsMap = new HashMap<>();
                dao.ProductStockDAO stockDAO = new dao.ProductStockDAO();
                
                // Xử lý đơn hàng chờ đóng gói - cần thêm thông tin stock để kiểm tra
                for (OrderWithUserInfo order : confirmedOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    // Sử dụng enrichOrderItemsWithStock để có thêm thông tin stock
                    orderItemsMap.put(order.getOrderId(), enrichOrderItemsWithStock(items, productDAO, stockDAO));
                }
                
                // Xử lý đơn hàng đã đóng gói - không cần thông tin stock
                for (OrderWithUserInfo order : packedOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    orderItemsMap.put(order.getOrderId(), enrichOrderItems(items, productDAO));
                }
                
                // Xử lý đơn hàng đang giao - không cần thông tin stock
                for (OrderWithUserInfo order : shippingOrders) {
                    List<OrderItem> items = orderItemDao.getOrderItemsByOrderId(order.getOrderId());
                    orderItemsMap.put(order.getOrderId(), enrichOrderItems(items, productDAO));
                }
                
                // Set map vào request để JSP có thể hiển thị thông tin sản phẩm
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

    // ========================================
    // HÀM TIỆN ÍCH: ENRICH ORDER ITEMS (CƠ BẢN)
    // ========================================
    /**
     * Hàm bổ sung thông tin cơ bản cho danh sách sản phẩm trong order
     * Sử dụng cho đơn hàng đã đóng gói hoặc đang giao (không cần kiểm tra stock)
     * 
     * @param items Danh sách OrderItem cần bổ sung thông tin
     * @param productDAO DAO để lấy thông tin sản phẩm
     * @return List<Map> chứa thông tin sản phẩm cơ bản
     */
    private List<Map<String, Object>> enrichOrderItems(List<OrderItem> items, ProductDAO productDAO) {
        List<Map<String, Object>> result = new java.util.ArrayList<>();
        
        // Duyệt qua từng sản phẩm trong order
        for (OrderItem item : items) {
            Map<String, Object> map = new HashMap<>();
            
            // Thông tin cơ bản của sản phẩm
            map.put("quantity", item.getQuantity()); // Số lượng trong order
            map.put("price", item.getPrice()); // Giá sản phẩm
            map.put("productName", item.getProductName()); // Tên sản phẩm
            map.put("productId", item.getProductId()); // ID sản phẩm
            
            // Lấy URL ảnh sản phẩm để hiển thị
            Product product = productDAO.getProductById(item.getProductId());
            String imageUrl = (product != null && product.getMainImage() != null) ? product.getMainImage().getImage_url() : null;
            map.put("imageUrl", imageUrl);
            
            result.add(map);
        }
        return result;
    }
    
    // ========================================
    // HÀM TIỆN ÍCH: ENRICH ORDER ITEMS WITH STOCK
    // ========================================
    /**
     * Hàm bổ sung thông tin stock cho danh sách sản phẩm trong order
     * Sử dụng cho đơn hàng chờ đóng gói để kiểm tra stock trước khi đóng gói
     * 
     * @param items Danh sách OrderItem cần bổ sung thông tin
     * @param productDAO DAO để lấy thông tin sản phẩm
     * @param stockDAO DAO để lấy thông tin stock
     * @return List<Map> chứa thông tin sản phẩm + stock
     */
    private List<Map<String, Object>> enrichOrderItemsWithStock(List<OrderItem> items, ProductDAO productDAO, dao.ProductStockDAO stockDAO) {
        List<Map<String, Object>> result = new java.util.ArrayList<>();
        
        // Duyệt qua từng sản phẩm trong order
        for (OrderItem item : items) {
            Map<String, Object> map = new HashMap<>();
            
            // Thông tin cơ bản của sản phẩm
            map.put("quantity", item.getQuantity()); // Số lượng trong order
            map.put("price", item.getPrice()); // Giá sản phẩm
            map.put("productName", item.getProductName()); // Tên sản phẩm
            map.put("productId", item.getProductId()); // ID sản phẩm
            
            // ========================================
            // LẤY THÔNG TIN STOCK
            // ========================================
            int productId = item.getProductId();
            Integer variantId = null; // TODO: Nếu có variant thì lấy từ item.getVariantId()
            
            // Lấy số lượng stock hiện tại trong kho
            int currentStock = stockDAO.getCurrentStock(productId, variantId);
            map.put("currentStock", currentStock);
            
            // Kiểm tra xem có đủ stock để đóng gói không
            boolean hasEnoughStock = currentStock >= item.getQuantity();
            map.put("hasEnoughStock", hasEnoughStock);
            
            // Lấy URL ảnh sản phẩm để hiển thị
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