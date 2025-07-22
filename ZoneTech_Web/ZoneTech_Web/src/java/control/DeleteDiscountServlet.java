package control;

import dao.DiscountDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "DeleteDiscountServlet", urlPatterns = { "/delete-discount" })
public class DeleteDiscountServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy discount ID từ parameter
            int discountId = Integer.parseInt(request.getParameter("id"));

            // Thực hiện xóa discount
            DiscountDAO discountDAO = new DiscountDAO();
            boolean success = discountDAO.deleteDiscount(discountId);

            if (success) {
                // Nếu xóa thành công, thêm thông báo success
                request.getSession().setAttribute("successMessage", "Xóa discount thành công!");
            } else {
                // Nếu xóa thất bại, thêm thông báo error
                request.getSession().setAttribute("errorMessage", "Không thể xóa discount. Vui lòng thử lại.");
            }

        } catch (NumberFormatException e) {
            // Nếu ID không hợp lệ
            request.getSession().setAttribute("errorMessage", "ID discount không hợp lệ.");
        } catch (Exception e) {
            // Xử lý các lỗi khác
            request.getSession().setAttribute("errorMessage", "Lỗi: " + e.getMessage());
        }

        // Chuyển về trang quản lý discount
        response.sendRedirect("discount-management");
    }
}