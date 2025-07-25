package control;

import dao.BannerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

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
                int productId = Integer.parseInt(pid);
                // Kiểm tra sản phẩm đã thuộc banner nào chưa
                if (!bannerDAO.isProductInAnyBanner(productId)) {
                    bannerDAO.addProductToBanner(bannerId, productId);
                }
                // Nếu đã thuộc banner khác thì bỏ qua
            }
        }
        response.sendRedirect("manage-banner-products?banner_id=" + bannerId);
    }
}