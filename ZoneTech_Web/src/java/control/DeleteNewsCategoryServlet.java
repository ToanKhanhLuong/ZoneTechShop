package control;

import dao.NewsCategoryDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "DeleteNewsCategoryServlet", urlPatterns = {"/delete-news-category"})
public class DeleteNewsCategoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                NewsCategoryDAO dao = new NewsCategoryDAO();
                dao.deleteCategory(id);
            } catch (NumberFormatException e) {
                // Có thể log lỗi nếu cần
            }
        }
        response.sendRedirect("category-list");
    }
} 