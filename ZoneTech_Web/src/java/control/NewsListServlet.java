package control;

import dao.NewsDAO;
import dao.NewsCategoryDAO;
import entity.News;
import entity.NewsCategory;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@WebServlet(name = "NewsListServlet", urlPatterns = {"/news-list"})
public class NewsListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        // Lấy tham số filter từ request
        String title = request.getParameter("title");
        String createdFrom = request.getParameter("createdFrom");
        String createdTo = request.getParameter("createdTo");
        String[] selectedCategoryIDs = request.getParameterValues("categoryID");
        List<String> selectedCategories = selectedCategoryIDs != null ? Arrays.asList(selectedCategoryIDs) : new ArrayList<>();

        System.out.println("[DEBUG] selectedCategories: " + selectedCategories);

        // Lấy dữ liệu từ DAO
        NewsDAO newsDAO = new NewsDAO();
        NewsCategoryDAO categoryDAO = new NewsCategoryDAO();
        List<News> listNews = newsDAO.filterNews(null, title, null, createdFrom, createdTo, selectedCategories, null, "1");
        System.out.println("[DEBUG] listNews.size(): " + listNews.size());
        List<NewsCategory> categories = categoryDAO.getAllCategories();

        // PHÂN TRANG
        int pageSize = 6;
        int currentPage = 1;
        String pageParam = request.getParameter("page");
        if (pageParam != null) {
            try {
                currentPage = Integer.parseInt(pageParam);
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }
        int totalNews = listNews.size();
        int totalPages = (int) Math.ceil((double) totalNews / pageSize);
        int fromIndex = (currentPage - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalNews);
        List<News> paginatedNews = new ArrayList<>();
        if (fromIndex < totalNews) {
            paginatedNews = listNews.subList(fromIndex, toIndex);
        }

        // Đặt attribute cho JSP
        request.setAttribute("listNews", paginatedNews);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategories", selectedCategories);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);

        // Forward sang JSP
        request.getRequestDispatcher("newslist.jsp").forward(request, response);
    }

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}