package dao;

import dal.DBContext;
import entity.News;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class NewsDAO extends DBContext {

    public List<News> getLatestNews(int limit) {
        List<News> newsList = new ArrayList<>();
        String query = "SELECT id, title, content, created_at, updated_at, image_url, short_description, category, author, status FROM News ORDER BY created_at DESC OFFSET 0 ROWS FETCH NEXT ? ROWS ONLY";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
                        ps.setInt(1, limit);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCreatedAt(rs.getString("created_at"));
                news.setUpdatedAt(rs.getString("updated_at"));
                news.setImageUrl(rs.getString("image_url"));
                news.setShortDescription(rs.getString("short_description"));
                news.setCategory(rs.getString("category"));
                news.setAuthor(rs.getString("author"));
                news.setStatus(rs.getString("status"));
                newsList.add(news);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

    public News getNewsById(int newsId) {
        News news = null;
        String query = "SELECT id, title, content, created_at, updated_at, image_url, short_description, category, author, status FROM News WHERE id = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setInt(1, newsId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCreatedAt(rs.getString("created_at"));
                news.setUpdatedAt(rs.getString("updated_at"));
                news.setImageUrl(rs.getString("image_url"));
                news.setShortDescription(rs.getString("short_description"));
                news.setCategory(rs.getString("category"));
                news.setAuthor(rs.getString("author"));
                news.setStatus(rs.getString("status"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return news;
    }
    
    public boolean addNews(News news) {
        String query = "INSERT INTO News (title, content, created_at, updated_at, image_url, short_description, category, author, status) VALUES (?, ?, GETDATE(), GETDATE(), ?, ?, ?, ?, ?)";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getImageUrl());
            ps.setString(4, news.getShortDescription());
            ps.setString(5, news.getCategory());
            ps.setString(6, news.getAuthor());
            ps.setString(7, news.getStatus());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateNews(News news) {
        String query = "UPDATE News SET title = ?, content = ?, updated_at = GETDATE(), image_url = ?, short_description = ?, category = ?, author = ?, status = ? WHERE id = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            // Debug log
            System.out.println("Updating news with ID: " + news.getId());
            System.out.println("Title: " + news.getTitle());
            System.out.println("Content: " + news.getContent());
            System.out.println("ImageUrl: " + news.getImageUrl());
            System.out.println("ShortDesc: " + news.getShortDescription());
            System.out.println("Category: " + news.getCategory());
            System.out.println("Author: " + news.getAuthor());
            System.out.println("Status: " + news.getStatus());
            // Set parameters in correct order
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getImageUrl());
            ps.setString(4, news.getShortDescription());
            ps.setString(5, news.getCategory());
            ps.setString(6, news.getAuthor());
            ps.setString(7, news.getStatus());
            ps.setInt(8, news.getId());
            int rowsAffected = ps.executeUpdate();
            System.out.println("Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (Exception e) {
            System.out.println("Error updating news: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteNews(int newsId) {
        String query = "DELETE FROM News WHERE id = ?";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, newsId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<News> getAllNews() {
        List<News> newsList = new ArrayList<>();
        String query = "SELECT id, title, content, created_at, updated_at, image_url, short_description, category, author, status FROM News ORDER BY created_at DESC";
        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCreatedAt(rs.getString("created_at"));
                news.setUpdatedAt(rs.getString("updated_at"));
                news.setImageUrl(rs.getString("image_url"));
                news.setShortDescription(rs.getString("short_description"));
                news.setCategory(rs.getString("category"));
                news.setAuthor(rs.getString("author"));
                news.setStatus(rs.getString("status"));
                newsList.add(news);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

    public List<News> filterNews(String id, String title, String content, String createdFrom, String createdTo,
                                 String category, String author, String status) {
        List<News> newsList = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT id, title, content, created_at, updated_at, image_url, short_description, category, author, status FROM News WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (id != null && !id.isEmpty()) {
            query.append(" AND id = ?");
            params.add(Integer.parseInt(id));
        }
        if (title != null && !title.isEmpty()) {
            query.append(" AND title LIKE ?");
            params.add("%" + title + "%");
        }
        if (content != null && !content.isEmpty()) {
            query.append(" AND content LIKE ?");
            params.add("%" + content + "%");
        }
        if (createdFrom != null && !createdFrom.isEmpty()) {
            query.append(" AND created_at >= ?");
            params.add(createdFrom);
        }
        if (createdTo != null && !createdTo.isEmpty()) {
            query.append(" AND created_at <= ?");
            params.add(createdTo);
        }
        if (category != null && !category.isEmpty()) {
            query.append(" AND category LIKE ?");
            params.add("%" + category + "%");
        }
        if (author != null && !author.isEmpty()) {
            query.append(" AND author LIKE ?");
            params.add("%" + author + "%");
        }
        if (status != null && !status.isEmpty()) {
            query.append(" AND status = ?");
            params.add(status);
        }
        query.append(" ORDER BY created_at DESC");

        try (Connection conn = connection;
             PreparedStatement ps = conn.prepareStatement(query.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCreatedAt(rs.getString("created_at"));
                news.setUpdatedAt(rs.getString("updated_at"));
                news.setImageUrl(rs.getString("image_url"));
                news.setShortDescription(rs.getString("short_description"));
                news.setCategory(rs.getString("category"));
                news.setAuthor(rs.getString("author"));
                news.setStatus(rs.getString("status"));
                newsList.add(news);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

} 