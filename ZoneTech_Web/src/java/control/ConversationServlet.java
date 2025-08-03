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

@WebServlet(name = "ConversationServlet", urlPatterns = {"/conversation/*"})
public class ConversationServlet extends HttpServlet {
    private ConversationDAO conversationDAO;
    private Gson gson;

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
                // Get customers with conversations (for admin)
                handleGetCustomers(request, response);
            } else if (pathInfo.startsWith("/history/")) {
                // Get conversation history
                handleGetHistory(request, response);
            } else if (pathInfo.startsWith("/unread/")) {
                // Get unread count
                handleGetUnreadCount(request, response);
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
                // Send message
                handleSendMessage(request, response);
            } else if (pathInfo.equals("/mark-read")) {
                // Mark messages as read
                handleMarkAsRead(request, response);
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print(gson.toJson("Endpoint not found"));
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Error: " + e.getMessage()));
        }
    }

    private void handleGetCustomers(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
        account admin = (account) session.getAttribute("acc");

        if (admin == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print(gson.toJson("Unauthorized"));
            return;
        }

        System.out.println("Getting customers for sale ID: 3");
        List<Conversation> customers = conversationDAO.getCustomersWithConversations(3); // Sale ID = 3
        System.out.println("Found " + customers.size() + " customers");
        for (Conversation c : customers) {
            System.out.println("Customer: " + c.getSenderName() + " - " + c.getMessage());
        }
        out.print(gson.toJson(customers));
    }

    private void handleGetHistory(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        String pathInfo = request.getPathInfo();
        String[] pathParts = pathInfo.split("/");
        
        if (pathParts.length < 3) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Invalid request"));
            return;
        }

        try {
            int user1Id = Integer.parseInt(pathParts[2]);
            int user2Id = Integer.parseInt(pathParts[3]);
            
            List<Conversation> history = conversationDAO.getConversationHistory(user1Id, user2Id);
            out.print(gson.toJson(history));
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Invalid user IDs"));
        }
    }

    private void handleGetUnreadCount(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        String pathInfo = request.getPathInfo();
        String[] pathParts = pathInfo.split("/");
        
        if (pathParts.length < 3) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Invalid request"));
            return;
        }

        try {
            int userId = Integer.parseInt(pathParts[2]);
            int unreadCount = conversationDAO.getUnreadMessageCount(userId);
            
            JsonObject result = new JsonObject();
            result.addProperty("unreadCount", unreadCount);
            out.print(gson.toJson(result));
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Invalid user ID"));
        }
    }

    private void handleSendMessage(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
        account sender = (account) session.getAttribute("acc");

        if (sender == null) {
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
        
        if (!jsonRequest.has("receiverId") || !jsonRequest.has("message")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Missing required fields"));
            return;
        }

        int receiverId = jsonRequest.get("receiverId").getAsInt();
        String message = jsonRequest.get("message").getAsString();

        // Validate message
        if (message.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Message cannot be empty"));
            return;
        }

        Conversation conversation = new Conversation(
            sender.getUser_id(), 
            receiverId, 
            message, 
            sender.getUser_id()
        );

        boolean success = conversationDAO.insertMessage(conversation);
        
        if (success) {
            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("message", "Message sent successfully");
            result.addProperty("conversationId", conversation.getConversationId());
            out.print(gson.toJson(result));
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Failed to send message"));
        }
    }

    private void handleMarkAsRead(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        PrintWriter out = response.getWriter();
        
        // Read JSON from request body
        StringBuilder sb = new StringBuilder();
        String line;
        try (java.io.BufferedReader reader = request.getReader()) {
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
        }

        JsonObject jsonRequest = gson.fromJson(sb.toString(), JsonObject.class);
        
        if (!jsonRequest.has("senderId") || !jsonRequest.has("receiverId")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Missing required fields"));
            return;
        }

        int senderId = jsonRequest.get("senderId").getAsInt();
        int receiverId = jsonRequest.get("receiverId").getAsInt();

        boolean success = conversationDAO.markMessagesAsRead(senderId, receiverId);
        
        if (success) {
            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("message", "Messages marked as read");
            out.print(gson.toJson(result));
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Failed to mark messages as read"));
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            if (pathInfo != null && pathInfo.startsWith("/")) {
                String[] pathParts = pathInfo.split("/");
                if (pathParts.length >= 2) {
                    int conversationId = Integer.parseInt(pathParts[1]);
                    boolean success = conversationDAO.deleteConversation(conversationId);
                    
                    if (success) {
                        JsonObject result = new JsonObject();
                        result.addProperty("success", true);
                        result.addProperty("message", "Conversation deleted successfully");
                        out.print(gson.toJson(result));
                    } else {
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        out.print(gson.toJson("Failed to delete conversation"));
                    }
                }
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print(gson.toJson("Endpoint not found"));
            }
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print(gson.toJson("Invalid conversation ID"));
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(gson.toJson("Error: " + e.getMessage()));
        }
    }
} 