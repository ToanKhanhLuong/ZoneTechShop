package control;

import dao.NewsCategoryDAO;
import entity.NewsCategory;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "CategoryListServlet", urlPatterns = {"/category-list"})
public class CategoryListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        NewsCategoryDAO dao = new NewsCategoryDAO();
        List<NewsCategory> categories = dao.getAllCategories();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("CategoryList.jsp").forward(request, response);
    }
} 