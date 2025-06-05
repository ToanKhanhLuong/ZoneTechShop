package control;

import dao.LoginDAO;
import entity.account;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name = "LoginControl", urlPatterns = {"/LoginControl"})
public class LoginControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String service = request.getParameter("service");
        if ("login".equals(service)) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            // Add logging for debugging
            System.out.println("Login attempt for email: " + email);
            System.out.println("Input password: " + password); // Be cautious with logging passwords in production

            LoginDAO dao1 = new LoginDAO();
            account a = dao1.getAccountByEmail(email); // get user by email only

            // Add logging for debugging
            if (a != null) {
                System.out.println("Account found: " + a.getEmail());
                System.out.println("Stored hashed password: " + a.getPassword());
                boolean passwordMatches = BCrypt.checkpw(password, a.getPassword());
                System.out.println("Password matches BCrypt hash: " + passwordMatches);
                if (!passwordMatches) {
                    request.setAttribute("mess", "Wrong email/password");
                    request.getRequestDispatcher("Login.jsp").forward(request, response);
                } else {
                    HttpSession session = request.getSession();
                    session.setAttribute("acc", a);
                    session.setMaxInactiveInterval(1000); // In seconds
                    System.out.println("Login successful, redirecting to HomePage.jsp");
                    response.sendRedirect("HomePage.jsp");
                }
            } else {
                System.out.println("Account not found for email: " + email);
                request.setAttribute("mess", "Wrong email/password");
                request.getRequestDispatcher("Login.jsp").forward(request, response);
            }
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
