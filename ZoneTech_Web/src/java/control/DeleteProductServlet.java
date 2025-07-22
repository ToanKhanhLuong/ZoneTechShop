package control;

import dao.ProductDAO;
import dao.ProductImageDAO;
import entity.ProductImage;
import java.io.File;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "DeleteProductServlet", urlPatterns = {"/delete-product"})
public class DeleteProductServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy product ID từ parameter
            int productId = Integer.parseInt(request.getParameter("id"));
            
            // Lấy danh sách ảnh của sản phẩm trước khi xóa
            ProductImageDAO imageDAO = new ProductImageDAO();
            List<ProductImage> images = imageDAO.getImagesByProductId(productId);
            
            // Xóa các file ảnh vật lý
            String uploadPath = getServletContext().getRealPath("") + File.separator;
            for (ProductImage image : images) {
                File imageFile = new File(uploadPath + image.getImage_url());
                if (imageFile.exists()) {
                    imageFile.delete();
                }
            }
            
            // Thực hiện xóa sản phẩm (bao gồm cả ảnh và biến thể trong database)
            ProductDAO productDAO = new ProductDAO();
            boolean success = productDAO.deleteProduct(productId);
            
            if (success) {
                // Nếu xóa thành công, thêm thông báo success
                request.getSession().setAttribute("successMessage", "Product deleted successfully!");
            } else {
                // Nếu xóa thất bại, thêm thông báo error
                request.getSession().setAttribute("errorMessage", "Failed to delete product. Please try again.");
            }
            
        } catch (NumberFormatException e) {
            // Nếu ID không hợp lệ
            request.getSession().setAttribute("errorMessage", "Invalid product ID.");
        } catch (Exception e) {
            // Xử lý các lỗi khác
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
        }
        
        // Chuyển về trang danh sách sản phẩm
        response.sendRedirect("manager-product");
    }
} 