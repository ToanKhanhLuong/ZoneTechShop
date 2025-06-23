/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.ProductDAO;
import entity.Product;
import java.util.List;
import dao.ProductVariantDAO;
import entity.ProductVariant;
import dao.ProductReviewArticleDAO;
import entity.ProductReviewArticle;

/**
 *
 * @author admin
 */
@WebServlet(name="DetailProductControl", urlPatterns={"/DetailProductControl"})
public class DetailProductControl extends HttpServlet {
   
    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String productId = request.getParameter("product_id");
        
        if (productId != null) {
            try {
                int id = Integer.parseInt(productId);
                ProductDAO productDAO = new ProductDAO();
                Product product = productDAO.getProductById(id);
                
                if (product != null) {
                    // Get related products from the same category
                    List<Product> relatedProducts = productDAO.getProductsByCategoryId(product.getCategory_id());
                    // Remove current product from the list
                    relatedProducts.removeIf(p -> p.getProduct_id() == product.getProduct_id());
                    // Limit to 4 products
                    if (relatedProducts.size() > 4) {
                        relatedProducts = relatedProducts.subList(0, 4);
                    }

                    // Lấy ProductVariant đầu tiên (hoặc theo logic của bạn)
                    ProductVariantDAO variantDAO = new ProductVariantDAO();
                    List<ProductVariant> variants = variantDAO.getVariantsByProductId(product.getProduct_id());
                    ProductVariant productVariant = null;
                    if (variants != null && !variants.isEmpty()) {
                        productVariant = variants.get(0); // hoặc chọn theo nhu cầu
                        // Đảm bảo specs đã được load trong DAO
                        productVariant = variantDAO.getVariantById(productVariant.getVariantId());
                    }

                    // Lấy danh sách bài viết đánh giá
                    ProductReviewArticleDAO reviewArticleDAO = new ProductReviewArticleDAO();
                    List<ProductReviewArticle> reviews = reviewArticleDAO.getByProductId(product.getProduct_id());
                    request.setAttribute("reviews", reviews);

                    request.setAttribute("product", product);
                    request.setAttribute("relatedProducts", relatedProducts);
                    request.setAttribute("productVariant", productVariant);
                    request.getRequestDispatcher("DetailProduct.jsp").forward(request, response);
                } else {
                    response.sendRedirect("HomePage.jsp");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("HomePage.jsp");
            }
        } else {
            response.sendRedirect("HomePage.jsp");
        }
    } 

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    } 

    /** 
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Product Detail Controller";
    }// </editor-fold>

}
