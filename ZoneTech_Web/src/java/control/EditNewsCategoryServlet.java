package control;

import dao.NewsCategoryDAO;
import entity.NewsCategory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet(name = "EditNewsCategoryServlet", urlPatterns = {"/edit-news-category"})
@MultipartConfig(maxFileSize = 1024 * 1024 * 5)
public class EditNewsCategoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        if (id != null) {
            NewsCategoryDAO dao = new NewsCategoryDAO();
            NewsCategory category = dao.getCategoryById(Integer.parseInt(id));
            request.setAttribute("category", category);
            request.getRequestDispatcher("EditNewsCategory.jsp").forward(request, response);
        } else {
            response.sendRedirect("category-list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String oldImage = request.getParameter("oldImage");
        Part imagePart = request.getPart("image");
        String imagePath = oldImage;

        // Xử lý upload ảnh mới nếu có
        if (imagePart != null && imagePart.getSize() > 0 && imagePart.getSubmittedFileName() != null && !imagePart.getSubmittedFileName().isEmpty()) {
            String uploadPath = getServletContext().getRealPath("/uploads/category");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            String fileName = System.currentTimeMillis() + "_" + imagePart.getSubmittedFileName();
            imagePart.write(uploadPath + File.separator + fileName);
            imagePath = "uploads/category/" + fileName;
        }

        NewsCategoryDAO dao = new NewsCategoryDAO();
        NewsCategory category = new NewsCategory(Integer.parseInt(id), name, description, imagePath);
        dao.updateCategory(category);
        request.getSession().setAttribute("successMessage", "Cập nhật danh mục thành công!");
        response.sendRedirect("category-list");
    }
} 