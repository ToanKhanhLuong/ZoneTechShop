package control;

import dao.BannerDAO;
import entity.Banner;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(name = "AddBannerServlet", urlPatterns = { "/add-banner" })
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50) // 50MB
public class AddBannerServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "img/banner";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add-banner.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        // Lấy đường dẫn upload thực tế
        String appPath = request.getServletContext().getRealPath("");
        String uploadPath = appPath + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists())
            uploadDir.mkdirs();

        // Lấy các trường từ form
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String position = request.getParameter("position");
        boolean is_active = "on".equals(request.getParameter("is_active"));
        String startDateStr = request.getParameter("start_date").replace('T', ' ') + ":00";
        String endDateStr = request.getParameter("end_date").replace('T', ' ') + ":00";
        Timestamp start_date = Timestamp.valueOf(startDateStr);
        Timestamp end_date = Timestamp.valueOf(endDateStr);

        // Lấy lựa chọn ảnh
        String imageOption = request.getParameter("imageOption");
        String image_url = null;

        if ("upload".equals(imageOption)) {
            Part filePart = request.getPart("image_file");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + extractFileName(filePart);
                String relativePath = UPLOAD_DIR + "/" + fileName;
                if (relativePath.startsWith("/")) {
                    relativePath = relativePath.substring(1);
                }
                String absolutePath = uploadPath + File.separator + fileName;
                filePart.write(absolutePath);
                image_url = relativePath.replace("\\", "/");
            }
        } else if ("url".equals(imageOption)) {
            image_url = request.getParameter("image_url");
        }
        if (image_url == null || image_url.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng chọn ảnh hoặc nhập link ảnh!");
            request.getRequestDispatcher("add-banner.jsp").forward(request, response);
            return;
        }

        // Tạo banner và lưu DB
        Banner banner = new Banner();
        banner.setName(name);
        banner.setImage_url(image_url);
        banner.setDescription(description);
        banner.setPosition(position);
        banner.setIs_active(is_active);
        banner.setStart_date(start_date);
        banner.setEnd_date(end_date);

        BannerDAO dao = new BannerDAO();
        boolean success = dao.addBanner(banner);
        if (success) {
            request.getSession().setAttribute("successMessage", "Thêm banner thành công!");
            response.sendRedirect("banner-management");
        } else {
            request.setAttribute("errorMessage", "Thêm banner thất bại!");
            request.getRequestDispatcher("add-banner.jsp").forward(request, response);
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf('=') + 2, s.length() - 1);
            }
        }
        return "";
    }
}