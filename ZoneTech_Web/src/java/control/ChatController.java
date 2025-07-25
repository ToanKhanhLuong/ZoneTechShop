package control;

import dao.ChatDAO;
import entity.Conversation;
import entity.account;
import com.google.gson.Gson;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/chat")
public class ChatController extends HttpServlet {
    private ChatDAO chatDAO = new ChatDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        entity.account user = (entity.account) session.getAttribute("acc");
        if (user == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        int userId = user.getUser_id();
        int csId = 1; // ID của customer service
        List<entity.Conversation> messages = chatDAO.getConversation(userId, userId, csId);
        resp.setContentType("application/json");
        resp.getWriter().write(new Gson().toJson(messages));
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        entity.account user = (entity.account) session.getAttribute("acc");
        if (user == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        int userId = user.getUser_id();
        int csId = 1; // ID của customer service
        String message = req.getParameter("message");
        chatDAO.saveMessage(userId, userId, csId, message);
        resp.setStatus(HttpServletResponse.SC_OK);
    }
} 