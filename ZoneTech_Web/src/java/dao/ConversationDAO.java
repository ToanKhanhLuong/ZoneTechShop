package dao;

import dal.DBContext;
import entity.Conversation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ConversationDAO extends DBContext {

    public ConversationDAO() {
    }

    // Insert new message
    public boolean insertMessage(Conversation conversation) {
        String sql = "INSERT INTO Conversation (sender_id, receiver_id, message, send_at, user_id, is_read, message_type) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, conversation.getSenderId());
            ps.setInt(2, conversation.getReceiverId());
            ps.setString(3, conversation.getMessage());
            ps.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
            ps.setInt(5, conversation.getUserId());
            ps.setBoolean(6, conversation.isRead());
            ps.setString(7, conversation.getMessageType());
            
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get conversation history between two users
    public List<Conversation> getConversationHistory(int user1Id, int user2Id) {
        List<Conversation> conversations = new ArrayList<>();
        String sql = "SELECT c.*, " +
                    "u1.name as sender_name, u2.name as receiver_name " +
                    "FROM Conversation c " +
                    "LEFT JOIN Users u1 ON c.sender_id = u1.user_id " +
                    "LEFT JOIN Users u2 ON c.receiver_id = u2.user_id " +
                    "WHERE (c.sender_id = ? AND c.receiver_id = ?) OR (c.sender_id = ? AND c.receiver_id = ?) " +
                    "ORDER BY c.send_at ASC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, user1Id);
            ps.setInt(2, user2Id);
            ps.setInt(3, user2Id);
            ps.setInt(4, user1Id);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Conversation conv = new Conversation();
                    conv.setConversationId(rs.getInt("conversation_id"));
                    conv.setSenderId(rs.getInt("sender_id"));
                    conv.setReceiverId(rs.getInt("receiver_id"));
                    conv.setMessage(rs.getString("message"));
                    conv.setSendAt(rs.getTimestamp("send_at"));
                    conv.setUserId(rs.getInt("user_id"));
                    conv.setRead(rs.getBoolean("is_read"));
                    conv.setMessageType(rs.getString("message_type"));
                    conv.setSenderName(rs.getString("sender_name"));
                    conv.setReceiverName(rs.getString("receiver_name"));
                    conversations.add(conv);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conversations;
    }

    // Get all customers who have conversations with sale/admin
    public List<Conversation> getCustomersWithConversations(int saleId) {
        List<Conversation> customers = new ArrayList<>();
        String sql = "SELECT DISTINCT " +
                    "CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END as customer_id, " +
                    "u.name as customer_name, " +
                    "u.email as customer_email, " +
                    "(SELECT TOP 1 message FROM Conversation WHERE " +
                    "(sender_id = ? AND receiver_id = (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END)) OR (sender_id = (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END) AND receiver_id = ?) " +
                    "ORDER BY send_at DESC) as last_message, " +
                    "(SELECT TOP 1 send_at FROM Conversation WHERE " +
                    "(sender_id = ? AND receiver_id = (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END)) OR (sender_id = (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END) AND receiver_id = ?) " +
                    "ORDER BY send_at DESC) as last_message_time, " +
                    "(SELECT COUNT(*) FROM Conversation WHERE receiver_id = ? AND sender_id = (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END) AND is_read = 0) as unread_count " +
                    "FROM Conversation c " +
                    "LEFT JOIN Users u ON (CASE WHEN c.sender_id = ? THEN c.receiver_id ELSE c.sender_id END) = u.user_id " +
                    "WHERE (c.sender_id = ? OR c.receiver_id = ?) " +
                    "ORDER BY last_message_time DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, saleId);
            ps.setInt(2, saleId);
            ps.setInt(3, saleId);
            ps.setInt(4, saleId);
            ps.setInt(5, saleId);
            ps.setInt(6, saleId);
            ps.setInt(7, saleId);
            ps.setInt(8, saleId);
            ps.setInt(9, saleId);
            ps.setInt(10, saleId);
            ps.setInt(11, saleId);
            ps.setInt(12, saleId);
            ps.setInt(13, saleId);
            ps.setInt(14, saleId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Conversation conv = new Conversation();
                    // Set fields that MessengerChat.jsp expects
                    conv.setSenderId(rs.getInt("customer_id")); // This will be mapped to customerId
                    conv.setMessage(rs.getString("last_message")); // This will be mapped to lastMessage
                    conv.setSendAt(rs.getTimestamp("last_message_time")); // This will be mapped to lastMessageTime
                    conv.setSenderName(rs.getString("customer_name")); // This will be mapped to customerName
                    conv.setReceiverName(rs.getString("customer_email"));
                    // Set unread count as a custom field
                    conv.setUserId(rs.getInt("unread_count")); // This will be mapped to unreadCount
                    customers.add(conv);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return customers;
    }

    // Mark messages as read
    public boolean markMessagesAsRead(int senderId, int receiverId) {
        String sql = "UPDATE Conversation SET is_read = 1 WHERE sender_id = ? AND receiver_id = ? AND is_read = 0";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get unread message count for a user
    public int getUnreadMessageCount(int userId) {
        String sql = "SELECT COUNT(*) as unread_count FROM Conversation WHERE receiver_id = ? AND is_read = 0";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("unread_count");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Get latest message for a conversation
    public Conversation getLatestMessage(int user1Id, int user2Id) {
        String sql = "SELECT TOP 1 c.*, " +
                    "u1.name as sender_name, u2.name as receiver_name " +
                    "FROM Conversation c " +
                    "LEFT JOIN Users u1 ON c.sender_id = u1.user_id " +
                    "LEFT JOIN Users u2 ON c.receiver_id = u2.user_id " +
                    "WHERE (c.sender_id = ? AND c.receiver_id = ?) OR (c.sender_id = ? AND c.receiver_id = ?) " +
                    "ORDER BY c.send_at DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, user1Id);
            ps.setInt(2, user2Id);
            ps.setInt(3, user2Id);
            ps.setInt(4, user1Id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Conversation conv = new Conversation();
                    conv.setConversationId(rs.getInt("conversation_id"));
                    conv.setSenderId(rs.getInt("sender_id"));
                    conv.setReceiverId(rs.getInt("receiver_id"));
                    conv.setMessage(rs.getString("message"));
                    conv.setSendAt(rs.getTimestamp("send_at"));
                    conv.setUserId(rs.getInt("user_id"));
                    conv.setRead(rs.getBoolean("is_read"));
                    conv.setMessageType(rs.getString("message_type"));
                    conv.setSenderName(rs.getString("sender_name"));
                    conv.setReceiverName(rs.getString("receiver_name"));
                    return conv;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Delete conversation (for admin purposes)
    public boolean deleteConversation(int conversationId) {
        String sql = "DELETE FROM Conversation WHERE conversation_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, conversationId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Test main method
    public static void main(String[] args) {
        ConversationDAO dao = new ConversationDAO();
        
        System.out.println("=== Testing ConversationDAO with Sale ID = 3 ===");
        
        try {
            // Test 1: Insert message from customer to sale
            System.out.println("\n1. Testing insertMessage...");
            Conversation testConv = new Conversation();
            testConv.setSenderId(2); // customer
            testConv.setReceiverId(3); // sale
            testConv.setMessage("Xin chào sale, tôi muốn hỏi về sản phẩm");
            testConv.setUserId(2);
            testConv.setRead(false);
            testConv.setMessageType("text");
            
            boolean insertResult = dao.insertMessage(testConv);
            System.out.println("Insert result: " + insertResult);
            
            // Test 2: Get conversation history between customer and sale
            System.out.println("\n2. Testing getConversationHistory...");
            List<Conversation> history = dao.getConversationHistory(2, 3);
            System.out.println("Found " + history.size() + " messages in history");
            for (Conversation c : history) {
                System.out.println("- " + c.getSenderName() + ": " + c.getMessage() + " (" + c.getSendAt() + ")");
            }
            
            // Test 3: Get customers with conversations for sale (ID = 3)
            System.out.println("\n3. Testing getCustomersWithConversations for Sale ID = 3...");
            List<Conversation> customers = dao.getCustomersWithConversations(3);
            System.out.println("Found " + customers.size() + " customers with conversations");
            for (Conversation c : customers) {
                System.out.println("- Customer: " + c.getSenderName() + " | Last message: " + c.getMessage() + " | Unread: " + c.getUserId());
            }
            
            // Test 4: Get unread count for sale
            System.out.println("\n4. Testing getUnreadMessageCount for Sale ID = 3...");
            int unreadCount = dao.getUnreadMessageCount(3);
            System.out.println("Unread messages for sale: " + unreadCount);
            
            // Test 5: Mark messages as read
            System.out.println("\n5. Testing markMessagesAsRead...");
            boolean markResult = dao.markMessagesAsRead(2, 3);
            System.out.println("Mark as read result: " + markResult);
            
            // Test 6: Get latest message
            System.out.println("\n6. Testing getLatestMessage...");
            Conversation latest = dao.getLatestMessage(2, 3);
            if (latest != null) {
                System.out.println("Latest message: " + latest.getMessage() + " from " + latest.getSenderName());
            } else {
                System.out.println("No latest message found");
            }
            
            System.out.println("\n=== All tests completed ===");
            
        } catch (Exception e) {
            System.err.println("Error during testing: " + e.getMessage());
            e.printStackTrace();
        }
    }
} 