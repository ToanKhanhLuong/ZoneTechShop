/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package control;

import common.Config;
import control.FeeCalculatorGHNServlet;
import dao.OrderDao;
import dao.PaymentDAO;
import entity.Order;
import entity.Payment;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import entity.account;
import dao.CartDAO;
import entity.Cart;
import entity.CartItem;

/**
 *
 * @author CTT VNPAY
 */
public class ajaxServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Lấy danh sách phương thức thanh toán
        dao.PaymentMethodDAO pmDAO = new dao.PaymentMethodDAO();
        java.util.List<entity.PaymentMethod> paymentMethods = pmDAO.getAll();
        req.setAttribute("paymentMethods", paymentMethods);
        req.getRequestDispatcher("payment.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String bankCode = req.getParameter("bankCode");
        if (req.getParameter("totalBill") == null) {
            resp.sendRedirect("CartControl");//create cart servlet
            return;
        }
        double amountDouble = Double.parseDouble(req.getParameter("totalBill"));
        // Lấy phí ship từ request
        String shipFeeStr = req.getParameter("shipFee");
        double shipFee = 0;
        try {
            shipFee = Double.parseDouble(shipFeeStr);
        } catch (Exception e) {
            // Nếu không có phí ship, giữ mặc định là 0
        }

        // Lấy discountId từ form
        String discountId = req.getParameter("discountId");
        
        

        // Tính tổng thanh toán sau khi áp dụng giảm giá và phí ship
        double totalPayment = amountDouble  + shipFee;
        // Đảm bảo tổng tiền không âm
        totalPayment = Math.max(0, totalPayment);

        OrderDao orderDao = new OrderDao();

        //phan id user se lay tu sesson (user dang login)
        HttpSession session = req.getSession();
        account currentUser = (account) session.getAttribute("acc");
        int userId;
        if (currentUser != null) {
            userId = currentUser.getUser_id();
        } else {
            resp.sendRedirect("Login.jsp");
            return;
        }

        // Lấy paymentMethodId từ form
        int paymentMethodId = Integer.parseInt(req.getParameter("paymentMethodId"));

        // Tính toán shipcod dựa vào phương thức thanh toán
        double shipcod = 0;
        // Nếu thanh toán tiền mặt (COD)
        if (paymentMethodId == 2) { // Giả sử paymentMethodId = 2 là COD
            shipcod = totalPayment; // Tổng tiền hàng + ship
        }
        // Nếu thanh toán VNPay thì shipcod = 0 vì đã thanh toán online

        // 1. Tạo Order
        int provinceId = Integer.parseInt(req.getParameter("province"));
        int districtId = Integer.parseInt(req.getParameter("district"));
        String wardCode = req.getParameter("ward");
        
        FeeCalculatorGHNServlet fee = new FeeCalculatorGHNServlet();
        
        String provinceName = fee.getProvinceNameById(provinceId);
        String districtName = fee.getDistrictNameById(districtId);
        String wardName = fee.getWardNameByCode(wardCode, districtId);

        Order order = new Order();
        order.setUserId(userId);
        order.setTotalPrice(totalPayment);
        // Set discount ID nếu có
        if (discountId != null && !discountId.trim().isEmpty()) {
            order.setDiscountId(Integer.parseInt(discountId));
        } else {
            order.setDiscountId(null); // Set null khi không có mã giảm giá
        }
        order.setAddress(req.getParameter("address"));
        order.setWard(wardName);
        order.setDistrict(districtName);
        order.setProvince(provinceName);
        order.setShipcod(shipcod); // Set shipcod dựa vào phương thức thanh toán

        int orderId = orderDao.insertOrder(order);
        if (orderId < 1) {
            resp.sendRedirect("CartControl");
            return;
        }

        // 2. Lưu Order_Item từ Cart - chỉ những sản phẩm được chọn
        CartDAO cartDAO = new CartDAO();
        Cart userCart = cartDAO.getCartByUserId(userId);
        if (userCart != null) {
            // Lấy danh sách sản phẩm được chọn từ form
            String[] selectedItems = req.getParameterValues("selectedItems");
            
            // Debug log
            System.out.println("DEBUG - Selected items count: " + (selectedItems != null ? selectedItems.length : 0));
            if (selectedItems != null) {
                for (String item : selectedItems) {
                    System.out.println("DEBUG - Selected item ID: " + item);
                }
            }
            
            if (selectedItems != null && selectedItems.length > 0) {
                // Chuyển thành Set để dễ kiểm tra
                java.util.Set<Integer> selectedItemIds = new java.util.HashSet<>();
                for (String itemId : selectedItems) {
                    selectedItemIds.add(Integer.parseInt(itemId));
                }
                
                // Lấy tất cả sản phẩm trong giỏ hàng
                List<CartItem> cartItems = cartDAO.getCartItemsByCartId(userCart.getCart_id());
                
                // Chỉ thêm những sản phẩm được chọn vào order
                for (CartItem item : cartItems) {
                    if (selectedItemIds.contains(item.getCart_item_id())) {
                        double price = (item.getProductVariant() != null && item.getProductVariant().getPrice() > 0)
                                ? item.getProductVariant().getPrice()
                                : item.getProduct().getPrice();
                        orderDao.insertOrderItem(orderId, item.getProduct_id(), item.getQuantity(), price);
                    }
                }
                
                // Xóa những sản phẩm đã được chọn khỏi giỏ hàng
                System.out.println("DEBUG - Deleting selected cart items...");
                for (CartItem item : cartItems) {
                    if (selectedItemIds.contains(item.getCart_item_id())) {
                        System.out.println("DEBUG - Deleting cart item ID: " + item.getCart_item_id());
                        cartDAO.deleteCartItem(item.getCart_item_id());
                    }
                }
                System.out.println("DEBUG - Finished deleting selected cart items");
            }
        }
        // 3. Tạo Payment (Pending)
        Payment payment = new Payment();
        payment.setUserId(userId);
        payment.setOrderId(orderId);
        payment.setTransactionId(String.valueOf(orderId));
        payment.setAmount(totalPayment);
        payment.setPaymentMethodId(paymentMethodId);
        payment.setPaymentStatus("Pending");
        new PaymentDAO().insert(payment);
        
        // 4. Tạo Invoice (Pending)
        dao.InvoiceDAO invoiceDAO = new dao.InvoiceDAO();
        entity.Invoice invoice = new entity.Invoice();
        invoice.setOrderId(orderId);
        invoice.setUserId(userId);
        invoice.setPaymentMethodId(paymentMethodId);
        invoice.setTotalAmount(totalPayment);
        invoice.setStatus("Pending");
        invoiceDAO.createInvoice(invoice);
        // Nếu chọn VNPay thì redirect sang VNPay, còn lại thì xử lý offline (tạm thời chỉ xử lý VNPay)
        if (paymentMethodId == 1) {
            String vnp_Version = "2.1.0";
            String vnp_Command = "pay";
            String orderType = "other";
            long amount = (long) (totalPayment * 100);
            String vnp_TxnRef = orderId + "";//dky ma rieng
            String vnp_IpAddr = Config.getIpAddress(req);
            String vnp_TmnCode = Config.vnp_TmnCode;
            Map<String, String> vnp_Params = new HashMap<>();
            vnp_Params.put("vnp_Version", vnp_Version);
            vnp_Params.put("vnp_Command", vnp_Command);
            vnp_Params.put("vnp_TmnCode", vnp_TmnCode);
            vnp_Params.put("vnp_Amount", String.valueOf(amount));
            vnp_Params.put("vnp_CurrCode", "VND");
            if (bankCode != null && !bankCode.isEmpty()) {
                vnp_Params.put("vnp_BankCode", bankCode);
            }
            vnp_Params.put("vnp_TxnRef", vnp_TxnRef);
            vnp_Params.put("vnp_OrderInfo", "Thanh toan don hang:" + vnp_TxnRef);
            vnp_Params.put("vnp_OrderType", orderType);
            String locate = req.getParameter("language");
            if (locate != null && !locate.isEmpty()) {
                vnp_Params.put("vnp_Locale", locate);
            } else {
                vnp_Params.put("vnp_Locale", "vn");
            }
            vnp_Params.put("vnp_ReturnUrl", Config.vnp_ReturnUrl);
            vnp_Params.put("vnp_IpAddr", vnp_IpAddr);
            Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            String vnp_CreateDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_CreateDate", vnp_CreateDate);
            cld.add(Calendar.MINUTE, 15);
            String vnp_ExpireDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_ExpireDate", vnp_ExpireDate);
            List fieldNames = new ArrayList(vnp_Params.keySet());
            Collections.sort(fieldNames);
            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();
            Iterator itr = fieldNames.iterator();
            while (itr.hasNext()) {
                String fieldName = (String) itr.next();
                String fieldValue = (String) vnp_Params.get(fieldName);
                if ((fieldValue != null) && (fieldValue.length() > 0)) {
                    hashData.append(fieldName);
                    hashData.append('=');
                    hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    if (itr.hasNext()) {
                        query.append('&');
                        hashData.append('&');
                    }
                }
            }
            String queryUrl = query.toString();
            String vnp_SecureHash = Config.hmacSHA512(Config.secretKey, hashData.toString());
            queryUrl += "&vnp_SecureHash=" + vnp_SecureHash;
            String paymentUrl = Config.vnp_PayUrl + "?" + queryUrl;
            resp.sendRedirect(paymentUrl);
        } else {
            // Xử lý offline (tiền mặt): chuyển hướng sang trang kết quả luôn
            // Thành công - Chỉ xóa những sản phẩm đã được chọn
                        
                        // Không cần xóa cart ở đây vì đã xóa trong phần tạo order ở trên
                        
            resp.sendRedirect("paymentResult.jsp?offline=1");
        }
    }
}
