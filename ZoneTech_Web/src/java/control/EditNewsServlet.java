package control;

import dao.NewsDAO;
import entity.News;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.net.URL;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

@WebServlet(name = "EditNewsServlet", urlPatterns = {"/edit-news"})
@MultipartConfig
public class EditNewsServlet extends HttpServlet {
    
    private boolean isValidImageUrl(String imageUrl) {
        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            return true; // Allow empty URL
        }
        try {
            new URL(imageUrl).toURI();
            return imageUrl.toLowerCase().matches(".*\\.(jpg|jpeg|png|gif|bmp|webp)$");
        } catch (Exception e) {
            return false;
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            NewsDAO newsDAO = new NewsDAO();
            News news = newsDAO.getNewsById(id);
            if (news != null) {
                request.setAttribute("news", news);
                request.getRequestDispatcher("EditNews.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "News not found.");
                request.getRequestDispatcher("EditNews.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println("Error in doGet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("errorMessage", "Invalid News ID.");
            request.getRequestDispatcher("EditNews.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String shortDescription = request.getParameter("shortDescription");
        String category = request.getParameter("category");
        String author = request.getParameter("author");
        String status = request.getParameter("status");
        String oldImageUrl = request.getParameter("oldImageUrl");
        String imageUrl = oldImageUrl != null ? oldImageUrl : "";
        
        // Debug log
        System.out.println("Received POST request:");
        System.out.println("ID: " + idStr);
        System.out.println("Title: " + title);
        System.out.println("Content: " + content);
        System.out.println("ShortDesc: " + shortDescription);
        System.out.println("Category: " + category);
        System.out.println("Author: " + author);
        System.out.println("Status: " + status);
        
        try {
            // Validate required fields
            if (title == null || title.trim().isEmpty()) {
                throw new Exception("Title is required");
            }
            if (content == null || content.trim().isEmpty()) {
                throw new Exception("Content is required");
            }
            
            // Handle file upload
            Part filePart = request.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir = getServletContext().getRealPath("/img/news");
                Files.createDirectories(Paths.get(uploadDir));
                String filePath = uploadDir + java.io.File.separator + fileName;
                Files.copy(filePart.getInputStream(), Paths.get(filePath), StandardCopyOption.REPLACE_EXISTING);
                imageUrl = request.getContextPath() + "/img/news/" + fileName;
            }
            
            int id = Integer.parseInt(idStr);
            NewsDAO newsDAO = new NewsDAO();
            
            // Create new News object with updated values
            News news = new News();
            news.setId(id);
            news.setTitle(title.trim());
            news.setContent(content.trim());
            news.setImageUrl(imageUrl);
            news.setShortDescription(shortDescription != null ? shortDescription.trim() : "");
            news.setCategory(category != null ? category.trim() : "");
            news.setAuthor(author != null ? author.trim() : "");
            news.setStatus(status != null ? status.trim() : "");
            
            boolean updated = newsDAO.updateNews(news);
            if (updated) {
                request.getSession().setAttribute("successMessage", "Cập nhật tin tức thành công!");
                response.sendRedirect("manager-news");
            } else {
                request.setAttribute("errorMessage", "Failed to update news. Please try again.");
                request.setAttribute("news", news);
                request.getRequestDispatcher("EditNews.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            System.out.println("Invalid ID format: " + e.getMessage());
            request.setAttribute("errorMessage", "Invalid News ID format.");
            request.getRequestDispatcher("EditNews.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in doPost: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("EditNews.jsp").forward(request, response);
        }
    }
} 