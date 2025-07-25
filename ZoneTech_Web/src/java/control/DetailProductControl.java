/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.NewsDAO;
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
import entity.News;
import entity.ProductReviewArticle;
import jakarta.servlet.http.Cookie;
import java.util.ArrayList;
import dao.FeedbackDAO;
import dao.FeedbackProductDAO;
import entity.Feedback;
import entity.FeedbackProductWithUser;

/**
 *
 * @author admin
 */
@WebServlet(name = "DetailProductControl", urlPatterns = {"/DetailProductControl"})
public class DetailProductControl extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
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
                int idsp = Integer.parseInt(productId);
                ProductDAO productDAO = new ProductDAO();
                Product product = productDAO.getProductById(idsp);
                NewsDAO newsDAO = new NewsDAO();

                List<News> latestNews = newsDAO.getLatestNews(4);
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

                    // Cookie sản phẩm
                    Cookie[] cookies = request.getCookies();
                    List<Product> recentlyViewed = new ArrayList<>();
                    List<String> viewedProductIds = new ArrayList<>();

                    // Đọc cookie hiện tại
                    if (cookies != null) {
                        for (Cookie c : cookies) {
                            if (c.getName().equals("viewedProducts")) {
                                String[] id = c.getValue().split("-");
                                for (String idSP : id) {
                                    if (!idSP.trim().isEmpty()) {
                                        viewedProductIds.add(idSP.trim());
                                    }
                                }
                            }
                        }
                    }

                    // Thêm sản phẩm hiện tại vào đầu danh sách (nếu chưa có)
                    String currentProductId = String.valueOf(product.getProduct_id());
                    viewedProductIds.remove(currentProductId); // Xóa nếu đã có
                    viewedProductIds.add(0, currentProductId); // Thêm vào đầu

                    // Giới hạn tối đa 10 sản phẩm
                    if (viewedProductIds.size() > 10) {
                        viewedProductIds = viewedProductIds.subList(0, 10);
                    }

                    // Loại bỏ tất cả duplicate của sản phẩm hiện tại (trừ instance đầu tiên)
                    List<String> uniqueIds = new ArrayList<>();
                    boolean firstOccurrence = true;
                    for (String id : viewedProductIds) {
                        if (id.equals(currentProductId)) {
                            if (firstOccurrence) {
                                uniqueIds.add(id);
                                firstOccurrence = false;
                            }
                            // Skip các duplicate tiếp theo
                        } else {
                            uniqueIds.add(id);
                        }
                    }
                    viewedProductIds = uniqueIds;

                    // Tạo cookie mới
                    String cookieValue = String.join("-", viewedProductIds);
                    Cookie viewedCookie = new Cookie("viewedProducts", cookieValue);
                    viewedCookie.setMaxAge(7 * 24 * 60 * 60); // 7 ngày
                    viewedCookie.setPath("/");
                    response.addCookie(viewedCookie);

                    // Lấy thông tin sản phẩm đã xem (trừ sản phẩm hiện tại)
                    for (String idSP : viewedProductIds) {
                        if (!idSP.equals(currentProductId)) {
                            try {
                                System.out.println("Loading product ID: " + idSP);
                                Product p = new ProductDAO().getProductById(Integer.parseInt(idSP));
                                if (p != null) {
                                    System.out.println("Successfully loaded: " + p.getName());
                                    recentlyViewed.add(p);
                                } else {
                                    System.out.println("Product ID " + idSP + " not found in DB");
                                }
                            } catch (NumberFormatException e) {
                                System.out.println("Invalid product ID format: " + idSP);
                            } catch (Exception e) {
                                System.out.println("Error loading product ID " + idSP + ": " + e.getMessage());
                            }
                        } else {
                            System.out.println("Skipping current product ID: " + idSP);
                        }
                    }

                    // Debug log - di chuyển xuống đây để hiển thị số lượng chính xác
                    System.out.println("=== COOKIE DEBUG ===");
                    System.out.println("Current Product ID: " + currentProductId);
                    System.out.println("Cookie Value: " + cookieValue);
                    System.out.println("Recently Viewed Count: " + recentlyViewed.size());
                    System.out.println("===================");

                    request.setAttribute("recentlyViewed", recentlyViewed);

                    // Lấy danh sách bài viết đánh giá
                    ProductReviewArticleDAO reviewArticleDAO = new ProductReviewArticleDAO();
                    List<ProductReviewArticle> reviews = reviewArticleDAO.getByProductId(product.getProduct_id());
                    request.setAttribute("reviews", reviews);

                    // Lấy danh sách feedback của sản phẩm
                    FeedbackDAO feedbackDAO = new FeedbackDAO();
                    List<Feedback> feedbackList = feedbackDAO.getFeedbacksByProductId(product.getProduct_id());
                    FeedbackProductDAO feedbackProductDAO = new FeedbackProductDAO();
                    List<FeedbackProductWithUser> feedbackList2 = feedbackProductDAO.getFeedbackProductWithUserNameByProductId(idsp);
                    request.setAttribute("feedbackList", feedbackList);
                    request.setAttribute("feedbackList2", feedbackList2);

                    request.setAttribute("product", product);
                    request.setAttribute("relatedProducts", relatedProducts);
                    request.setAttribute("productVariant", productVariant);
                    request.setAttribute("latestNews", latestNews);
                    request.getRequestDispatcher("DetailProduct.jsp").forward(request, response);
                } else {
                    response.sendRedirect("productList");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("productList");
            }
        } else {
            response.sendRedirect("productList");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the
    // + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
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
     *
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
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Product Detail Controller";
    }// </editor-fold>

}
