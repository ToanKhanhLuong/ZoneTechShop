package control;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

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
            if ("order-control".equals(service)) {
                dao.OrderDao orderDao = new dao.OrderDao();
                java.util.List<entity.OrderWithUserInfo> confirmedOrders = orderDao.getOrdersWithUserInfoByStatus("Confirmed");
                java.util.List<entity.OrderWithUserInfo> packedOrders = orderDao.getOrdersWithUserInfoByStatus("Packed");
                java.util.List<entity.OrderWithUserInfo> shippingOrders = orderDao.getOrdersWithUserInfoByStatus("Shipping");
                request.setAttribute("confirmedOrders", confirmedOrders);
                request.setAttribute("packedOrders", packedOrders);
                request.setAttribute("shippingOrders", shippingOrders);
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