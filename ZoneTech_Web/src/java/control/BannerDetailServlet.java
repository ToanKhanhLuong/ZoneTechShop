package control;

import dao.BannerDAO;
import dao.ProductDAO;
import entity.Banner;
import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/banner-detail")
public class BannerDetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bannerIdStr = request.getParameter("banner_id");
        if (bannerIdStr == null) {
            response.sendRedirect("error.jsp");
            return;
        }
        int bannerId = Integer.parseInt(bannerIdStr);
        BannerDAO bannerDAO = new BannerDAO();
        ProductDAO productDAO = new ProductDAO();
        Banner banner = bannerDAO.getBannerById(bannerId);
        List<Product> bannerProducts = productDAO.getProductsByBannerId(bannerId);
        request.setAttribute("banner", banner);
        request.setAttribute("bannerProducts", bannerProducts);
        request.getRequestDispatcher("banner-detail.jsp").forward(request, response);
    }
}