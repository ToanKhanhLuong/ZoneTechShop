package control;


import dao.DiscountDAO;
import entity.Discount;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Date;

@WebServlet(name = "DiscountServlet", urlPatterns = {"/discount/*"})
public class DiscountServlet extends HttpServlet {
    private DiscountDAO discountDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        discountDAO = new DiscountDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();
        System.out.println("GET Request PathInfo: " + action);
        
        if (action == null) {
            action = "/";
        }

        try {
            switch (action) {
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/delete":
                    deleteDiscount(request, response);
                    break;
                default:
                    listDiscounts(request, response);
                    break;
            }
        } catch (Exception e) {
            System.out.println("Error in doGet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getPathInfo();
        System.out.println("POST Request PathInfo: " + action);
        
        if (action == null) {
            action = "/";
        }

        try {
            switch (action) {
                case "/add":
                    addDiscount(request, response);
                    break;
                case "/update":
                    updateDiscount(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/discount");
                    break;
            }
        } catch (Exception e) {
            System.out.println("Error in doPost: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }

    private void listDiscounts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Listing all discounts");
        request.setAttribute("discounts", discountDAO.getAllDiscounts());
        request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            System.out.println("Showing edit form for discount ID: " + id);
            Discount discount = discountDAO.getDiscountById(id);
            if (discount != null) {
                request.setAttribute("discount", discount);
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Không tìm thấy discount với ID: " + id);
                response.sendRedirect(request.getContextPath() + "/discount");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID không hợp lệ");
            response.sendRedirect(request.getContextPath() + "/discount");
        }
    }

    private void addDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Processing add discount request");
        try {
            request.setCharacterEncoding("UTF-8");
            
            // Log các giá trị nhận được từ form
            System.out.println("Start Date: " + request.getParameter("startDate"));
            System.out.println("End Date: " + request.getParameter("endDate"));
            System.out.println("Discount Type: " + request.getParameter("discountType"));
            System.out.println("Condition: " + request.getParameter("condition"));
            System.out.println("Amount: " + request.getParameter("amount"));
            System.out.println("Promotion ID: " + request.getParameter("promotionId"));

            // Validate dates
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");
            if (startDateStr == null || startDateStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng chọn ngày bắt đầu khuyến mãi");
            }
            if (endDateStr == null || endDateStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng chọn ngày kết thúc khuyến mãi");
            }

            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);
            
            if (endDate.before(startDate)) {
                throw new IllegalArgumentException("Ngày kết thúc (" + endDateStr + ") phải sau ngày bắt đầu (" + startDateStr + ")");
            }

            String discountType = request.getParameter("discountType");
            if (discountType == null || discountType.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng chọn loại khuyến mãi (Phần trăm hoặc Số tiền cố định)");
            }

            String condition = request.getParameter("condition");
            if (condition == null || condition.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng nhập điều kiện áp dụng khuyến mãi");
            }

            double amount;
            try {
                amount = Double.parseDouble(request.getParameter("amount"));
                if (amount <= 0) {
                    throw new IllegalArgumentException("Giá trị khuyến mãi phải lớn hơn 0");
                }
                if (discountType.equals("Percentage") && amount > 100) {
                    throw new IllegalArgumentException("Giá trị phần trăm khuyến mãi không được vượt quá 100%");
                }
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Giá trị khuyến mãi không hợp lệ. Vui lòng nhập số?");
            }

            int promotionId;
            try {
                promotionId = Integer.parseInt(request.getParameter("promotionId"));
                if (promotionId <= 0) {
                    throw new IllegalArgumentException("Mã chương trình khuyến mãi phải là số dương");
                }
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Mã chương trình khuyến mãi không hợp lệ. Vui lòng nhập số?");
            }

            Discount discount = new Discount(0, startDate, endDate, discountType, condition, amount, promotionId);
            System.out.println("Created discount object: " + discount.toString());
            
            if (discountDAO.addDiscount(discount)) {
                System.out.println("Successfully added discount");
                request.getSession().setAttribute("success_message", 
                    String.format("Thêm mới khuyến mãi thành công! (Loại: %s, Giá trị: %s%s)", 
                        discountType, 
                        amount,
                        discountType.equals("Percentage") ? "%" : "?")
                );
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                System.out.println("Failed to add discount");
                String errorMsg = String.format(
                    "Không thể thêm mới khuyến mãi. Chi tiết:<br>" +
                    "- Loại khuyến mãi: %s<br>" +
                    "- Giá trị: %s%s<br>" +
                    "- Thời gian: %s đến %s<br>" +
                    "- Mã chương trình: %d<br>" +
                    "Vui lòng kiểm tra lại thông tin hoặc liên hệ admin.",
                    discountType, amount, discountType.equals("Percentage") ? "%" : "?",
                    startDateStr, endDateStr, promotionId
                );
                request.setAttribute("error", errorMsg);
                request.setAttribute("discounts", discountDAO.getAllDiscounts());
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (IllegalArgumentException e) {
            System.out.println("Validation error: " + e.getMessage());
            request.setAttribute("error", "Lỗi nhập liệu: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in addDiscount: " + e.getMessage());
            e.printStackTrace();
            String errorMsg = String.format(
                "Lỗi hệ thống: %s<br>" +
                "Vui lòng thử lại sau hoặc liên hệ admin nếu lỗi vẫn tiếp tục.",
                e.getMessage()
            );
            request.setAttribute("error", errorMsg);
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }

    private void updateDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Processing update discount request");
        try {
            request.setCharacterEncoding("UTF-8");
            
            int id = Integer.parseInt(request.getParameter("id"));
            Date startDate = Date.valueOf(request.getParameter("startDate"));
            Date endDate = Date.valueOf(request.getParameter("endDate"));
            
            if (endDate.before(startDate)) {
                throw new IllegalArgumentException("Ngày kết thúc phải sau ngày bắt đầu");
            }

            String discountType = request.getParameter("discountType");
            String condition = request.getParameter("condition");
            double amount = Double.parseDouble(request.getParameter("amount"));
            
            if (amount <= 0) {
                throw new IllegalArgumentException("Giá trị khuyến mãi phải lớn hơn 0");
            }

            int promotionId = Integer.parseInt(request.getParameter("promotionId"));

            Discount discount = new Discount(id, startDate, endDate, discountType, condition, amount, promotionId);
            System.out.println("Updating discount: " + discount.toString());
            
            if (discountDAO.updateDiscount(discount)) {
                System.out.println("Successfully updated discount");
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                request.setAttribute("error", "Không thể cập nhật discount");
                request.setAttribute("discount", discount);
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID không hợp lệ.");
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Lỗi cập nhật: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in updateDiscount: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống khi cập nhật: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }

    private void deleteDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Processing delete discount request");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            if (discountDAO.deleteDiscount(id)) {
                System.out.println("Successfully deleted discount ID: " + id);
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                request.setAttribute("error", "Không thể xóa discount");
                request.setAttribute("discounts", discountDAO.getAllDiscounts());
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID không hợp lệ.");
            response.sendRedirect(request.getContextPath() + "/discount");
        } catch (Exception e) {
            System.out.println("Error in deleteDiscount: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống khi xóa: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }
} 