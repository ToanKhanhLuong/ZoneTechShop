package control;

import dao.ProductDAO;
import entity.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CompareServlet", urlPatterns = {"/compare"})
public class CompareServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<Product> compareList = (List<Product>) session.getAttribute("compareList");
        if (compareList == null) {
            compareList = new ArrayList<>();
        }

        int productId = Integer.parseInt(request.getParameter("productId"));
        ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(productId);

        // Không thêm trùng, chỉ tối đa 2 sản phẩm, và phải cùng category
        boolean alreadyInList = false;
        boolean sameCategory = true;
        for (Product p : compareList) {
            if (p.getProduct_id() == productId) {
                alreadyInList = true;
            }
            if (product != null && p.getCategory_id() != product.getCategory_id()) {
                sameCategory = false;
            }
        }
        if (product != null && compareList.size() < 2 && !alreadyInList && sameCategory) {
            compareList.add(product);
            session.setAttribute("compareList", compareList);
            session.setAttribute("compareMessage", "Đã thêm vào so sánh");
        } else if (!sameCategory) {
            session.setAttribute("compareMessage", "Chỉ so sánh các sản phẩm cùng danh mục!");
        } else if (compareList.size() >= 2) {
            session.setAttribute("compareMessage", "Chỉ so sánh tối đa 2 sản phẩm");
        } else if (alreadyInList) {
            session.setAttribute("compareMessage", "Sản phẩm đã có trong danh sách so sánh");
        }

        // Nếu đã đủ 2 sản phẩm thì chuyển sang trang so sánh
        if (compareList.size() == 2) {
            response.sendRedirect("compare-products.jsp");
        } else {
            response.sendRedirect(request.getHeader("Referer"));
        }
    }
} 