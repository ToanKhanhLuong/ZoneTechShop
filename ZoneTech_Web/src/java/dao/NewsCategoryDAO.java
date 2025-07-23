package dao;

import dal.DBContext;
import entity.NewsCategory;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class NewsCategoryDAO extends DBContext {

    public List<NewsCategory> getAllCategories() {
        List<NewsCategory> categories = new ArrayList<>();
        String query = "SELECT newsCategoryID, categoryName, description, image FROM NewsCategory ORDER BY categoryName";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                NewsCategory category = new NewsCategory(
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("image")
                );
                categories.add(category);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return categories;
    }

    public NewsCategory getCategoryById(int categoryId) {
        NewsCategory category = null;
        String query = "SELECT newsCategoryID, categoryName, description, image FROM NewsCategory WHERE newsCategoryID = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                category = new NewsCategory(
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("image")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return category;
    }

    public boolean addCategory(NewsCategory category) {
        String query = "INSERT INTO NewsCategory (categoryName, description, image) VALUES (?, ?, ?)";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, category.getCategoryName());
            ps.setString(2, category.getDescription());
            ps.setString(3, category.getImage());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateCategory(NewsCategory category) {
        String query = "UPDATE NewsCategory SET categoryName = ?, description = ?, image = ? WHERE newsCategoryID = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, category.getCategoryName());
            ps.setString(2, category.getDescription());
            ps.setString(3, category.getImage());
            ps.setInt(4, category.getNewsCategoryID());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCategory(int categoryId) {
        String query = "DELETE FROM NewsCategory WHERE newsCategoryID = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, categoryId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
} 