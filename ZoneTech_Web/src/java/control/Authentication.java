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
public class Authentication extends HttpServlet {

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
                
                // Check if stored password is a valid BCrypt hash
                boolean isValidHash = a.getPassword() != null && 
                                    a.getPassword().startsWith("$2a$") && 
                                    a.getPassword().length() >= 60;
                
                boolean passwordMatches = false;
                if (isValidHash) {
                    try {
                        passwordMatches = BCrypt.checkpw(password, a.getPassword());
                        System.out.println("Password matches BCrypt hash: " + passwordMatches);
                    } catch (Exception e) {
                        System.out.println("Error checking BCrypt password: " + e.getMessage());
                        passwordMatches = false;
                    }
                } else {
                    System.out.println("Stored password is not a valid BCrypt hash: " + a.getPassword());
                    // For backward compatibility, you might want to check plain text
                    // passwordMatches = password.equals(a.getPassword());
                }
                if (!passwordMatches) {
                    request.setAttribute("mess", "Wrong email/password");
                    request.getRequestDispatcher("Login.jsp").forward(request, response);
                } else {
                    HttpSession session = request.getSession();
                    session.setAttribute("acc", a);
                    session.setMaxInactiveInterval(5000); // In seconds
                    System.out.println("Login successful, redirecting to productList");
                    switch (a.getRole_id()) {
                        case 1:
                            response.sendRedirect("productList");
                            break;
                        case 2: 
                            response.sendRedirect("shipper-console");
                            break;
                        case 3: 
                            response.sendRedirect("manager-news");
                            break;
                        case 4: 
                            response.sendRedirect("manager");
                            break;
                        case 5:
                            response.sendRedirect("editProfile?service=access");
                            break;
                        case 6:
                            response.sendRedirect("manager-product");
                            break;
                        default:
                            response.sendRedirect("Login.jsp");
                    }
                    
                }
            } else {
                System.out.println("Account not found for email: " + email);
                request.setAttribute("mess", "Wrong email/password");
                request.getRequestDispatcher("Login.jsp").forward(request, response);
            }
            
            //Logout Servlet
        } else if ("logout".equals(service)) {
            HttpSession session = request.getSession();
            session.removeAttribute("acc");
            session.removeAttribute("isGoogleAccount");
            response.sendRedirect("productList");
            
            //Register Servlet
        } else if ("register".equals(service)) {
            //Register Service
            try {
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String confirmPassword = request.getParameter("confirmPassword");

                // Add logging for received parameters
                System.out.println("Register attempt:");
                System.out.println("Username: " + username);
                System.out.println("Email: " + email);
                System.out.println("Password: " + password); // Be cautious in production
                System.out.println("Confirm Password: " + confirmPassword); // Be cautious in production

                // Validate password match
                if (!password.equals(confirmPassword)) {
                    System.out.println("Passwords do not match.");
                    request.setAttribute("mess", "Passwords do not match!");
                    request.getRequestDispatcher("Register.jsp").forward(request, response);
                    return;
                }
                System.out.println("Passwords match.");

                // Hash password using BCrypt
                String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

                // Log the generated hash
                System.out.println("Generated BCrypt hash: " + hashedPassword);

                // Create new account with hashed password
                account newAccount = new account(
                        0, // user_id will be auto-generated
                        "", // phone
                        hashedPassword,
                        "", // address
                        "", // ward
                        "", // district
                        "", // province
                        email,
                        username,
                        "", // avatar
                        1
                );

                System.out.println("Account object created: " + newAccount.getEmail());

                LoginDAO dao = new LoginDAO();
                System.out.println("Calling registerAccount DAO method...");
                boolean success = dao.registerAccount(newAccount);
                System.out.println("registerAccount returned: " + success);

                if (success) {
                    System.out.println("Registration successful. Redirecting to Login.jsp");
                    response.sendRedirect("Login.jsp");
                } else {
                    System.out.println("Registration failed via DAO. Email might exist.");
                    request.setAttribute("mess", "Registration failed! Email may already exist.");
                    request.getRequestDispatcher("Register.jsp").forward(request, response);
                }
            } catch (Exception e) {
                // Catch any unexpected exceptions and log them
                System.err.println("An unexpected error occurred during registration:");
                e.printStackTrace();
                request.setAttribute("mess", "An unexpected error occurred. Please try again.");
                request.getRequestDispatcher("Register.jsp").forward(request, response);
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
