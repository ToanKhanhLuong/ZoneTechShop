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
            request.setAttribute("error", "L?i: " + e.getMessage());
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
            request.setAttribute("error", "L?i: " + e.getMessage());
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
                request.setAttribute("error", "Không tìm th?y discount v?i ID: " + id);
                response.sendRedirect(request.getContextPath() + "/discount");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID không h?p l?");
            response.sendRedirect(request.getContextPath() + "/discount");
        }
    }

    private void addDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Processing add discount request");
        try {
            request.setCharacterEncoding("UTF-8");
            
            // Log các giá tr? nh?n ???c t? form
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
                throw new IllegalArgumentException("Vui lòng ch?n ngày b?t ??u khuy?n mãi");
            }
            if (endDateStr == null || endDateStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng ch?n ngày k?t thúc khuy?n mãi");
            }

            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);
            
            if (endDate.before(startDate)) {
                throw new IllegalArgumentException("Ngày k?t thúc (" + endDateStr + ") ph?i sau ngày b?t ??u (" + startDateStr + ")");
            }

            String discountType = request.getParameter("discountType");
            if (discountType == null || discountType.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng ch?n lo?i khuy?n mãi (Ph?n tr?m ho?c S? ti?n c? ??nh)");
            }

            String condition = request.getParameter("condition");
            if (condition == null || condition.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng nh?p ?i?u ki?n áp d?ng khuy?n mãi");
            }

            double amount;
            try {
                amount = Double.parseDouble(request.getParameter("amount"));
                if (amount <= 0) {
                    throw new IllegalArgumentException("Giá tr? khuy?n mãi ph?i l?n h?n 0");
                }
                if (discountType.equals("Percentage") && amount > 100) {
                    throw new IllegalArgumentException("Giá tr? ph?n tr?m khuy?n mãi không ???c v??t quá 100%");
                }
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Giá tr? khuy?n mãi không h?p l?. Vui lòng nh?p s?");
            }

            int promotionId;
            try {
                promotionId = Integer.parseInt(request.getParameter("promotionId"));
                if (promotionId <= 0) {
                    throw new IllegalArgumentException("Mã ch??ng trình khuy?n mãi ph?i là s? d??ng");
                }
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Mã ch??ng trình khuy?n mãi không h?p l?. Vui lòng nh?p s?");
            }

            Discount discount = new Discount(0, startDate, endDate, discountType, condition, amount, promotionId);
            System.out.println("Created discount object: " + discount.toString());
            
            if (discountDAO.addDiscount(discount)) {
                System.out.println("Successfully added discount");
                request.getSession().setAttribute("success_message", 
                    String.format("Thêm m?i khuy?n mãi thành công! (Lo?i: %s, Giá tr?: %s%s)", 
                        discountType, 
                        amount,
                        discountType.equals("Percentage") ? "%" : "?")
                );
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                System.out.println("Failed to add discount");
                String errorMsg = String.format(
                    "Không th? thêm m?i khuy?n mãi. Chi ti?t:<br>" +
                    "- Lo?i khuy?n mãi: %s<br>" +
                    "- Giá tr?: %s%s<br>" +
                    "- Th?i gian: %s ??n %s<br>" +
                    "- Mã ch??ng trình: %d<br>" +
                    "Vui lòng ki?m tra l?i thông tin ho?c liên h? admin.",
                    discountType, amount, discountType.equals("Percentage") ? "%" : "?",
                    startDateStr, endDateStr, promotionId
                );
                request.setAttribute("error", errorMsg);
                request.setAttribute("discounts", discountDAO.getAllDiscounts());
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (IllegalArgumentException e) {
            System.out.println("Validation error: " + e.getMessage());
            request.setAttribute("error", "L?i nh?p li?u: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in addDiscount: " + e.getMessage());
            e.printStackTrace();
            String errorMsg = String.format(
                "L?i h? th?ng: %s<br>" +
                "Vui lòng th? l?i sau ho?c liên h? admin n?u l?i v?n ti?p t?c.",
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
                throw new IllegalArgumentException("Ngày k?t thúc ph?i sau ngày b?t ??u");
            }

            String discountType = request.getParameter("discountType");
            String condition = request.getParameter("condition");
            double amount = Double.parseDouble(request.getParameter("amount"));
            
            if (amount <= 0) {
                throw new IllegalArgumentException("Giá tr? khuy?n mãi ph?i l?n h?n 0");
            }

            int promotionId = Integer.parseInt(request.getParameter("promotionId"));

            Discount discount = new Discount(id, startDate, endDate, discountType, condition, amount, promotionId);
            System.out.println("Updating discount: " + discount.toString());
            
            if (discountDAO.updateDiscount(discount)) {
                System.out.println("Successfully updated discount");
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                System.out.println("Failed to update discount");
                request.setAttribute("error", "Không th? c?p nh?t discount");
                request.setAttribute("discounts", discountDAO.getAllDiscounts());
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (IllegalArgumentException e) {
            System.out.println("Validation error: " + e.getMessage());
            request.setAttribute("error", "L?i: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in updateDiscount: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "L?i h? th?ng: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }

    private void deleteDiscount(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Processing delete discount request");
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            System.out.println("Deleting discount ID: " + id);
            
            if (discountDAO.deleteDiscount(id)) {
                System.out.println("Successfully deleted discount");
                response.sendRedirect(request.getContextPath() + "/discount");
            } else {
                System.out.println("Failed to delete discount");
                request.setAttribute("error", "Không th? xóa discount");
                request.setAttribute("discounts", discountDAO.getAllDiscounts());
                request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println("Error in deleteDiscount: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "L?i: " + e.getMessage());
            request.setAttribute("discounts", discountDAO.getAllDiscounts());
            request.getRequestDispatcher("/SaleManagement.jsp").forward(request, response);
        }
    }
} 