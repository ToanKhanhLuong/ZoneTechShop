package control;

import dao.CategoryDAO;
import dao.NewsDAO;
import entity.News;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AddNewsServlet", urlPatterns = {"/add-news"})
public class AddNewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        CategoryDAO categoryDAO = new CategoryDAO();
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.getRequestDispatcher("AddNews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String title = getParameter(request, "title");
        String content = getParameter(request, "content");
        String imageUrl = getParameter(request, "imageUrl");
        String shortDescription = getParameter(request, "shortDescription");
        String category = getParameter(request, "category");
        String author = getParameter(request, "author");
        String status = getParameter(request, "status");

        // Kiểm tra dữ liệu đầu vào
        if (title == null || title.isEmpty() || content == null || content.isEmpty()) {
            request.setAttribute("errorMessage", "Title and Content must not be empty.");
            doGet(request, response);
            return;
        }

        try {
            News news = new News();
            news.setTitle(title);
            news.setContent(content);
            news.setImageUrl(imageUrl);
            news.setShortDescription(shortDescription);
            news.setCategory(category);
            news.setAuthor(author);
            news.setStatus(status);

            NewsDAO newsDAO = new NewsDAO();
            boolean success = newsDAO.addNews(news);

            if (success) {
                request.getSession().setAttribute("successMessage", "News added successfully!");
                response.sendRedirect("manager-news");
            } else {
                request.setAttribute("errorMessage", "Failed to add news. Please check your input or contact admin.");
                doGet(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            doGet(request, response);
        }
    }

    private String getParameter(HttpServletRequest request, String paramName) {
        String value = request.getParameter(paramName);
        return value != null ? value.trim() : "";
    }
}
