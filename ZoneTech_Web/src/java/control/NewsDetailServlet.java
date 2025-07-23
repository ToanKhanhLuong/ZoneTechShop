package control;

import dao.NewsDAO;
import dao.NewsCategoryDAO;
import entity.News;
import entity.NewsCategory;
import java.io.IOException;
import java.util.List;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Arrays;

@WebServlet(name = "NewsDetailServlet", urlPatterns = {"/newsdetail"})
public class NewsDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Lấy tham số filter từ request (giống NewsListServlet)
        String title = request.getParameter("title");
        String createdFrom = request.getParameter("createdFrom");
        String createdTo = request.getParameter("createdTo");
        String[] selectedCategoryIDs = request.getParameterValues("categoryID");
        List<String> selectedCategories = selectedCategoryIDs != null ? java.util.Arrays.asList(selectedCategoryIDs) : new java.util.ArrayList<>();

        NewsDAO newsDAO = new NewsDAO();
        NewsCategoryDAO categoryDAO = new NewsCategoryDAO();
        List<News> listNews = newsDAO.filterNews(null, title, null, createdFrom, createdTo, selectedCategories, null, "1");
        List<NewsCategory> categories = categoryDAO.getAllCategories();

        request.setAttribute("listNews", listNews);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategories", selectedCategories);

        String newsIdStr = request.getParameter("newsId");
        if (newsIdStr != null && !newsIdStr.isEmpty()) {
            try {
                int newsId = Integer.parseInt(newsIdStr);
                News news = newsDAO.getNewsById(newsId);
                if (news != null) {
                    request.setAttribute("news", news);
                } else {
                    request.setAttribute("news", null);
                    request.setAttribute("errorMessage", "News not found or an error occurred.");
                }
            } catch (Exception e) {
                request.setAttribute("news", null);
                request.setAttribute("errorMessage", "News not found or an error occurred.");
            }
            request.getRequestDispatcher("NewsDetail.jsp").forward(request, response);
        } else {
            // Nếu không có newsId, không truyền news mẫu, chỉ render listNews
            request.getRequestDispatcher("newslist.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    
}
