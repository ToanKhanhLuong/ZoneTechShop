package control;

import dao.InvoiceDAO;
import dao.OrderItemDao;
import entity.Invoice;
import entity.OrderItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "InvoiceDetailServlet", urlPatterns = {"/invoiceDetail"})
public class InvoiceDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderIdParam = request.getParameter("orderId");
        if (orderIdParam == null) {
            response.sendRedirect("orderView");
            return;
        }
        int orderId;
        try {
            orderId = Integer.parseInt(orderIdParam);
        } catch (NumberFormatException e) {
            response.sendRedirect("orderView");
            return;
        }
        InvoiceDAO invoiceDAO = new InvoiceDAO();
        Invoice invoice = invoiceDAO.getInvoiceByOrderId(orderId);
        if (invoice == null) {
            request.setAttribute("error", "Không tìm thấy hoá đơn cho đơn hàng này.");
            request.getRequestDispatcher("InvoiceDetail.jsp").forward(request, response);
            return;
        }
        OrderItemDao orderItemDao = new OrderItemDao();
        List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);
        request.setAttribute("invoice", invoice);
        request.setAttribute("orderItems", orderItems);
        request.getRequestDispatcher("InvoiceDetail.jsp").forward(request, response);
    }
} 