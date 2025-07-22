package control;

import dao.NewsDAO;
import entity.News;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ManagerNewsServlet", urlPatterns = {"/manager-news"})
public class ManagerNewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        NewsDAO newsDAO = new NewsDAO();

        // Lấy tham số lọc từ request
        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String createdFrom = request.getParameter("createdFrom");
        String createdTo = request.getParameter("createdTo");
        String category = request.getParameter("category");
        String author = request.getParameter("author");
        String status = request.getParameter("status");

        // Lấy danh sách tin tức
        List<News> listNews;
        if (id != null || title != null || content != null || createdFrom != null || createdTo != null || category != null || author != null || status != null) {
            listNews = newsDAO.filterNews(id, title, content, createdFrom, createdTo, category, author, status);
        } else {
            listNews = newsDAO.getAllNews();
        }

        request.setAttribute("listNews", listNews);
        request.getRequestDispatcher("ManagerNews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
} 