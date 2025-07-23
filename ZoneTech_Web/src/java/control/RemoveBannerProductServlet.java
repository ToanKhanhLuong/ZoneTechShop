package control;

import dao.BannerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/remove-banner-product")
public class RemoveBannerProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int bannerId = Integer.parseInt(request.getParameter("banner_id"));
        int productId = Integer.parseInt(request.getParameter("product_id"));

        BannerDAO bannerDAO = new BannerDAO();
        bannerDAO.removeProductFromBanner(bannerId, productId);

        response.sendRedirect("manage-banner-products?banner_id=" + bannerId);
    }
}