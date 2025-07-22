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
        Banner banner1 = dao.getBannerByPosition(1);
        Banner banner2 = dao.getBannerByPosition(2);
        Banner banner3 = dao.getBannerByPosition(3);
        Banner banner4 = dao.getBannerByPosition(4);
        request.setAttribute("banner1", banner1);
        request.setAttribute("banner2", banner2);
        request.setAttribute("banner3", banner3);
        request.setAttribute("banner4", banner4);
        request.getRequestDispatcher("HomePage.jsp").forward(request, response);
    }
}