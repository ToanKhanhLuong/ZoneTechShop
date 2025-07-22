package control;

import dao.BannerDAO;
import entity.Banner;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "HomePageBannerServlet", urlPatterns = { "/home" })
public class HomePageBannerServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BannerDAO dao = new BannerDAO();
        java.util.List<Banner> allBanners = dao.getAllBanners();
        Banner banner1 = null, banner2 = null, banner3 = null, banner4 = null;
        java.sql.Timestamp now = new java.sql.Timestamp(System.currentTimeMillis());
        for (Banner b : allBanners) {
            if (!b.isIs_active()) continue;
            if (b.getStart_date() != null && b.getStart_date().after(now)) continue;
            if (b.getEnd_date() != null && b.getEnd_date().before(now)) continue;
            int pos = 0;
            try { pos = Integer.parseInt(b.getPosition()); } catch (Exception e) { continue; }
            if (pos == 1 && banner1 == null) banner1 = b;
            else if (pos == 2 && banner2 == null) banner2 = b;
            else if (pos == 3 && banner3 == null) banner3 = b;
            else if (pos == 4 && banner4 == null) banner4 = b;
        }
        request.setAttribute("banner1", banner1);
        request.setAttribute("banner2", banner2);
        request.setAttribute("banner3", banner3);
        request.setAttribute("banner4", banner4);
        request.getRequestDispatcher("HomePage.jsp").forward(request, response);
    }
}