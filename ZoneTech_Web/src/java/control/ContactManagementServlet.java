package control;

import dao.ContactDAO;
import entity.Contact;
import entity.account;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ContactManagementServlet", urlPatterns = {"/ContactManagementServlet"})
public class ContactManagementServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        // Kiểm tra quyền admin (role_id = 5)
        HttpSession session = request.getSession();
        account acc = (account) session.getAttribute("acc");

        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String service = request.getParameter("service");
        ContactDAO contactDAO = new ContactDAO();

        if (service != null) {
            switch (service) {
                case "list":
                    listContacts(request, response, contactDAO);
                    break;
                case "view":
                    viewContact(request, response, contactDAO);
                    break;
                case "respond":
                    respondToContact(request, response, contactDAO);
                    break;
                case "delete":
                    deleteContact(request, response, contactDAO);
                    break;
                case "filter":
                    filterContacts(request, response, contactDAO);
                    break;
                default:
                    listContacts(request, response, contactDAO);
                    break;
            }
        } else {
            listContacts(request, response, contactDAO);
        }
    }

    private void listContacts(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO)
            throws ServletException, IOException {

        try {
            // Lấy tất cả contacts
            List<Contact> contacts = contactDAO.getAllContacts();

            // Đếm số lượng theo status
            int pendingCount = contactDAO.getContactCountByStatus("Pending");
            int resolvedCount = contactDAO.getContactCountByStatus("Resolved");

            request.setAttribute("contacts", contacts);
            request.setAttribute("pendingCount", pendingCount);
            request.setAttribute("resolvedCount", resolvedCount);

            request.getRequestDispatcher("ContactManagement.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("Error in listContacts: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi tải danh sách liên hệ.");
            request.getRequestDispatcher("ContactManagement.jsp").forward(request, response);
        }
    }

    private void viewContact(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO)
            throws ServletException, IOException {

        try {
            String contactIdStr = request.getParameter("id");
            if (contactIdStr == null || contactIdStr.trim().isEmpty()) {
                response.sendRedirect("ContactManagementServlet?service=list");
                return;
            }

            int contactId = Integer.parseInt(contactIdStr);
            Contact contact = contactDAO.getContactById(contactId);

            if (contact == null) {
                request.setAttribute("error", "Không tìm thấy liên hệ này.");
                listContacts(request, response, contactDAO);
                return;
            }

            request.setAttribute("contact", contact);
            request.getRequestDispatcher("ContactDetail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("ContactManagementServlet?service=list");
        } catch (Exception e) {
            System.out.println("Error in viewContact: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi xem chi tiết liên hệ.");
            listContacts(request, response, contactDAO);
        }
    }

    private void respondToContact(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO)
            throws ServletException, IOException {

        try {
            String contactIdStr = request.getParameter("contact_id");
            String status = request.getParameter("status");
            String adminResponse = request.getParameter("admin_response");

            if (contactIdStr == null || status == null || adminResponse == null) {
                request.setAttribute("error", "Thiếu thông tin cần thiết.");
                listContacts(request, response, contactDAO);
                return;
            }

            int contactId = Integer.parseInt(contactIdStr);

            // Validation
            if (adminResponse.trim().isEmpty()) {
                request.setAttribute("error", "Vui lòng nhập nội dung phản hồi.");
                Contact contact = contactDAO.getContactById(contactId);
                request.setAttribute("contact", contact);
                request.getRequestDispatcher("ContactDetail.jsp").forward(request, response);
                return;
            }

            // Cập nhật contact
            boolean success = contactDAO.updateContactResponse(contactId, status, adminResponse.trim());

            if (success) {
                request.setAttribute("success", "Đã phản hồi thành công!");
            } else {
                request.setAttribute("error", "Có lỗi xảy ra khi phản hồi.");
            }

            // Chuyển về trang chi tiết
            Contact contact = contactDAO.getContactById(contactId);
            request.setAttribute("contact", contact);
            request.getRequestDispatcher("ContactDetail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID liên hệ không hợp lệ.");
            listContacts(request, response, contactDAO);
        } catch (Exception e) {
            System.out.println("Error in respondToContact: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi phản hồi.");
            listContacts(request, response, contactDAO);
        }
    }

    private void deleteContact(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO)
            throws ServletException, IOException {

        try {
            String contactIdStr = request.getParameter("id");
            if (contactIdStr == null || contactIdStr.trim().isEmpty()) {
                response.sendRedirect("ContactManagementServlet?service=list");
                return;
            }

            int contactId = Integer.parseInt(contactIdStr);
            boolean success = contactDAO.deleteContact(contactId);

            if (success) {
                request.setAttribute("success", "Đã xóa liên hệ thành công!");
            } else {
                request.setAttribute("error", "Có lỗi xảy ra khi xóa liên hệ.");
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID liên hệ không hợp lệ.");
        } catch (Exception e) {
            System.out.println("Error in deleteContact: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi xóa liên hệ.");
        }

        listContacts(request, response, contactDAO);
    }

    private void filterContacts(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO)
            throws ServletException, IOException {

        try {
            String status = request.getParameter("status");
            String subject = request.getParameter("subject");
            List<Contact> contacts;

            boolean filterByStatus = status != null && !status.equals("all");
            boolean filterBySubject = subject != null && !subject.trim().isEmpty();

            if (filterByStatus && filterBySubject) {
                // Lọc đồng thời cả status và subject (subject so sánh chính xác)
                contacts = contactDAO.getContactsByStatusAndSubject(status, subject.trim());
                request.setAttribute("selectedStatus", status);
                request.setAttribute("selectedSubject", subject);
            } else if (filterByStatus) {
                contacts = contactDAO.getContactsByStatus(status);
                request.setAttribute("selectedStatus", status);
            } else if (filterBySubject) {
                contacts = contactDAO.getContactsBySubjectExact(subject.trim());
                request.setAttribute("selectedSubject", subject);
            } else {
                contacts = contactDAO.getAllContacts();
            }

            // Đếm số lượng theo status
            int pendingCount = contactDAO.getContactCountByStatus("Pending");
            int resolvedCount = contactDAO.getContactCountByStatus("Resolved");

            request.setAttribute("contacts", contacts);
            request.setAttribute("pendingCount", pendingCount);
            request.setAttribute("resolvedCount", resolvedCount);

            request.getRequestDispatcher("ContactManagement.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("Error in filterContacts: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi lọc danh sách liên hệ.");
            listContacts(request, response, contactDAO);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Contact Management Servlet";
    }
}
