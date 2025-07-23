package control;

import dao.BannerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/add-multi-banner-product")
public class AddMultiBannerProductServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int bannerId = Integer.parseInt(request.getParameter("banner_id"));
        String[] productIds = request.getParameterValues("product_id");
        BannerDAO bannerDAO = new BannerDAO();
        if (productIds != null) {
            for (String pid : productIds) {
                bannerDAO.addProductToBanner(bannerId, Integer.parseInt(pid));
            }
        }
        response.sendRedirect("manage-banner-products?banner_id=" + bannerId);
    }
}