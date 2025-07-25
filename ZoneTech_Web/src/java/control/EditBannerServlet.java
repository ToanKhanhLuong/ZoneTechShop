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

@WebServlet(name = "EditBannerServlet", urlPatterns = {"/edit-banner"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50) // 50MB
public class EditBannerServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "img/banner";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        BannerDAO dao = new BannerDAO();
        Banner banner = dao.getBannerById(id);
        if (banner == null) {
            response.sendRedirect("banner-management");
            return;
        }
        request.setAttribute("banner", banner);
        request.getRequestDispatcher("edit-banner.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        BannerDAO dao = new BannerDAO();
        Banner oldBanner = dao.getBannerById(id);
        if (oldBanner == null) {
            response.sendRedirect("banner-management");
            return;
        }
        String appPath = request.getServletContext().getRealPath("");
        String uploadPath = appPath + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String target_url = request.getParameter("target_url");
        String position = request.getParameter("position");
        boolean is_active = "on".equals(request.getParameter("is_active"));
        String startDateStr = request.getParameter("start_date").replace('T', ' ') + ":00";
        String endDateStr = request.getParameter("end_date").replace('T', ' ') + ":00";
        Timestamp start_date = Timestamp.valueOf(startDateStr);
        Timestamp end_date = Timestamp.valueOf(endDateStr);

        // Xử lý upload file ảnh (nếu có chọn mới thì thay, không thì giữ ảnh cũ)
        Part filePart = request.getPart("image_file");
        String image_url = oldBanner.getImage_url();
        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName() != null
                && !filePart.getSubmittedFileName().isEmpty()) {
            String fileName = System.currentTimeMillis() + "_" + extractFileName(filePart);
            String relativePath = UPLOAD_DIR + "/" + fileName;
            if (relativePath.startsWith("/")) {
                relativePath = relativePath.substring(1);
            }
            String absolutePath = uploadPath + File.separator + fileName;
            filePart.write(absolutePath);
            image_url = relativePath.replace("\\", "/");
        }

        Banner banner = new Banner();
        banner.setBanner_id(id);
        banner.setName(name);
        banner.setDescription(description);
        banner.setImage_url(image_url);
        banner.setTarget_url(target_url);
        banner.setPosition(position);
        banner.setIs_active(is_active);
        banner.setStart_date(start_date);
        banner.setEnd_date(end_date);

        boolean success = dao.updateBanner(banner);
        if (success) {
            request.getSession().setAttribute("successMessage", "Cập nhật banner thành công!");
            response.sendRedirect("banner-management");
        } else {
            request.setAttribute("errorMessage", "Cập nhật banner thất bại!");
            request.setAttribute("banner", banner);
            request.getRequestDispatcher("edit-banner.jsp").forward(request, response);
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
