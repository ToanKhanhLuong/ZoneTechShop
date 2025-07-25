/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import dao.FeedbackProductDAO;
import entity.FeedbackProduct;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.util.List;
import java.util.UUID;
import dao.ProductDAO;
import entity.Product;

/**
 *
 * @author ADMIN
 */
@WebServlet(name = "FeedbackProduct", urlPatterns = {"/FeedbackProduct"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 15 // 15 MB
)
public class ViewFeedbackProduct extends HttpServlet {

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
        request.setCharacterEncoding("UTF-8");
        System.out.println("Received feedback form submission");

        String serviceProduct = request.getParameter("serviceProduct");
        if ("feedbackProduct".equals(serviceProduct)) {
            try {
                // Check login
            if (request.getSession().getAttribute("acc") == null) {
                response.sendRedirect("Login.jsp");
                return;
            }
            // Kiểm tra quyền khách hàng
            entity.account acc = (entity.account) request.getSession().getAttribute("acc");
            if (acc.getRole_id() != 1) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"Chỉ khách hàng mới được feedback sản phẩm!\"}");
                return;
            }

                // Get form data
            int product_id = Integer.parseInt(request.getParameter("product_id"));
            int user_id = Integer.parseInt(request.getParameter("user_id"));
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");

                // Handle image upload
            String image_url = null;
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                    String fileName = filePart.getSubmittedFileName();
                    String fileExtension = fileName.substring(fileName.lastIndexOf("."));
                    
                    // Validate file type
                    if (!fileExtension.toLowerCase().matches("\\.(jpg|jpeg|png|gif)$")) {
                        response.setContentType("application/json");
                        response.getWriter().write("{\"success\": false, \"error\": \"Invalid file type. Only JPG, PNG and GIF files are allowed.\"}");
                        return;
                    }

                    // Generate unique filename
                    String uniqueFileName = UUID.randomUUID().toString() + fileExtension;
                    
                    // Create upload directory if it doesn't exist
                    String uploadPath = request.getServletContext().getRealPath("/uploads/feedback");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                        uploadDir.mkdirs();
                }
                
                    // Save file
                    filePart.write(uploadPath + File.separator + uniqueFileName);
                    image_url = "uploads/feedback/" + uniqueFileName;
            }

                // Create feedback object
            FeedbackProduct feedbackP = new FeedbackProduct();
            feedbackP.setProduct_id(product_id);
            feedbackP.setUser_id(user_id);
            feedbackP.setRating(rating);
            feedbackP.setComment(comment);
            feedbackP.setImage_url(image_url);
            feedbackP.setStatus("Đã duyệt");

                // Debug log
            System.out.println("[FeedbackProduct] Insert: product_id=" + product_id + ", user_id=" + user_id + ", rating=" + rating + ", comment=" + comment + ", image_url=" + image_url);

                // Save to database
            FeedbackProductDAO dao = new FeedbackProductDAO();
            boolean success = dao.insertFeedbackProduct(feedbackP);
            
            if (success) {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true}");
            } else {
                    // Delete uploaded file if database insert fails
                    if (image_url != null) {
                        String uploadPath = request.getServletContext().getRealPath("/uploads/feedback");
                        File uploadedFile = new File(uploadPath + File.separator + image_url.substring(image_url.lastIndexOf("/") + 1));
                        if (uploadedFile.exists()) uploadedFile.delete();
                    }
                    System.err.println("[FeedbackProduct] Insert failed! product_id=" + product_id + ", user_id=" + user_id + ", image_url=" + image_url);
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": false, \"error\": \"Không thể lưu feedback vào database.\"}");
            }
            return;

            } catch (Exception e) {
                System.out.println("Error processing feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("viewFeedback".equals(serviceProduct)) {
            System.out.println("Processing viewFeedback request");
            FeedbackProductDAO feedbackDAO = new FeedbackProductDAO();
            List<FeedbackProduct> feedbackListProduct = feedbackDAO.getAllFeedbackProduct();
            System.out.println("Retrieved " + feedbackListProduct.size() + " feedbacks");

            // Lấy danh sách product_id duy nhất
            java.util.Set<Integer> uniqueProductIds = new java.util.LinkedHashSet<>();
            for (FeedbackProduct fp : feedbackListProduct) {
                uniqueProductIds.add(fp.getProduct_id());
            }

            // Lấy map product_id -> product_name
            ProductDAO productDAO = new ProductDAO();
            java.util.Map<Integer, String> productNameMap = new java.util.HashMap<>();
            for (Integer pid : uniqueProductIds) {
                Product p = productDAO.getProductById(pid);
                if (p != null) productNameMap.put(pid, p.getName());
            }

            // Tính điểm trung bình từng sản phẩm
            java.util.Map<Integer, double[]> productRatingStats = new java.util.HashMap<>(); // id -> [sum, count]
            for (FeedbackProduct fp : feedbackListProduct) {
                int pid = fp.getProduct_id();
                double[] stats = productRatingStats.getOrDefault(pid, new double[]{0, 0});
                stats[0] += fp.getRating();
                stats[1] += 1;
                productRatingStats.put(pid, stats);
            }
            String highestAvgProductName = null;
            double highestAvgRating = -1;
            String lowestAvgProductName = null;
            double lowestAvgRating = 6;
            for (Integer pid : productRatingStats.keySet()) {
                double[] stats = productRatingStats.get(pid);
                double avg = stats[0] / stats[1];
                if (avg > highestAvgRating) {
                    highestAvgRating = avg;
                    highestAvgProductName = productNameMap.get(pid);
                }
                if (avg < lowestAvgRating) {
                    lowestAvgRating = avg;
                    lowestAvgProductName = productNameMap.get(pid);
                }
            }
            if (highestAvgProductName != null) {
                request.setAttribute("highestAvgProductName", highestAvgProductName);
                request.setAttribute("highestAvgRating", String.format("%.2f", highestAvgRating));
            }
            if (lowestAvgProductName != null) {
                request.setAttribute("lowestAvgProductName", lowestAvgProductName);
                request.setAttribute("lowestAvgRating", String.format("%.2f", lowestAvgRating));
            }

            request.setAttribute("feedbackList", feedbackListProduct);
            request.setAttribute("uniqueProductIds", uniqueProductIds);
            request.setAttribute("productNameMap", productNameMap);
            System.out.println("Set feedbackList attribute with " + feedbackListProduct.size() + " items");
            request.getRequestDispatcher("ViewFeedbackProduct.jsp").forward(request, response);
        } else if ("delete".equals(serviceProduct)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                FeedbackProductDAO dao = new FeedbackProductDAO();
                
                // Get feedback to delete its image
                FeedbackProduct feedback = dao.getFeedbackById(id);
                if (feedback != null && feedback.getImage_url() != null) {
                    String uploadPath = request.getServletContext().getRealPath("/uploads/feedback");
                    File imageFile = new File(uploadPath + File.separator + feedback.getImage_url());
                    if (imageFile.exists()) {
                        imageFile.delete();
                    }
                }
                
                boolean success = dao.deleteFeedbackProductById(id);
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": " + success + "}");
            } catch (Exception e) {
                System.out.println("Error deleting feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("approve".equals(serviceProduct)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                FeedbackProductDAO dao = new FeedbackProductDAO();
                boolean success = dao.approveFeedbackProduct(id);
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": " + success + "}");
            } catch (Exception e) {
                System.out.println("Error approving feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("editFeedback".equals(serviceProduct)) {
            try {
                if (request.getSession().getAttribute("acc") == null) {
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": false, \"error\": \"Chưa đăng nhập\"}");
                    return;
                }
                int id = Integer.parseInt(request.getParameter("id"));
                int rating = Integer.parseInt(request.getParameter("rating"));
                String comment = request.getParameter("comment");
                int user_id = (int) ((entity.account) request.getSession().getAttribute("acc")).getUser_id();
                String image_url = null;
                Part filePart = request.getPart("image");
                if (filePart != null && filePart.getSize() > 0) {
                    String fileName = filePart.getSubmittedFileName();
                    String fileExtension = fileName.substring(fileName.lastIndexOf("."));
                    if (!fileExtension.toLowerCase().matches("\\.(jpg|jpeg|png|gif)$")) {
                        response.setContentType("application/json");
                        response.getWriter().write("{\"success\": false, \"error\": \"Invalid file type. Only JPG, PNG and GIF files are allowed.\"}");
                        return;
                    }
                    String uniqueFileName = UUID.randomUUID().toString() + fileExtension;
                    String uploadPath = request.getServletContext().getRealPath("/uploads/feedback");
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdirs();
                    }
                    filePart.write(uploadPath + File.separator + uniqueFileName);
                    image_url = "uploads/feedback/" + uniqueFileName;
                }
                FeedbackProductDAO dao = new FeedbackProductDAO();
                boolean success = dao.updateFeedbackProduct(id, user_id, rating, comment, image_url);
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": " + success + "}");
            } catch (Exception e) {
                System.out.println("Error updating feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("hide".equals(serviceProduct)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                FeedbackProductDAO dao = new FeedbackProductDAO();
                boolean success = dao.updateFeedbackProductStatus(id, "Đã ẩn");
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": " + success + "}");
            } catch (Exception e) {
                System.out.println("Error hiding feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("show".equals(serviceProduct)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                FeedbackProductDAO dao = new FeedbackProductDAO();
                boolean success = dao.updateFeedbackProductStatus(id, "Đã duyệt");
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": " + success + "}");
            } catch (Exception e) {
                System.out.println("Error showing feedback: " + e.getMessage());
                e.printStackTrace();
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage() + "\"}");
            }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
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
        return "Product Feedback Servlet";
    }// </editor-fold>

}

