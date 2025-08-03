package control;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import dao.ConversationDAO;
import entity.Conversation;
import entity.account;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "CustomerChatServlet", urlPatterns = {"/customer-chat/*"})
public class CustomerChatServlet extends HttpServlet {
    private ConversationDAO conversationDAO;
    private Gson gson;
    private static final int SALE_USER_ID = 3; // Sale user ID - adjust as needed

    @Override
    public void init() throws ServletException {
        conversationDAO = new ConversationDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                // Get chat history for customer
                handleGetChatHistory(request, response);
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print(gson.toJson("Endpoint not found"));
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Error: " + e.getMessage()));
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                // Send message from customer to sale
                handleSendMessage(request, response);
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print(gson.toJson("Endpoint not found"));
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Error: " + e.getMessage()));
        }
    }

    private void handleGetChatHistory(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
        account customer = (account) session.getAttribute("acc");

        if (customer == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print(gson.toJson("Unauthorized"));
            return;
        }

        List<Conversation> history = conversationDAO.getConversationHistory(customer.getUser_id(), SALE_USER_ID);
        out.print(gson.toJson(history));
    }

    private void handleSendMessage(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
        account customer = (account) session.getAttribute("acc");

        if (customer == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print(gson.toJson("Unauthorized"));
            return;
        }

        // Read JSON from request body
        StringBuilder sb = new StringBuilder();
        String line;
        try (java.io.BufferedReader reader = request.getReader()) {
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
        }

        JsonObject jsonRequest = gson.fromJson(sb.toString(), JsonObject.class);
        
        if (!jsonRequest.has("message")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Missing message field"));
            return;
        }

        String message = jsonRequest.get("message").getAsString();

        Conversation conversation = new Conversation(
            customer.getUser_id(), 
            SALE_USER_ID, 
            message, 
            customer.getUser_id()
        );

        boolean success = conversationDAO.insertMessage(conversation);
        
        if (success) {
            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("message", "Message sent successfully");
            out.print(gson.toJson(result));
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Failed to send message"));
        }
    }
} 