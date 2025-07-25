package control;

import dao.ContactDAO;
import entity.Contact;
import entity.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name="ContactServlet", urlPatterns={"/ContactServlet"})
public class ContactServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        
        String service = request.getParameter("service");
        ContactDAO contactDAO = new ContactDAO();
        
        if (service != null) {
            switch (service) {
                case "submitContact":
                    submitContact(request, response, contactDAO);
                    break;
                case "getUserContacts":
                    getUserContacts(request, response, contactDAO);
                    break;
                default:
                    response.sendRedirect("ContactUs.jsp");
                    break;
            }
        } else {
            response.sendRedirect("ContactUs.jsp");
        }
    }
    
    private void submitContact(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO) 
            throws ServletException, IOException {
        
        try {
            // Lấy thông tin từ form
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String subject = request.getParameter("subject");
            String message = request.getParameter("message");
            String status = request.getParameter("status");
            
            // Validation
            if (name == null || name.trim().isEmpty() || 
                email == null || email.trim().isEmpty() || 
                subject == null || subject.trim().isEmpty() || 
                message == null || message.trim().isEmpty()) {
                
                request.setAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc!");
                request.getRequestDispatcher("ContactUs.jsp").forward(request, response);
                return;
            }
            
            // Kiểm tra email format
            if (!isValidEmail(email)) {
                request.setAttribute("error", "Email không hợp lệ!");
                request.getRequestDispatcher("ContactUs.jsp").forward(request, response);
                return;
            }
            
            // Tạo contact object
            Contact contact = new Contact();
            contact.setName(name);
            contact.setEmail(email);
            contact.setPhone(phone);
            contact.setSubject(subject);
            contact.setMessage(message);
            contact.setStatus(status);
            
            // Lấy user_id nếu user đã đăng nhập
            HttpSession session = request.getSession();
            entity.account user = (entity.account) session.getAttribute("acc");
            if (user != null) {
                contact.setUser_id(user.getUser_id());
            } else {
                contact.setUser_id(0); // Guest user
            }
            
            // Lưu vào database
            ContactDAO dao = new ContactDAO();
            boolean success = dao.addContact(contact);
            
            if (success) {
                request.setAttribute("success", "Cảm ơn bạn đã liên hệ với chúng tôi! Chúng tôi sẽ phản hồi sớm nhất có thể.");
            } else {
                request.setAttribute("error", "Có lỗi xảy ra khi gửi tin nhắn. Vui lòng thử lại sau!");
            }
            
        } catch (Exception e) {
            System.out.println("Error in submitContact: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra. Vui lòng thử lại sau!");
        }
        
        request.getRequestDispatcher("ContactUs.jsp").forward(request, response);
    }
    
    private void getUserContacts(HttpServletRequest request, HttpServletResponse response, ContactDAO contactDAO) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        entity.account user = (entity.account) session.getAttribute("acc");
        
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        try {
            // Lấy danh sách contacts của user
            var userContacts = contactDAO.getContactsByUserId(user.getUser_id());
            request.setAttribute("userContacts", userContacts);
            request.getRequestDispatcher("UserContacts.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("Error in getUserContacts: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi tải danh sách liên hệ.");
            request.getRequestDispatcher("ContactUs.jsp").forward(request, response);
        }
    }
    
    private boolean isValidEmail(String email) {
        String emailRegex = "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
        return email.matches(emailRegex);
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
        return "Contact Servlet";
    }
} 