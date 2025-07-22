package control;

import dao.DiscountDAO;
import entity.Discount;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "EditDiscountServlet", urlPatterns = { "/edit-discount" })
public class EditDiscountServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int discountId = Integer.parseInt(request.getParameter("id"));

            DiscountDAO discountDAO = new DiscountDAO();
            Discount discount = discountDAO.getDiscountById(discountId);

            if (discount != null) {
                request.setAttribute("discount", discount);
                request.getRequestDispatcher("EditDiscount.jsp").forward(request, response);
            } else {
                request.getSession().setAttribute("errorMessage", "Không tìm thấy discount với ID: " + discountId);
                response.sendRedirect("discount-management");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "ID discount không hợp lệ");
            response.sendRedirect("discount-management");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            // Lấy dữ liệu từ form
            int discountId = Integer.parseInt(getParameter(request, "discountId"));
            String name = getParameter(request, "name");
            String discountType = getParameter(request, "discountType");
            String discountValueStr = getParameter(request, "discountValue");
            String startDateStr = getParameter(request, "startDate");
            String endDateStr = getParameter(request, "endDate");
            String isActiveStr = getParameter(request, "isActive");

            // Validation
            if (name == null || name.trim().isEmpty()) {
                throw new IllegalArgumentException("Tên discount không được để trống");
            }

            if (discountType == null || discountType.trim().isEmpty()) {
                throw new IllegalArgumentException("Loại discount không được để trống");
            }

            if (!discountType.equals("percentage") && !discountType.equals("fixed_amount")) {
                throw new IllegalArgumentException("Loại discount không hợp lệ");
            }

            double discountValue;
            try {
                discountValue = Double.parseDouble(discountValueStr);
                if (discountValue <= 0) {
                    throw new IllegalArgumentException("Giá trị discount phải lớn hơn 0");
                }
                if (discountType.equals("percentage") && discountValue > 100) {
                    throw new IllegalArgumentException("Phần trăm discount không được vượt quá 100%");
                }
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Giá trị discount không hợp lệ");
            }

            if (startDateStr == null || startDateStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Ngày bắt đầu không được để trống");
            }

            if (endDateStr == null || endDateStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Ngày kết thúc không được để trống");
            }

            // Parse dates
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date startDate = dateFormat.parse(startDateStr);
            Date endDate = dateFormat.parse(endDateStr);

            if (endDate.before(startDate)) {
                throw new IllegalArgumentException("Ngày kết thúc phải sau ngày bắt đầu");
            }

            boolean isActive = "on".equals(isActiveStr);

            // Tạo đối tượng Discount
            Discount discount = new Discount();
            discount.setDiscount_id(discountId);
            discount.setName(name.trim());
            discount.setDiscount_type(discountType);
            discount.setDiscount_value(discountValue);
            discount.setStart_date(new Timestamp(startDate.getTime()));
            discount.setEnd_date(new Timestamp(endDate.getTime()));
            discount.setIs_active(isActive);

            // Cập nhật vào database
            DiscountDAO discountDAO = new DiscountDAO();
            boolean success = discountDAO.updateDiscount(discount);

            if (success) {
                request.getSession().setAttribute("successMessage",
                        String.format("Cập nhật discount '%s' thành công!", name));
                response.sendRedirect("discount-management");
            } else {
                request.setAttribute("errorMessage", "Không thể cập nhật discount. Vui lòng thử lại.");
                request.setAttribute("discount", discount); // Giữ lại dữ liệu đã nhập
                doGet(request, response);
            }

        } catch (IllegalArgumentException e) {
            request.setAttribute("errorMessage", e.getMessage());
            doGet(request, response);
        } catch (ParseException e) {
            request.setAttribute("errorMessage",
                    "Định dạng ngày không hợp lệ. Vui lòng sử dụng định dạng yyyy-MM-dd HH:mm");
            doGet(request, response);
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return value != null ? value.trim() : "";
    }
}