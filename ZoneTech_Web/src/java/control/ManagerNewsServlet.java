package control;

import dao.NewsDAO;
import dao.NewsCategoryDAO;
import entity.News;
import entity.NewsCategory;
import entity.account;
import java.io.IOException;
import java.util.List;
import java.util.Arrays;
import java.util.ArrayList;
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
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        NewsDAO newsDAO = new NewsDAO();
        NewsCategoryDAO newsCategoryDAO = new NewsCategoryDAO();
                
        // Lấy tham số lọc từ request
        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String createdFrom = request.getParameter("createdFrom");
        String createdTo = request.getParameter("createdTo");
        String[] selectedCategoryIDs = request.getParameterValues("categoryID");
        List<String> selectedCategories = selectedCategoryIDs != null ? Arrays.asList(selectedCategoryIDs) : new ArrayList<>();
        String author = request.getParameter("author");
        String status = request.getParameter("status");

        // Lấy danh sách tin tức
        List<News> listNews;
        if (id != null || title != null || content != null || createdFrom != null || createdTo != null || !selectedCategories.isEmpty() || author != null || status != null) {
            listNews = newsDAO.filterNews(id, title, content, createdFrom, createdTo, selectedCategories, author, status);
        } else {
            listNews = newsDAO.getAllNews();
        }

        // PHÂN TRANG
        int pageSize = 4;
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

        // Lấy danh sách danh mục
        List<NewsCategory> categories = newsCategoryDAO.getAllCategories();
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategories", selectedCategories);
        request.setAttribute("listNews", paginatedNews);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.getRequestDispatcher("ManagerNews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        doGet(request, response);
    }
} 