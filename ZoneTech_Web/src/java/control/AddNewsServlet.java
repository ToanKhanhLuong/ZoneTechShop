package control;

import dao.NewsCategoryDAO;
import dao.NewsDAO;
import entity.News;
import java.io.IOException;
import java.io.File;
import java.nio.file.Paths;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import entity.account;

@WebServlet(name = "AddNewsServlet", urlPatterns = {"/add-news"})
@MultipartConfig
public class AddNewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        NewsCategoryDAO categoryDAO = new NewsCategoryDAO();
        request.setAttribute("categories", categoryDAO.getAllCategories());
        request.getRequestDispatcher("AddNews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");

        String title = getValueFromPart(request.getPart("title"));
        String content = getValueFromPart(request.getPart("content"));
        String authorIDStr = getValueFromPart(request.getPart("authorID"));
        String statusStr = getValueFromPart(request.getPart("status"));
        String newsCategoryIDStr = getValueFromPart(request.getPart("newsCategoryID"));

        // Xử lý file ảnh
        Part imagePart = request.getPart("imageFile");
        String imageFileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
        String imagePath = null;
        if (imageFileName != null && !imageFileName.isEmpty()) {
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator + "news";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            String filePath = uploadPath + File.separator + imageFileName;
            imagePart.write(filePath);
            imagePath = "uploads/news/" + imageFileName;
        }

        // Kiểm tra dữ liệu đầu vào
        if (title == null || title.isEmpty() || content == null || content.isEmpty()) {
            request.setAttribute("errorMessage", "Title and Content must not be empty.");
            doGet(request, response);
            return;
        }

        try {
            int authorID = authorIDStr != null && !authorIDStr.isEmpty() ? Integer.parseInt(authorIDStr) : 1;
            int status = statusStr != null && !statusStr.isEmpty() ? Integer.parseInt(statusStr) : 1;
            int newsCategoryID = newsCategoryIDStr != null && !newsCategoryIDStr.isEmpty() ? Integer.parseInt(newsCategoryIDStr) : 1;

            News news = new News(title, content, imagePath, status, newsCategoryID);
            news.setAuthorID(authorID);

            NewsDAO newsDAO = new NewsDAO();
            boolean success = newsDAO.addNews(news);

            if (success) {
                request.getSession().setAttribute("successMessage", "News added successfully!");
                response.sendRedirect("manager-news");
            } else {
                request.setAttribute("errorMessage", "Failed to add news. Please check your input or contact admin.");
                doGet(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid number format for ID fields.");
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            doGet(request, response);
        }
    }

    private String getValueFromPart(Part part) throws IOException {
        if (part == null) return "";
        byte[] bytes = part.getInputStream().readAllBytes();
        return new String(bytes, "UTF-8").trim();
    }
}
