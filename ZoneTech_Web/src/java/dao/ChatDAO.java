package dao;

import dal.DBContext;
import entity.Conversation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ChatDAO extends DBContext {
    public void saveMessage(int userId, int senderId, int receiverId, String message) {
        String sql = "INSERT INTO Conversation (user_id, sender_id, receiver_id, message, send_at) VALUES (?, ?, ?, ?, GETDATE())";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, senderId);
            ps.setInt(3, receiverId);
            ps.setString(4, message);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error saving message: " + e.getMessage());
        }
    }

    public List<Conversation> getConversation(int userId, int user1Id, int user2Id) {
        List<Conversation> messages = new ArrayList<>();
        String sql = "SELECT * FROM Conversation WHERE user_id = ? AND ((sender_id = ? AND receiver_id = ?) OR (sender_id = ? AND receiver_id = ?)) ORDER BY send_at ASC";
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, user1Id);
            ps.setInt(3, user2Id);
            ps.setInt(4, user2Id);
            ps.setInt(5, user1Id);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                Conversation msg = new Conversation();
                msg.setConversationId(rs.getInt("conversation_id"));
                msg.setUserId(rs.getInt("user_id"));
                msg.setSenderId(rs.getInt("sender_id"));
                msg.setReceiverId(rs.getInt("receiver_id"));
                msg.setMessage(rs.getString("message"));
                msg.setSendAt(rs.getTimestamp("send_at"));
                messages.add(msg);
            }
        } catch (SQLException e) {
            System.out.println("Error getting conversation: " + e.getMessage());
        }
        return messages;
    }
}