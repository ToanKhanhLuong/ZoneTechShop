package control;

import dao.CategoryDAO;
import entity.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ManagerCategory", urlPatterns = {"/manager-category"})
public class ManagerCategory extends HttpServlet {
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Category editCategory = categoryDAO.getCategoryById(editId);
                request.setAttribute("editCategory", editCategory);
                // fall through to list
            case "list":
            default:
                List<Category> categories = categoryDAO.getAllCategories();
                request.setAttribute("categories", categories);
                request.getRequestDispatcher("ManagerCategory.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "add";
        String name = request.getParameter("name");
        String message = null;
        boolean result = false;
        switch (action) {
            case "add":
                result = categoryDAO.addCategory(new Category(0, name));
                message = result ? "Thêm danh mục thành công!" : "Thêm danh mục thất bại!";
                break;
            case "edit":
                int id = Integer.parseInt(request.getParameter("id"));
                result = categoryDAO.updateCategory(new Category(id, name));
                message = result ? "Cập nhật danh mục thành công!" : "Cập nhật danh mục thất bại!";
                break;
            case "delete":
                int delId = Integer.parseInt(request.getParameter("id"));
                result = categoryDAO.deleteCategory(delId);
                message = result ? "Xóa danh mục thành công!" : "Xóa danh mục thất bại!";
                break;
        }
        request.getSession().setAttribute(result ? "successMessage" : "errorMessage", message);
        response.sendRedirect("manager-category");
    }
} 