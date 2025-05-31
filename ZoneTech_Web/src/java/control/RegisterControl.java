package control;

import dao.LoginDAO;
import entity.account;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name="RegisterControl", urlPatterns={"/RegisterControl"})
public class RegisterControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // Validate password match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("mess", "Passwords do not match!");
            request.getRequestDispatcher("Register.jsp").forward(request, response);
            return;
        }
        
        // Hash password using BCrypt
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        
        // Create new account with hashed password
        account newAccount = new account(
            0, // user_id will be auto-generated
            "", // phone
            hashedPassword,
            "", // address
            email,
            username,
            "", // avatar
            2  // role_id (2 for normal user)
        );
        
        LoginDAO dao = new LoginDAO();
        boolean success = dao.registerAccount(newAccount);
        
        if (success) {
            response.sendRedirect("Login.jsp");
        } else {
            request.setAttribute("mess", "Registration failed! Email may already exist.");
            request.getRequestDispatcher("Register.jsp").forward(request, response);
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
        return "Short description";
    }
} 