package control;

import dao.NewsCategoryDAO;
import entity.NewsCategory;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.File;
import java.nio.file.Paths;

@WebServlet(name = "AddNewsCategoryServlet", urlPatterns = {"/add-news-category"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 5,   // 5MB
    maxRequestSize = 1024 * 1024 * 10 // 10MB
)
public class AddNewsCategoryServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("AddNewsCategory.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String categoryName = request.getParameter("categoryName");
        String description = request.getParameter("description");

        // Xử lý file upload
        Part filePart = request.getPart("imageFile");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + "category";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();
        String filePath = uploadPath + File.separator + fileName;
        if (fileName != null && !fileName.isEmpty()) {
            filePart.write(filePath);
        }
        // Đường dẫn lưu vào DB (tương đối)
        String imagePath = (fileName != null && !fileName.isEmpty()) ? ("uploads/category/" + fileName) : null;

        NewsCategory category = new NewsCategory();
        category.setCategoryName(categoryName);
        category.setDescription(description);
        category.setImage(imagePath);

        NewsCategoryDAO dao = new NewsCategoryDAO();
        boolean success = dao.addCategory(category);

        if (success) {
            request.getSession().setAttribute("successMessage", "Thêm danh mục thành công!");
            response.sendRedirect("category-list");
        } else {
            request.setAttribute("errorMessage", "Thêm danh mục thất bại!");
            request.getRequestDispatcher("AddNewsCategory.jsp").forward(request, response);
        }
    }
} 