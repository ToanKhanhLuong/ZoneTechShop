/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import common.Config;
import dao.OrderDao;
import dao.PaymentDAO;
import dao.CartDAO;
import entity.Order;
import entity.Payment;
import entity.Cart;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;

/**
 *
 * @author HP
 */
public class VnpayReturn extends HttpServlet {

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
        System.out.println("==== ĐÃ VÀO SERVLET VnpayReturn ====");
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            Map fields = new HashMap();
            for (Enumeration params = request.getParameterNames(); params.hasMoreElements();) {
                String fieldName = URLEncoder.encode((String) params.nextElement(), StandardCharsets.US_ASCII.toString());
                String fieldValue = URLEncoder.encode(request.getParameter(fieldName), StandardCharsets.US_ASCII.toString());
                if ((fieldValue != null) && (fieldValue.length() > 0)) {
                    fields.put(fieldName, fieldValue);
                }
            }

            //chữ ký xác thực
            String vnp_SecureHash = request.getParameter("vnp_SecureHash");
            if (fields.containsKey("vnp_SecureHashType")) {
                fields.remove("vnp_SecureHashType");
            }
            if (fields.containsKey("vnp_SecureHash")) {
                fields.remove("vnp_SecureHash");
            }
            String signValue = Config.hashAllFields(fields);
            if (signValue.equals(vnp_SecureHash)) {
                //Mã đơn hàng
                String txnId = request.getParameter("vnp_TxnRef");
                
                //Lấy payment = transactionId
                PaymentDAO paymentDAO = new PaymentDAO();
                Payment payment = paymentDAO.getByTransactionId(txnId).orElse(null);

                if (payment != null && "Pending".equalsIgnoreCase(payment.getPaymentStatus())) {
                    String status = request.getParameter("vnp_TransactionStatus");
                    if ("00".equals(status != null ? status.trim() : null)) {
                        // Thành công - Xóa giỏ hàng và cập nhật trạng thái
                        CartDAO cartDAO = new CartDAO();
                        Cart cart = cartDAO.getCartByUserId(payment.getUserId());
                        if (cart != null) {
                            cartDAO.clearCart(cart.getCart_id());
                        }

                        payment.setPaymentStatus("Success");
                        paymentDAO.update(payment);
                        request.setAttribute("transResult", true);
                        
                        // Cập nhật trạng thái Invoice thành 'Paid'
                        dao.InvoiceDAO invoiceDAO = new dao.InvoiceDAO();
                        entity.Invoice invoice = invoiceDAO.getInvoiceByOrderId(payment.getOrderId());
                        if (invoice != null) {
                            invoiceDAO.updateInvoiceStatus(invoice.getInvoiceId(), "Paid");
                        }
                        
                        // Trừ stock trong kho
                        dao.ProductStockDAO stockDAO = new dao.ProductStockDAO();
                        stockDAO.reduceStockForOrder(payment.getOrderId());
                    } else {
                        // Thất bại - Chỉ cập nhật trạng thái, không xóa giỏ hàng
                        payment.setPaymentStatus("Failed");
                        paymentDAO.update(payment);
                        request.setAttribute("transResult", false);
                    }
                } else {
                    // Payment không tồn tại hoặc đã xử lý
                    request.setAttribute("transResult", false);
                }

                System.out.println("[DEBUG] vnp_TxnRef = " + txnId);
                System.out.println("[DEBUG] Payment found = " + (payment != null));
                System.out.println("[DEBUG] SecureHash OK = " + signValue.equals(vnp_SecureHash));

                // Luôn forward về paymentResult.jsp, không redirect orderView nữa
                request.getRequestDispatcher("paymentResult.jsp").forward(request, response);
            } else {
                //RETURN PAGE ERROR
                System.out.println("GD KO HOP LE (invalid signature)");
            }
        }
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
        return "Short description";
    }// </editor-fold>

}
