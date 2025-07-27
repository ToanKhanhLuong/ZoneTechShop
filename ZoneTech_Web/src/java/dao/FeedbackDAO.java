package dao;

import dal.DBContext;
import entity.Feedback;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

public class FeedbackDAO extends DBContext {

    public boolean insertFeedback(Feedback feedback) {
        String query = "INSERT INTO FeedbackWeb (design_rating, overall_rating, comment, contact_info, visit_purpose, goal_achieved, visit_frequency) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            System.out.println("Executing SQL query: " + query);
            
            ps.setInt(1, feedback.getDesignRating());
            ps.setInt(2, feedback.getOverallRating());
            ps.setString(3, feedback.getComment());
            ps.setString(4, feedback.getContactInfo());
            ps.setString(5, feedback.getVisitPurpose());
            ps.setString(6, feedback.getGoalAchieved());
            ps.setString(7, feedback.getVisitFrequency());

            int result = ps.executeUpdate();
            System.out.println("Query execution result: " + result);
            return result > 0;

        } catch (SQLException e) {
            System.out.println("Error in insertFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public boolean insertProductFeedback(int userId, int productId, String comment, int rating, String imageUrl) {
        String query = "INSERT INTO Feedback (user_id, product_id, comment, rating, image_url) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.setString(3, comment);
            ps.setInt(4, rating);
            ps.setString(5, imageUrl);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in insertProductFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateProductFeedback(int userId, int productId, String comment, int rating, String imageUrl) {
        String query = "UPDATE Feedback SET comment = ?, rating = ?, image_url = ? WHERE user_id = ? AND product_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, comment);
            ps.setInt(2, rating);
            ps.setString(3, imageUrl);
            ps.setInt(4, userId);
            ps.setInt(5, productId);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateProductFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    public java.util.List<entity.Feedback> getAllFeedback() {
        java.util.List<entity.Feedback> feedbackList = new java.util.ArrayList<>();
        String query = "SELECT id, design_rating, overall_rating, comment, contact_info, visit_purpose, goal_achieved, visit_frequency, submitted_at FROM FeedbackWeb ORDER BY submitted_at DESC";

        try (PreparedStatement ps = connection.prepareStatement(query);
             java.sql.ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                entity.Feedback fb = new entity.Feedback();
                fb.setId(rs.getInt("id"));
                fb.setDesignRating(rs.getInt("design_rating"));
                fb.setOverallRating(rs.getInt("overall_rating"));
                fb.setComment(rs.getString("comment"));
                fb.setContactInfo(rs.getString("contact_info"));
                fb.setVisitPurpose(rs.getString("visit_purpose"));
                fb.setGoalAchieved(rs.getString("goal_achieved"));
                fb.setVisitFrequency(rs.getString("visit_frequency"));
                fb.setSubmittedAt(rs.getTimestamp("submitted_at"));
                feedbackList.add(fb);
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return feedbackList;
    }

    public Feedback getFeedbackByUserAndProduct(int userId, int productId) {
        String query = "SELECT * FROM Feedback WHERE user_id = ? AND product_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Feedback fb = new Feedback();
                    fb.setId(rs.getInt("feedback_id"));
                    fb.setComment(rs.getString("comment"));
                    fb.setRating(rs.getInt("rating"));
                    fb.setImageUrl(rs.getString("image_url"));
                    // set thêm các trường khác nếu cần
                    return fb;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFeedbackByUserAndProduct: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public List<Feedback> getFeedbacksByProductId(int productId) {
        List<Feedback> list = new java.util.ArrayList<>();
        String query = "SELECT * FROM Feedback WHERE product_id = ? ORDER BY feedback_id DESC";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Feedback fb = new Feedback();
                    fb.setId(rs.getInt("feedback_id"));
                    fb.setComment(rs.getString("comment"));
                    fb.setRating(rs.getInt("rating"));
                    fb.setImageUrl(rs.getString("image_url"));
                    // set thêm các trường khác nếu cần
                    list.add(fb);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFeedbacksByProductId: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Optional test method
    public static void main(String[] args) {
        FeedbackDAO dao = new FeedbackDAO();
        List<Feedback> a = dao.getAllFeedback();
        for (Feedback feedback : a) {
            System.out.println(a.toString());
        }
//        Feedback fb = new Feedback(5, 4, "Rất tốt!", "email@example.com", 
//                                   "Mua hàng", "Có", "Thường xuyên");
//        boolean result = dao.insertFeedback(fb);
//        System.out.println("Insert success? " + result);
    }
}
