package control;

import dao.BannerDAO;
import entity.Banner;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "BannerManagementServlet", urlPatterns = {"/banner-management"})
public class BannerManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BannerDAO dao = new BannerDAO();
        List<Banner> banners = dao.getAllBanners();
        request.setAttribute("banners", banners);
        request.getRequestDispatcher("BannerManager.jsp").forward(request, response);
    }
}