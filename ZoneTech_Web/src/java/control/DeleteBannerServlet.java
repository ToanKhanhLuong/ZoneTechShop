package control;

import dao.BannerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "DeleteBannerServlet", urlPatterns = { "/delete-banner" })
public class DeleteBannerServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            BannerDAO dao = new BannerDAO();
            boolean success = dao.deleteBanner(id);
            if (success) {
                request.getSession().setAttribute("successMessage", "Xóa banner thành công!");
            } else {
                request.getSession().setAttribute("errorMessage", "Xóa banner thất bại!");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "Lỗi: " + e.getMessage());
        }
        response.sendRedirect("banner-management");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}