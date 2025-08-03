package control;

import java.io.IOException;
import java.util.List;


import dao.ConversationDAO;
import entity.Conversation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "MessengerChatServlet", urlPatterns = {"/messenger-chat"})
public class MessengerChatServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Check if user is logged in
        if (session.getAttribute("acc") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        
        // Set sale access flag for this session
        session.setAttribute("saleChatAccess", true);
        

        
        // Load customer data from DAO
        try {
            System.out.println("=== MessengerChatServlet Debug ===");
            ConversationDAO conversationDAO = new ConversationDAO();
            System.out.println("DAO created successfully");
            
            List<Conversation> customers = conversationDAO.getCustomersWithConversations(3); // Sale ID = 3
            System.out.println("DAO query completed, found " + customers.size() + " customers");
            
            // Debug: Print each customer
            for (Conversation c : customers) {
                System.out.println("Customer: ID=" + c.getSenderId() + ", Name=" + c.getSenderName() + ", Message=" + c.getMessage());
            }
            
            // Set data in request attribute for JSP (without JSON for now)
            request.setAttribute("customers", customers);
            System.out.println("Request attribute set with " + customers.size() + " customers");
            System.out.println("Request attribute set successfully");
            
        } catch (Exception e) {
            System.err.println("MessengerChatServlet: Error loading customer data: " + e.getMessage());
            e.printStackTrace();
            // Set empty list if error
            request.setAttribute("customers", new java.util.ArrayList<>());
            System.out.println("Set empty array due to error");
        }
        
        // Forward to MessengerChat.jsp
        request.getRequestDispatcher("MessengerChat.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
} 