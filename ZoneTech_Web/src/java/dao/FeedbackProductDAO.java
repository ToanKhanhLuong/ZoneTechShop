/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dal.DBContext;
import entity.FeedbackProduct;
import entity.FeedbackProductWithUser;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;
import java.util.ArrayList;
import java.sql.ResultSet;

/**
 *
 * @author ADMIN
 */
public class FeedbackProductDAO extends DBContext {
    
    public boolean insertFeedbackProduct(FeedbackProduct feedbackP) {     
        String query = "INSERT INTO ProductFeedback (product_id, user_id, rating, comment, image_url, status) VALUES (?, ?, ?, ?, ?, ?)";
        System.out.println("Product " + query);
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, feedbackP.getProduct_id());
            ps.setInt(2, feedbackP.getUser_id());
            ps.setInt(3, feedbackP.getRating());
            ps.setString(4, feedbackP.getComment());
            ps.setString(5, feedbackP.getImage_url());
            ps.setString(6, feedbackP.getStatus());

            int result = ps.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.out.println("Error in insertProductFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    public java.util.List<entity.FeedbackProduct> getAllFeedbackProduct() {
        java.util.List<entity.FeedbackProduct> feedbackListProduct = new java.util.ArrayList<>();
        String query = "SELECT * FROM ProductFeedback ORDER BY created_at DESC";

        try (PreparedStatement ps = connection.prepareStatement(query);
             java.sql.ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                entity.FeedbackProduct fp = new entity.FeedbackProduct();
                fp.setId(rs.getInt("id"));
                fp.setProduct_id(rs.getInt("product_id"));
                fp.setUser_id(rs.getInt("user_id"));
                fp.setRating(rs.getInt("rating"));
                fp.setComment(rs.getString("comment"));
                fp.setImage_url(rs.getString("image_url")); 
                fp.setCreated_at(rs.getTimestamp("created_at"));
                fp.setStatus(rs.getString("status"));
                feedbackListProduct.add(fp);
                System.out.println("Added feedback: " + fp.getId());
            }
            System.out.println("Total feedbacks found: " + feedbackListProduct.size());
        } catch (SQLException e) {
            System.out.println("Error in getAllFeedback: " + e.getMessage());
            e.printStackTrace();
        }
        return feedbackListProduct;
    }
    
    public boolean deleteFeedbackProductById(int id) {
        String query = "DELETE FROM ProductFeedback WHERE id = ?";
        System.out.println("DELETED" + query);
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteFeedbackProductById: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean approveFeedbackProduct(int id) {
        String query = "UPDATE ProductFeedback SET status = 'Đã duyệt' WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in approveFeedbackProduct: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    public List<FeedbackProduct> getApprovedFeedbackProduct(int productId) {
        List<FeedbackProduct> feedbackListProduct = new ArrayList<>();
        String query = "SELECT * FROM ProductFeedback WHERE product_id = ? AND status LIKE '%duy%t%' ORDER BY created_at DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    FeedbackProduct fp = new FeedbackProduct();
                    fp.setId(rs.getInt("id"));
                    fp.setProduct_id(rs.getInt("product_id"));
                    fp.setUser_id(rs.getInt("user_id"));
                    fp.setRating(rs.getInt("rating"));
                    fp.setComment(rs.getString("comment"));
                    fp.setImage_url(rs.getString("image_url")); 
                    fp.setCreated_at(rs.getTimestamp("created_at"));
                    fp.setStatus(rs.getString("status"));
                    feedbackListProduct.add(fp);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getApprovedFeedbackProduct: " + e.getMessage());
            e.printStackTrace();
        }
        return feedbackListProduct;
    }
    
    public FeedbackProduct getFeedbackById(int id) {
        String query = "SELECT * FROM ProductFeedback WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    FeedbackProduct fp = new FeedbackProduct();
                    fp.setId(rs.getInt("id"));
                    fp.setProduct_id(rs.getInt("product_id"));
                    fp.setUser_id(rs.getInt("user_id"));
                    fp.setRating(rs.getInt("rating"));
                    fp.setComment(rs.getString("comment"));
                    fp.setImage_url(rs.getString("image_url"));
                    fp.setCreated_at(rs.getTimestamp("created_at"));
                    fp.setStatus(rs.getString("status"));
                    return fp;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFeedbackById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
    
    public List<FeedbackProductWithUser> getFeedbackProductWithUserNameByProductId(int productId) {
        List<FeedbackProductWithUser> feedbackList = new ArrayList<>();
        String query = "SELECT pf.*, u.name as user_name FROM ProductFeedback pf JOIN Users u ON pf.user_id = u.user_id WHERE pf.product_id = ? ORDER BY pf.created_at DESC";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, productId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    FeedbackProductWithUser fp = new FeedbackProductWithUser();
                    fp.setId(rs.getInt("id"));
                    fp.setProduct_id(rs.getInt("product_id"));
                    fp.setUser_id(rs.getInt("user_id"));
                    fp.setRating(rs.getInt("rating"));
                    fp.setComment(rs.getString("comment"));
                    fp.setImage_url(rs.getString("image_url"));
                    fp.setCreated_at(rs.getTimestamp("created_at"));
                    fp.setStatus(rs.getString("status"));
                    fp.setUser_name(rs.getString("user_name"));
                    feedbackList.add(fp);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error in getFeedbackProductWithUserNameByProductId: " + e.getMessage());
            e.printStackTrace();
        }
        return feedbackList;
    }
    
    public boolean updateFeedbackProduct(int id, int user_id, int rating, String comment, String image_url) {
        StringBuilder query = new StringBuilder("UPDATE ProductFeedback SET rating = ?, comment = ?");
        if (image_url != null) {
            query.append(", image_url = ?");
        }
        query.append(" WHERE id = ? AND user_id = ?");
        try (PreparedStatement ps = connection.prepareStatement(query.toString())) {
            int idx = 1;
            ps.setInt(idx++, rating);
            ps.setString(idx++, comment);
            if (image_url != null) {
                ps.setString(idx++, image_url);
            }
            ps.setInt(idx++, id);
            ps.setInt(idx, user_id);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateFeedbackProduct: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean updateFeedbackProductStatus(int id, String status) {
        String query = "UPDATE ProductFeedback SET status = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateFeedbackProductStatus: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    public static void main(String[] args) {
        FeedbackProductDAO dao = new FeedbackProductDAO();
        List<FeedbackProduct> a = dao.getAllFeedbackProduct();
        for (FeedbackProduct feedbackProduct : a) {
            System.out.println(a.toString());
        }
    }
}
