package control;

import dao.NewsDAO;
import entity.News;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "NewsDetailServlet", urlPatterns = {"/newsdetail"})
public class NewsDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String newsIdStr = request.getParameter("newsId");
        try {
            int newsId = Integer.parseInt(newsIdStr);
            NewsDAO newsDAO = new NewsDAO();
            News news = newsDAO.getNewsById(newsId);
            request.setAttribute("news", news);
            request.getRequestDispatcher("NewsDetail.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("news", null);
            request.getRequestDispatcher("NewsDetail.jsp").forward(request, response);
        }
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
} 