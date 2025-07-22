package dao;

import entity.ProductReviewArticle;
import dal.DBContext;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.sql.SQLException;

public class ProductReviewArticleDAO extends DBContext {
    public List<ProductReviewArticle> getByProductId(int productId) {
        List<ProductReviewArticle> list = new ArrayList<>();
        String sql = "SELECT r.*, u.name AS authorName FROM ProductReviewArticle r " +
                     "JOIN Users u ON r.user_id = u.user_id " +
                     "WHERE r.product_id = ? AND r.published = 1 ORDER BY r.created_at DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProductReviewArticle review = new ProductReviewArticle();
                review.setReview_id(rs.getInt("review_id"));
                review.setProduct_id(rs.getInt("product_id"));
                review.setUser_id(rs.getInt("user_id"));
                review.setTitle(rs.getString("title"));
                review.setSummary(rs.getString("summary"));
                review.setContent(rs.getString("content"));
                review.setImage_url(rs.getString("image_url"));
                review.setCreated_at(rs.getTimestamp("created_at"));
                review.setReview_type(rs.getString("review_type"));
                review.setAuthorName(rs.getString("authorName"));
                list.add(review);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
} 