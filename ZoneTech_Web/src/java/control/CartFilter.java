package control;

import dao.CartDAO;
import entity.Cart;
import entity.CartItem;
import entity.account;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebFilter("/*") // Áp dụng cho mọi request
public class CartFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpSession session = request.getSession(false);
        account user = (session != null) ? (account) session.getAttribute("acc") : null;

        if (user != null) {
            CartDAO cartDAO = new CartDAO();
            Cart cart = cartDAO.getCartByUserId(user.getUser_id());
            List<CartItem> cartItems = null;
            double total = 0;
            if (cart != null) {
                cartItems = cartDAO.getCartItemsByCartId(cart.getCart_id());
                total = calculateCartTotal(cartItems);
            }
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", total);
        } else {
            request.setAttribute("cartItems", null);
            request.setAttribute("cartTotal", 0);
        }
        chain.doFilter(req, res);
    }

    private double calculateCartTotal(List<CartItem> cartItems) {
        double total = 0;
        if (cartItems != null) {
            for (CartItem item : cartItems) {
                double itemPrice = (item.getProductVariant() != null && item.getProductVariant().getPrice() > 0)
                        ? item.getProductVariant().getPrice()
                        : item.getProduct().getPrice();
                total += itemPrice * item.getQuantity();
            }
        }
        return total;
    }
} 