package control;

import dao.NewsDAO;
import dao.NewsCategoryDAO;
import entity.News;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ViewNewsServlet", urlPatterns = {"/view-news"})
public class ViewNewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int newsId = Integer.parseInt(request.getParameter("id"));
            NewsDAO newsDAO = new NewsDAO();
            News news = newsDAO.getNewsById(newsId);

            // Lấy danh mục tin tức
            NewsCategoryDAO newsCategoryDAO = new NewsCategoryDAO();
            java.util.List<entity.NewsCategory> categories = newsCategoryDAO.getAllCategories();
            request.setAttribute("categories", categories);

            // Lấy tin tức mới nhất (5 tin)
            java.util.List<entity.News> latestNews = newsDAO.getLatestNews(5);
            request.setAttribute("latestNews", latestNews);

            if (news != null) {
                request.setAttribute("news", news);
                request.getRequestDispatcher("NewsDetail.jsp").forward(request, response);
            } else {
                request.getSession().setAttribute("errorMessage", "News not found.");
                response.sendRedirect("manager-news");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid News ID.");
            response.sendRedirect("manager-news");
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            response.sendRedirect("manager-news");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
} 