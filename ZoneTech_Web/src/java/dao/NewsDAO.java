package dao;

import dal.DBContext;
import entity.News;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.sql.Date;

public class NewsDAO extends DBContext {

    public List<News> getLatestNews(int limit) {
        List<News> newsList = new ArrayList<>();
        String query = "SELECT TOP " + limit + " n.newsID, n.title, n.content, n.image, n.createdAt, n.updatedAt, n.author_id, n.status, n.newsCategoryID, nc.categoryName, nc.description, nc.image AS categoryImage FROM News n LEFT JOIN NewsCategory nc ON n.newsCategoryID = nc.newsCategoryID WHERE n.status = 1 ORDER BY n.createdAt DESC";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News(
                    rs.getInt("newsID"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("image"), // News image
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getInt("author_id"),
                    rs.getInt("status"),
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("categoryImage") // NewsCategory image
                );
                newsList.add(news);
            }
            // DEBUG: In ra số lượng và tiêu đề tin mới nhất
            System.out.println("DEBUG getLatestNews: số lượng tin = " + newsList.size());
            for (News n : newsList) {
                System.out.println("Tin: " + n.getTitle());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

    public News getNewsById(int newsId) {
        News news = null;
        String query = "SELECT n.newsID, n.title, n.content, n.image, n.createdAt, n.updatedAt, n.author_id, n.status, n.newsCategoryID, nc.categoryName, nc.description, nc.image AS categoryImage FROM News n LEFT JOIN NewsCategory nc ON n.newsCategoryID = nc.newsCategoryID WHERE n.newsID = ?";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
            System.out.println("[DEBUG] getNewsById - newsId param: " + newsId);
            ps.setInt(1, newsId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                news = new News(
                    rs.getInt("newsID"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("image"), // News image
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getInt("author_id"),
                    rs.getInt("status"),
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("categoryImage") // NewsCategory image
                );
                System.out.println("[DEBUG] getNewsById - FOUND: newsID=" + news.getNewsID() + ", title=" + news.getTitle() + ", image=" + news.getImage());
            } else {
                System.out.println("[DEBUG] getNewsById - NOT FOUND for newsId=" + newsId);
            }
        } catch (Exception e) {
            System.out.println("[DEBUG] getNewsById - Exception: " + e.getMessage());
            e.printStackTrace();
        }
        return news;
    }
    
    public boolean addNews(News news) {
        String query = "INSERT INTO News (title, content, image, createdAt, updatedAt, author_id, status, newsCategoryID) VALUES (?, ?, ?, GETDATE(), GETDATE(), ?, ?, ?)";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getImage());
            ps.setInt(4, news.getAuthorID());
            ps.setInt(5, news.getStatus());
            ps.setInt(6, news.getNewsCategoryID());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateNews(News news) {
        String query = "UPDATE News SET title = ?, content = ?, image = ?, updatedAt = GETDATE(), author_id = ?, status = ?, newsCategoryID = ? WHERE newsID = ?";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
            // Debug log
            System.out.println("Updating news with ID: " + news.getNewsID());
            System.out.println("Title: " + news.getTitle());
            System.out.println("Content: " + news.getContent());
            System.out.println("Image: " + news.getImage());
            System.out.println("AuthorID: " + news.getAuthorID());
            System.out.println("Status: " + news.getStatus());
            System.out.println("CategoryID: " + news.getNewsCategoryID());
            // Set parameters in correct order
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getImage());
            ps.setInt(4, news.getAuthorID());
            ps.setInt(5, news.getStatus());
            ps.setInt(6, news.getNewsCategoryID());
            ps.setInt(7, news.getNewsID());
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
        String query = "DELETE FROM News WHERE newsID = ?";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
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
        String query = "SELECT n.newsID, n.title, n.content, n.image, n.createdAt, n.updatedAt, n.author_id, n.status, n.newsCategoryID, nc.categoryName, nc.description, nc.image AS categoryImage FROM News n LEFT JOIN NewsCategory nc ON n.newsCategoryID = nc.newsCategoryID ORDER BY n.createdAt DESC";
        try (
             PreparedStatement ps = connection.prepareStatement(query)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News(
                    rs.getInt("newsID"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("image"), // News image
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getInt("author_id"),
                    rs.getInt("status"),
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("categoryImage") // NewsCategory image
                );
                newsList.add(news);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

    public List<News> filterNews(String id, String title, String content, String createdFrom, String createdTo,
                                 List<String> categoryIDs, String author, String status) {
        List<News> newsList = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT n.newsID, n.title, n.content, n.image, n.createdAt, n.updatedAt, n.author_id, n.status, n.newsCategoryID, nc.categoryName, nc.description, nc.image AS categoryImage FROM News n LEFT JOIN NewsCategory nc ON n.newsCategoryID = nc.newsCategoryID WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (id != null && !id.isEmpty()) {
            query.append(" AND n.newsID = ?");
            params.add(Integer.parseInt(id));
        }
        if (title != null && !title.isEmpty()) {
            query.append(" AND n.title LIKE ?");
            params.add("%" + title + "%");
        }
        if (content != null && !content.isEmpty()) {
            query.append(" AND n.content LIKE ?");
            params.add("%" + content + "%");
        }
        if (createdFrom != null && !createdFrom.isEmpty()) {
            query.append(" AND n.createdAt >= ?");
            params.add(Date.valueOf(createdFrom));
        }
        if (createdTo != null && !createdTo.isEmpty()) {
            query.append(" AND n.createdAt <= ?");
            params.add(Date.valueOf(createdTo));
        }
        // Lọc theo nhiều categoryID
        if (categoryIDs != null && !categoryIDs.isEmpty()) {
            query.append(" AND n.newsCategoryID IN (");
            for (int i = 0; i < categoryIDs.size(); i++) {
                query.append("?");
                if (i < categoryIDs.size() - 1) query.append(",");
                params.add(Integer.parseInt(categoryIDs.get(i)));
            }
            query.append(")");
        }
        if (author != null && !author.isEmpty()) {
            query.append(" AND n.author_id = ?");
            params.add(Integer.parseInt(author));
        }
        if (status != null && !status.isEmpty()) {
            query.append(" AND n.status = ?");
            params.add(Integer.parseInt(status));
        }
        query.append(" ORDER BY n.createdAt DESC");

        try (
             PreparedStatement ps = connection.prepareStatement(query.toString())) {
            int paramIndex = 1;
            for (Object param : params) {
                ps.setObject(paramIndex++, param);
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                News news = new News(
                    rs.getInt("newsID"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getString("image"),
                    rs.getDate("createdAt"),
                    rs.getDate("updatedAt"),
                    rs.getInt("author_id"),
                    rs.getInt("status"),
                    rs.getInt("newsCategoryID"),
                    rs.getString("categoryName"),
                    rs.getString("description"),
                    rs.getString("categoryImage")
                );
                newsList.add(news);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return newsList;
    }

} 