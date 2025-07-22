/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import dao.WishlistDAO;
import entity.Wishlist;
import entity.WishlistItem;
import entity.account;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import dao.ProductSpecDAO;
import entity.ProductSpec;

/**
 *
 * @author admin
 */
@WebServlet(name="WishlistControl", urlPatterns={"/WishlistControl"})
public class WishlistControl extends HttpServlet {
   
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
        try {
            //Get user form session first
            HttpSession session = request.getSession();
            System.out.println("Debug - Session ID: " + session.getId());
            
            account user = (account) session.getAttribute("acc");
            System.out.println("Debug - User from session: " + (user != null ? user.getUser_id() : "null"));
            
            // Handle unauthenticated user
            if (user == null) {
                System.out.println("Debug - User is null, sending unauthorized response");
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"status\": \"error\", \"message\": \"Please log in to access your wishlist.\"}");
                return;
            }
            
            WishlistDAO wishlistDAO = new WishlistDAO();
            String action = request.getParameter("action");
            
            if (action == null) {
                // Default action: view wishlist
                viewWishlist(request, response, user, wishlistDAO);
            } else {
                switch (action) {
                    case "add":
                        addToWishlist(request, response, user, wishlistDAO);
                        break;
                    case "view":
                        viewWishlist(request, response, user, wishlistDAO);
                        break;
                    case "update":
                        updateWishlistItem(request, response, user, wishlistDAO);
                        break;
                    case "delete":
                        deleteWishlistItem(request, response, user, wishlistDAO);
                        break;
                    default:
                        viewWishlist(request, response, user, wishlistDAO);
                        break;
                }
            }
            
        } catch (Exception e) {
            System.out.println("Error in WishlistControl: " + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"An error occurred while processing your request.\"}");
        }
    } 

    private void addToWishlist(HttpServletRequest request, HttpServletResponse response, account user, WishlistDAO wishlistDAO) throws IOException {
        try {
            String variantIdStr = request.getParameter("variant_id");
            String note = request.getParameter("note");
            String quantityStr = request.getParameter("quantity");
            
            // Debug log
            System.out.println("Debug - variant_id: " + variantIdStr);
            System.out.println("Debug - quantity: " + quantityStr);
            System.out.println("Debug - note: " + note);
            
            if (variantIdStr == null || variantIdStr.trim().isEmpty()) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"status\": \"error\", \"message\": \"Missing variant_id parameter.\"}");
                return;
            }
            
            int variantId = Integer.parseInt(variantIdStr);
            int quantity = quantityStr != null ? Integer.parseInt(quantityStr) : 1;
            
            if (note == null) note = "";
            if (quantity <= 0) quantity = 1;
            
            // Get or create wishlist for user
            Wishlist wishlist = wishlistDAO.getWishlistByUserId(user.getUser_id());
            if (wishlist == null) {
                int wishlistId = wishlistDAO.createWishlist(user.getUser_id());
                if (wishlistId == -1) {
                    throw new Exception("Failed to create wishlist");
                }
                wishlist = new Wishlist();
                wishlist.setWishlist_id(wishlistId);
                wishlist.setUser_id(user.getUser_id());
            }
            
            // Check if item already exists in wishlist
            if (wishlistDAO.isVariantInWishlist(wishlist.getWishlist_id(), variantId)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"status\": \"error\", \"message\": \"This item is already in your wishlist.\"}");
                return;
            }
            
            // Add item to wishlist
            boolean success = wishlistDAO.addWishlistItem(wishlist.getWishlist_id(), variantId, note, quantity);
            
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            if (success) {
                response.getWriter().write("{\"status\": \"success\", \"message\": \"Item added to wishlist successfully.\"}");
            } else {
                response.getWriter().write("{\"status\": \"error\", \"message\": \"Failed to add item to wishlist.\"}");
            }
            
        } catch (NumberFormatException e) {
            System.out.println("Debug - NumberFormatException: " + e.getMessage());
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"Invalid input parameters.\"}");
        } catch (Exception e) {
            System.out.println("Debug - Exception: " + e.getMessage());
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"" + e.getMessage() + "\"}");
        }
    }
    
    private void viewWishlist(HttpServletRequest request, HttpServletResponse response, account user, WishlistDAO wishlistDAO) throws ServletException, IOException {
        try {
            // Get or create wishlist for user
            Wishlist wishlist = wishlistDAO.getWishlistByUserId(user.getUser_id());
            if (wishlist == null) {
                int wishlistId = wishlistDAO.createWishlist(user.getUser_id());
                if (wishlistId == -1) {
                    throw new Exception("Failed to create wishlist");
                }
                wishlist = new Wishlist();
                wishlist.setWishlist_id(wishlistId);
                wishlist.setUser_id(user.getUser_id());
            }
            
            // Get wishlist items
            List<WishlistItem> wishlistItems = wishlistDAO.getWishlistItemsByWishlistId(wishlist.getWishlist_id());
            // Lấy specs cho từng variant nếu chưa có
            ProductSpecDAO productSpecDAO = new ProductSpecDAO();
            for (WishlistItem item : wishlistItems) {
                if (item.getProductVariant() != null && (item.getProductVariant().getSpecs() == null || item.getProductVariant().getSpecs().isEmpty())) {
                    List<ProductSpec> specs = productSpecDAO.getSpecsByVariantId(item.getProductVariant().getVariantId());
                    item.getProductVariant().setSpecs(specs);
                }
            }
            
            // Set attributes for JSP
            request.setAttribute("wishlist", wishlist);
            request.setAttribute("wishlistItems", wishlistItems);
            
            // Forward to wishlist page
            request.getRequestDispatcher("Wishlist.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("Error viewing wishlist: " + e.getMessage());
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error loading wishlist");
        }
    }
    
    private void updateWishlistItem(HttpServletRequest request, HttpServletResponse response, account user, WishlistDAO wishlistDAO) throws IOException {
        try {
            int wishlistItemId = Integer.parseInt(request.getParameter("wishlist_item_id"));
            String note = request.getParameter("note");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            
            boolean success = false;
            if (note != null) {
                success = wishlistDAO.updateWishlistItemNote(wishlistItemId, note);
            }
            if (quantity > 0) {
                success = wishlistDAO.updateWishlistItemQuantity(wishlistItemId, quantity);
            }
            
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            if (success) {
                response.getWriter().write("{\"status\": \"success\", \"message\": \"Wishlist item updated successfully.\"}");
            } else {
                response.getWriter().write("{\"status\": \"error\", \"message\": \"Failed to update wishlist item.\"}");
            }
            
        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"Invalid input parameters.\"}");
        } catch (Exception e) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"" + e.getMessage() + "\"}");
        }
    }
    
    private void deleteWishlistItem(HttpServletRequest request, HttpServletResponse response, account user, WishlistDAO wishlistDAO) throws IOException {
        try {
            int wishlistItemId = Integer.parseInt(request.getParameter("wishlist_item_id"));
            
            boolean success = wishlistDAO.deleteWishlistItem(wishlistItemId);
            
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            if (success) {
                response.getWriter().write("{\"status\": \"success\", \"message\": \"Item removed from wishlist successfully.\"}");
            } else {
                response.getWriter().write("{\"status\": \"error\", \"message\": \"Failed to remove item from wishlist.\"}");
            }
            
        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"Invalid input parameters.\"}");
        } catch (Exception e) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"status\": \"error\", \"message\": \"" + e.getMessage() + "\"}");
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
        return "Wishlist Management Servlet";
    }// </editor-fold>

}
