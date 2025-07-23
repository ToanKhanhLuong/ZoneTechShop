package control;

import dao.NewsCategoryDAO;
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
import entity.account;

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
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            NewsDAO newsDAO = new NewsDAO();
            News news = newsDAO.getNewsById(id);
            if (news != null) {
                // Load categories for dropdown
                NewsCategoryDAO categoryDAO = new NewsCategoryDAO();
                request.setAttribute("categories", categoryDAO.getAllCategories());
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
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String authorIDStr = request.getParameter("authorID");
        String statusStr = request.getParameter("status");
        String newsCategoryIDStr = request.getParameter("newsCategoryID");
        String oldImage = request.getParameter("oldImage");
        String image = oldImage != null ? oldImage : "";
        
        // Debug log
        System.out.println("Received POST request:");
        System.out.println("ID: " + idStr);
        System.out.println("Title: " + title);
        System.out.println("Content: " + content);
        System.out.println("AuthorID: " + authorIDStr);
        System.out.println("Status: " + statusStr);
        System.out.println("CategoryID: " + newsCategoryIDStr);
        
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
                image = request.getContextPath() + "/img/news/" + fileName;
            }
            
            // Parse các giá trị số
            int id = Integer.parseInt(idStr);
            int authorID = authorIDStr != null && !authorIDStr.isEmpty() ? Integer.parseInt(authorIDStr) : 1;
            int status = statusStr != null && !statusStr.isEmpty() ? Integer.parseInt(statusStr) : 1;
            int newsCategoryID = newsCategoryIDStr != null && !newsCategoryIDStr.isEmpty() ? Integer.parseInt(newsCategoryIDStr) : 1;
            
            NewsDAO newsDAO = new NewsDAO();
            
            // Create new News object with updated values
            News news = new News(id, title.trim(), content.trim(), image, status, newsCategoryID);
            news.setAuthorID(authorID);
            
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
            request.setAttribute("errorMessage", "Invalid News ID format or number format for ID fields.");
            request.getRequestDispatcher("EditNews.jsp").forward(request, response);
        } catch (Exception e) {
            System.out.println("Error in doPost: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("EditNews.jsp").forward(request, response);
        }
    }
} 