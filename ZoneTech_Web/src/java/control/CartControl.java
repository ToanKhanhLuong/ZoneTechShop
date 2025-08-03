package control;

import com.google.gson.Gson;
import dao.CartDAO;
import dao.ProductDAO;
import dao.ProductSpecDAO;
import dao.OrderItemDao;
import dao.DiscountDAO; // Thêm import DiscountDAO
import dao.ProductStockDAO; // Thêm import ProductStockDAO
import entity.Cart;
import entity.CartItem;
import entity.account;
import entity.ProductSpec;
import entity.OrderItem;
import entity.Discount; // Thêm import Discount
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Set;

@WebServlet(name="CartControl", urlPatterns={"/CartControl"})
public class CartControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        try {
            // Get user from session
            HttpSession session = request.getSession();
            System.out.println("Debug - Session ID: " + session.getId());
            
            account user = (account) session.getAttribute("acc");
            System.out.println("Debug - User from session: " + (user != null ? user.getUser_id() : "null"));
            
            // Handle unauthenticated user
            if (user == null) {
                System.out.println("Debug - User is null, redirecting to login");
                response.sendRedirect("Login.jsp");
                return;
            }
            
            CartDAO cartDAO = new CartDAO();
            ProductDAO productDAO = new ProductDAO();
            
            //Get các case action
            String action = request.getParameter("action");
            System.out.println("Debug - Action: " + (action != null ? action : "null"));
            
            if (action == null) {
                action = "view";
            }
            
            switch (action) {
                //Xử lý action view Cart trước
                case "view":
                    try {
                        System.out.println("Debug - Getting cart for user ID: " + user.getUser_id());
                        Cart cart = cartDAO.getCartByUserId(user.getUser_id());
                        System.out.println("Debug - Cart retrieved: " + (cart != null ? cart.getCart_id() : "null"));
                        
                        //Tạo cart nếu trong DB chưa có Cart
                        if (cart == null) {
                            System.out.println("Debug - No cart found, creating new cart");
                            int cartId = cartDAO.createCart(user.getUser_id());
                            System.out.println("Debug - New cart created with ID: " + cartId);
                            
                            //Failure of creating a cart
                            if (cartId == -1) {
                                System.out.println("Debug - Failed to create new cart");
                                request.setAttribute("error", "Could not create new cart.");
                                request.getRequestDispatcher("Cart.jsp").forward(request, response);
                                return;
                            }
                            
                            //Gắn Cart với user_id
                            cart = new Cart();
                            cart.setCart_id(cartId);
                            cart.setUser_id(user.getUser_id());
                        }
                        
                        //Get sản phẩm trong Cart và Debug
                        System.out.println("Debug - Getting cart items for cart ID: " + cart.getCart_id());
                        List<CartItem> cartItems = cartDAO.getCartItemsByCartId(cart.getCart_id());
                        System.out.println("Debug - Cart items retrieved: " + (cartItems != null ? cartItems.size() : "null"));
                        // Lấy specs cho từng variant nếu chưa có
                        ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                        for (CartItem item : cartItems) {
                            if (item.getProductVariant() != null && (item.getProductVariant().getSpecs() == null || item.getProductVariant().getSpecs().isEmpty())) {
                                List<ProductSpec> specs = productSpecDAO.getSpecsByVariantId(item.getProductVariant().getVariantId());
                                item.getProductVariant().setSpecs(specs);
                            }
                        }
                        
                        // Gom nhóm tổng số lượng theo productId (không cần variantId) bằng cách sử dụng map và
                        // dùng Map với mỗi productId là key chính và value là Qty
                        java.util.Map<Integer, Integer> productToTotalQty = new java.util.HashMap<>();
                        for (CartItem item : cartItems) {
                            int productId = item.getProduct_id();
                            productToTotalQty.put(productId, productToTotalQty.getOrDefault(productId, 0) + item.getQuantity());
                        }

                        // Kiểm tra stock cho từng item dựa trên tổng số lượng của từng sản phẩm trong giỏ
                        ProductStockDAO stockDAO = new ProductStockDAO();
                        for (CartItem item : cartItems) {
                            int productId = item.getProduct_id();
                            int totalRequested = productToTotalQty.get(productId);
                            int currentStock = stockDAO.getCurrentStock(productId, null); // Chỉ kiểm tra theo productId
                            
                            System.out.println("Get Current Stock: " + currentStock);
                            
                            //Biến cờ check stock có out hay không
                            boolean isOutOfStock = currentStock < totalRequested;
                            item.setOutOfStock(isOutOfStock);

                            // Debug
                            System.out.println("Debug - Stock check for Product ID: " + productId +
                                ", Current Stock: " + currentStock +
                                ", Total Requested: " + totalRequested +
                                ", Out of Stock: " + isOutOfStock);
                        }
                        
                        if (cartItems != null) {
                            for (CartItem item : cartItems) {
                                System.out.println("Debug - Item details:");
                                System.out.println("  - Cart Item ID: " + item.getCart_item_id());
                                System.out.println("  - Product ID: " + item.getProduct_id());
                                System.out.println("  - Product Name: " + (item.getProduct() != null ? item.getProduct().getName() : "null"));
                                System.out.println("  - Quantity: " + item.getQuantity());
                                System.out.println("  - Price: " + (item.getProductVariant() != null ? 
                                                              item.getProductVariant().getPrice() : 
                                                              (item.getProduct() != null ? item.getProduct().getPrice() : "null")));
                                System.out.println("  - Main Image: " + (item.getProduct() != null && item.getProduct().getMainImage() != null ? 
                                                                   item.getProduct().getMainImage().getImage_url() : "null"));
                            }
                        }
                        
                        //Đẩy cart & total các sp về Cart.jsp
                        request.setAttribute("cartItems", cartItems);
                        double total = calculateCartTotal(cartItems);
                        request.setAttribute("cartTotal", total);
                        System.out.println("Debug - Cart total: " + total);
                        
                        // Lấy wishlist items của user
                        dao.WishlistDAO wishlistDAO = new dao.WishlistDAO();
                        entity.Wishlist wishlist = wishlistDAO.getWishlistByUserId(user.getUser_id());
                        if (wishlist != null) {
                            List<entity.WishlistItem> wishlistItems = wishlistDAO.getWishlistItemsByWishlistId(wishlist.getWishlist_id());
                            request.setAttribute("wishlistItems", wishlistItems);
                        }
                        
                        // Debug session attributes
                        System.out.println("Debug - Session attributes before forwarding:");
                        java.util.Enumeration<String> attributeNames = session.getAttributeNames();
                        while (attributeNames.hasMoreElements()) {
                            String name = attributeNames.nextElement();
                            System.out.println("  - " + name + ": " + session.getAttribute(name));
                        }
                        
                        System.out.println("Debug - Forwarding to Cart.jsp");
                        request.getRequestDispatcher("Cart.jsp").forward(request, response);
                    } catch (Exception e) {
                        System.out.println("Debug - Error in view case: " + e.getMessage());
                        e.printStackTrace();
                        request.setAttribute("error", "An error occurred: " + e.getMessage());
                        request.getRequestDispatcher("Cart.jsp").forward(request, response);
                    }
                    break;
                    //Action add sản phẩm vào Cart
                case "add":
                    try {
                        // Đọc dữ liệu từ request.
                        int productId = Integer.parseInt(request.getParameter("productId"));
                        int quantity = Integer.parseInt(request.getParameter("quantity"));
                        int variantId = 0; // Default to 0 for products added from HomePage.jsp if no variant is explicitly selected

                        System.out.println("Debug - User ID: " + user.getUser_id());
                        System.out.println("Debug - Product ID: " + productId);
                        System.out.println("Debug - Quantity: " + quantity);

                        // Get or create cart for the user
                        Cart userCart = cartDAO.getCartByUserId(user.getUser_id());
                        System.out.println("Debug - Existing Cart: " + (userCart != null ? userCart.getCart_id() : "null"));

                        if (userCart == null) {
                            // Create new cart if user doesn't have one
                            int cartId = cartDAO.createCart(user.getUser_id());
                            System.out.println("Debug - New Cart ID: " + cartId);
                            if (cartId == -1) {
                                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                                response.getWriter().write("{\"status\": \"error\", \"message\": \"Could not create new cart.\"}");
                                return;
                            }
                            userCart = new Cart();
                            userCart.setCart_id(cartId);
                            userCart.setUser_id(user.getUser_id());
                        }

                        // Check if product already exists in cart
                        List<CartItem> existingItems = cartDAO.getCartItemsByCartId(userCart.getCart_id());
                        int currentQtyInCart = 0;
                        for (CartItem item : existingItems) {
                            if (item.getProduct_id() == productId && item.getVariant_id() == variantId) {
                                currentQtyInCart += item.getQuantity();
                            }
                        }
                        ProductStockDAO stockDAO = new ProductStockDAO();
                        int currentStock = stockDAO.getCurrentStock(productId, variantId == 0 ? null : variantId);
                        if (currentQtyInCart + quantity > currentStock) {
                            request.setAttribute("error", "Số lượng sản phẩm vượt quá tồn kho!");
                            // Forward về Cart.jsp với thông báo lỗi
                            Cart cart = cartDAO.getCartByUserId(user.getUser_id());
                            List<CartItem> cartItems = cartDAO.getCartItemsByCartId(cart.getCart_id());
                            request.setAttribute("cartItems", cartItems);
                            double total = calculateCartTotal(cartItems);
                            request.setAttribute("cartTotal", total);
                            request.getRequestDispatcher("Cart.jsp").forward(request, response);
                            return;
                        }
                        
                        // Xác định lại productExists và existingItemId
                        boolean productExists = false;
                        int existingItemId = -1;
                        for (CartItem item : existingItems) {
                            if (item.getProduct_id() == productId && item.getVariant_id() == variantId) {
                                productExists = true;
                                existingItemId = item.getCart_item_id();
                                break;
                            }
                        }
                        
                        boolean success;
                        if (productExists) {
                            // Nếu sản phẩm đã có, cập nhật số lượng
                            success = cartDAO.updateCartItemQuantity(existingItemId, currentQtyInCart + quantity);
                        } else {
                            // Nếu chưa có, thêm mới vào giỏ (dùng addOrUpdateCartItem)
                            success = cartDAO.addOrUpdateCartItem(userCart.getCart_id(), productId, variantId, quantity);
                        }
                        // Có thể xử lý tiếp theo với biến success nếu cần
                        
                        System.out.println("Debug - Add to Cart Success: " + success);
                        
                        // Servlet phản hồi AJAX dạng JSON
                        response.setContentType("application/json");
                        response.setCharacterEncoding("UTF-8");
                        if (success) {
                            String successMessage = "{\"status\": \"success\", \"message\": \"Product successfully added to cart!\"}";
                            System.out.println("Debug - Sending success response: " + successMessage);
                            response.getWriter().write(successMessage);
                           return;
                        } else {
                            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                            String errorMessage = "{\"status\": \"error\", \"message\": \"Error adding product to cart.\"}";
                            System.out.println("Debug - Sending error response: " + errorMessage);
                            response.getWriter().write(errorMessage);
                            return;
                        }
                    } catch (Exception e) {
                        System.out.println("Debug - Error in add to cart: " + e.getMessage());
                        e.printStackTrace();
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                        response.getWriter().write("{\"status\": \"error\", \"message\": \"An error occurred: " + e.getMessage() + "\"}");
                    }
                    break;
                case "getCartItems":
                    try {
                        
                        if (user == null) {
                            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                            return;
                        }

                        // Lấy cart và cart items
                        Cart cart = cartDAO.getCartByUserId(user.getUser_id());
                        final List<CartItem> cartItems = new ArrayList<>();
                        if (cart != null) {
                            cartItems.addAll(cartDAO.getCartItemsByCartId(cart.getCart_id()));
                            // Load product specs cho mỗi variant
                            ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                            for (CartItem item : cartItems) {
                                if (item.getProductVariant() != null && (item.getProductVariant().getSpecs() == null || item.getProductVariant().getSpecs().isEmpty())) {
                                    List<ProductSpec> specs = productSpecDAO.getSpecsByVariantId(item.getProductVariant().getVariantId());
                                    item.getProductVariant().setSpecs(specs);
                                }
                            }
                        }

                        // Convert to JSON and send response
                        response.setContentType("application/json");
                        response.setCharacterEncoding("UTF-8");
                        com.google.gson.Gson gson = new com.google.gson.Gson();
                        String jsonResponse = gson.toJson(new HashMap<String, Object>() {{
                            put("cartItems", cartItems);
                        }});
                        response.getWriter().write(jsonResponse);
                    } catch (Exception e) {
                        System.out.println("Debug - Error in getCartItems: " + e.getMessage());
                        e.printStackTrace();
                        response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    }
                    break;
                    //update sản phẩm trong Cart
                case "update":
                    int updateItemId = Integer.parseInt(request.getParameter("cartItemId"));
                    int newQuantity = Integer.parseInt(request.getParameter("quantity"));
                    if (newQuantity <= 0) {
                        cartDAO.deleteCartItem(updateItemId);
                    } else {
                        cartDAO.updateCartItemQuantity(updateItemId, newQuantity);
                    }
                    response.sendRedirect("CartControl?action=view");
                    break;
                case "updateCheckout":
                    try {
                        int updateCheckoutItemId = Integer.parseInt(request.getParameter("cartItemId"));
                        int currentQuantity = Integer.parseInt(request.getParameter("currentQuantity"));
                        String updateType = request.getParameter("updateType");
                        
                        int newCheckoutQuantity = currentQuantity;
                        if ("increase".equals(updateType)) {
                            newCheckoutQuantity = currentQuantity + 1;
                        } else if ("decrease".equals(updateType)) {
                            newCheckoutQuantity = currentQuantity - 1;
                        }
                        
                        if (newCheckoutQuantity <= 0) {
                            cartDAO.deleteCartItem(updateCheckoutItemId);
                        } else {
                            cartDAO.updateCartItemQuantity(updateCheckoutItemId, newCheckoutQuantity);
                        }
                        response.sendRedirect("CartControl?action=checkout");
                    } catch (Exception e) {
                        System.out.println("Debug - Error in updateCheckout: " + e.getMessage());
                        e.printStackTrace();
                        response.sendRedirect("CartControl?action=checkout");
                    }
                    break;
                    //Delete sản phẩm trong Cart
                case "delete":
                    int deleteItemId = Integer.parseInt(request.getParameter("cart_item_id"));
                    cartDAO.deleteCartItem(deleteItemId);
                    response.sendRedirect("CartControl?action=view");
                    break;
                case "checkout":
                    try {
                        String[] selectedIds = request.getParameterValues("selectedItems");
              
                        if (selectedIds == null || selectedIds.length == 0) {
                            request.setAttribute("error", "Vui lòng chọn ít nhất một sản phẩm để thanh toán.");
                            Cart cart = cartDAO.getCartByUserId(user.getUser_id());
                            List<CartItem> cartItems = cartDAO.getCartItemsByCartId(cart.getCart_id());
                            request.setAttribute("cartItems", cartItems);
                            request.getRequestDispatcher("Cart.jsp").forward(request, response);
                            return;
                        }
                        Set<Integer> selectedIdSet = java.util.Arrays.stream(selectedIds).map(Integer::parseInt).collect(java.util.stream.Collectors.toSet());
                        Cart cart = cartDAO.getCartByUserId(user.getUser_id());
                        List<CartItem> cartItems = cartDAO.getCartItemsByCartId(cart.getCart_id());
                        // Lọc chỉ các item được chọn
                        List<CartItem> selectedItems = new java.util.ArrayList<>();
                        for (CartItem item : cartItems) {
                            if (selectedIdSet.contains(item.getCart_item_id())) {
                                selectedItems.add(item);
                                System.out.println("TEST: " + item.getProduct_id());
                            }
                        }
                        ProductSpecDAO productSpecDAO = new ProductSpecDAO();
                        for (CartItem item : selectedItems) {
                            if (item.getProductVariant() != null && (item.getProductVariant().getSpecs() == null || item.getProductVariant().getSpecs().isEmpty())) {
                                java.util.List<ProductSpec> specs = productSpecDAO.getSpecsByVariantId(item.getProductVariant().getVariantId());
                                item.getProductVariant().setSpecs(specs);
                            }
                        }
                        // Kiểm tra stock cho từng sản phẩm được chọn
                        ProductStockDAO stockDAO = new ProductStockDAO();
                        boolean hasOutOfStockItems = false;
                        java.util.List<String> outOfStockProductNames = new java.util.ArrayList<>();
                        java.util.List<CartItem> availableItems = new java.util.ArrayList<>();
                        for (CartItem item : selectedItems) {
                            int productId = item.getProduct_id();
                            Integer variantId = null;
                            if (item.getProductVariant() != null) {
                                variantId = item.getProductVariant().getVariantId();
                            }
                            int currentStock = stockDAO.getCurrentStock(productId, variantId);
                            int requestedQuantity = item.getQuantity();
                            boolean isOutOfStock = currentStock < requestedQuantity;
                            item.setOutOfStock(isOutOfStock);
                            if (isOutOfStock) {
                                hasOutOfStockItems = true;
                                String productName = item.getProduct().getName();
                                if (item.getProductVariant() != null) {
                                    productName += " (" + item.getProductVariant().getSpec() + ")";
                                }
                                outOfStockProductNames.add(productName);
                            } else {
                                availableItems.add(item);
                            }
                        }
                        if (hasOutOfStockItems) {
                            request.setAttribute("cartItems", selectedItems);
                            request.setAttribute("outOfStockProducts", outOfStockProductNames);
                            request.setAttribute("availableItems", availableItems);
                            request.setAttribute("hasOutOfStockItems", true);
                            // Có thể return hoặc tiếp tục xử lý với availableItems
                        }
                        // Tính tổng chỉ với sản phẩm còn hàng
                        java.util.List<CartItem> itemsToCheckout = hasOutOfStockItems ? availableItems : selectedItems;
                        double total = calculateCartTotal(itemsToCheckout);
                        System.out.println("Debug - Initial cart total: " + total);
                        
                        // Lấy phí ship từ request
                        String shipFeeStr = request.getParameter("shipFee");
                        double shipFee = 0;
                        try {
                            shipFee = Double.parseDouble(shipFeeStr);
                            System.out.println("Debug - Ship fee: " + shipFee);
                        } catch (Exception e) {
                            System.out.println("Debug - No ship fee provided or invalid format");
                        }
                        
                        // Tính tổng ban đầu với phí ship
                        double totalPayment = total + shipFee;
                        System.out.println("Debug - Total with shipping before discount: " + totalPayment);

                        // Áp dụng mã giảm giá nếu có
                        String discountIdStr = request.getParameter("discountId");
                        System.out.println("Debug - Received discount ID: " + discountIdStr);
                        
                        
                        //Áp dụng discount vào sản phẩm
                        Discount appliedDiscount = null;
                        double discountAmount = 0;
                        
                        if (discountIdStr != null && !discountIdStr.isEmpty()) {
                            try {
                                int discountId = Integer.parseInt(discountIdStr);
                                DiscountDAO discountDAO = new DiscountDAO();
                                appliedDiscount = discountDAO.getDiscountById(discountId);
                                
                                if (appliedDiscount != null) {
                                    System.out.println("Debug - Found discount: " + appliedDiscount.getName());
                                    System.out.println("Debug - Discount type: " + appliedDiscount.getDiscount_type());
                                    System.out.println("Debug - Discount value: " + appliedDiscount.getDiscount_value());
                                    System.out.println("Debug - Is active: " + appliedDiscount.isIs_active());
                                    
                                    if (appliedDiscount.isIs_active()) {
                                        // Kiểm tra thời hạn
                                        java.sql.Timestamp now = new java.sql.Timestamp(System.currentTimeMillis());
                                        if (now.after(appliedDiscount.getStart_date()) && now.before(appliedDiscount.getEnd_date())) {
                                            if ("percentage".equals(appliedDiscount.getDiscount_type())) {
                                                // Giảm giá theo phần trăm - tính trên tổng tiền hàng (không bao gồm ship fee)
                                                discountAmount = total * (appliedDiscount.getDiscount_value() / 100.0);
                                                System.out.println("Debug - Calculated percentage discount amount: " + discountAmount);
                                            } else if ("fixed_amount".equals(appliedDiscount.getDiscount_type())) {
                                                // Giảm giá trực tiếp
                                                discountAmount = Math.min(appliedDiscount.getDiscount_value(), total); // Không giảm quá tổng tiền hàng
                                                System.out.println("Debug - Fixed discount amount: " + discountAmount);
                                            }
                                            
                                            System.out.println("Debug - Total before discount: " + total);
                                            System.out.println("Debug - Discount amount: " + discountAmount);
                                        } else {
                                            System.out.println("Debug - Discount is not within valid date range");
                                        }
                                    } else {
                                        System.out.println("Debug - Discount is not active");
                                    }
                                } else {
                                    System.out.println("Debug - No discount found for ID: " + discountId);
                                }
                            } catch (NumberFormatException e) {
                                System.out.println("Debug - Invalid discount ID format: " + e.getMessage());
                                // Không set error, chỉ bỏ qua discount này
                            } catch (Exception e) {
                                System.out.println("Debug - Error applying discount: " + e.getMessage());
                                e.printStackTrace();
                                // Không set error, chỉ bỏ qua discount này
                            }
                        }
                        
                        // Áp dụng giảm giá
                        // Đảm bảo discountAmount không vượt quá total
                        discountAmount = Math.min(discountAmount, total);
                        totalPayment = totalPayment - discountAmount;
                        
                        // Đảm bảo tổng tiền không âm
                        totalPayment = Math.max(0, totalPayment);
                        System.out.println("Debug - Final total payment: " + totalPayment);
                        
                        request.setAttribute("selectedItems", selectedItems);
                        request.setAttribute("cartItems", cartItems);
                        request.setAttribute("cartTotal", total);
                        request.setAttribute("shipFee", shipFee);
                        request.setAttribute("totalPayment", totalPayment);
                        request.setAttribute("discountAmount", discountAmount); // Thêm số tiền được giảm
                        request.setAttribute("selectedDiscountId", discountIdStr);
                        request.setAttribute("appliedDiscount", appliedDiscount);
                        
                        // Thêm thông tin về sản phẩm hết hàng và còn hàng
                        if (hasOutOfStockItems) {
                            request.setAttribute("availableItems", availableItems);
                            request.setAttribute("outOfStockProducts", outOfStockProductNames);
                            request.setAttribute("hasOutOfStockItems", true);
                            System.out.println("Debug - Available items for checkout: " + availableItems.size());
                            System.out.println("Debug - Out of stock items: " + outOfStockProductNames.size());
                        }
                        
                        // Lấy danh sách mã giảm giá đang hoạt động
                        DiscountDAO discountDAO = new DiscountDAO();
                        List<Discount> activeVouchers = discountDAO.getActiveDiscounts();
                        request.setAttribute("activeVouchers", activeVouchers);
                        
                        // Lấy danh sách phương thức thanh toán
                        dao.PaymentMethodDAO pmDAO = new dao.PaymentMethodDAO();
                        java.util.List<entity.PaymentMethod> paymentMethods = pmDAO.getAll();
                        request.setAttribute("paymentMethods", paymentMethods);
                        
                        request.getRequestDispatcher("payment.jsp").forward(request, response);
                                        } catch (Exception e) {
                        System.out.println("Debug - Error in checkout: " + e.getMessage());
                        e.printStackTrace();
                        
                        // Khi có lỗi, chỉ cần forward về Cart.jsp với thông báo lỗi
                        request.setAttribute("error", "Có lỗi xảy ra khi xử lý thanh toán: " + e.getMessage());
                        request.getRequestDispatcher("Cart.jsp").forward(request, response);
                    }
                    break;
                case "repeatOrder":
                    try {
                        int repeatOrderId = Integer.parseInt(request.getParameter("orderId"));
                        // Lấy danh sách sản phẩm từ đơn hàng cũ
                        OrderItemDao orderItemDao = new OrderItemDao();
                        List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(repeatOrderId);
                        Cart userCart = cartDAO.getCartByUserId(user.getUser_id());
                        if (userCart == null) {
                            int cartId = cartDAO.createCart(user.getUser_id());
                            userCart = new Cart();
                            userCart.setCart_id(cartId);
                            userCart.setUser_id(user.getUser_id());
                        }
                        List<CartItem> existingItems = cartDAO.getCartItemsByCartId(userCart.getCart_id());
                        for (OrderItem orderItem : orderItems) {
                            int productId = orderItem.getProductId();
                            int quantity = orderItem.getQuantity();
                            int variantId = 0; // Nếu có variant thì lấy từ orderItem, nếu không thì 0
                            boolean productExists = false;
                            int existingItemId = -1;
                            int currentQuantity1 = 0;
                            for (CartItem item : existingItems) {
                                if (item.getProduct_id() == productId && item.getVariant_id() == variantId) {
                                    productExists = true;
                                    existingItemId = item.getCart_item_id();
                                    currentQuantity1 = item.getQuantity();
                                    break;
                                }
                            }
                            if (productExists) {
                                // Nếu đã có thì cộng thêm số lượng
                                cartDAO.updateCartItemQuantity(existingItemId, currentQuantity1 + quantity);
                            } else {
                                cartDAO.addOrUpdateCartItem(userCart.getCart_id(), productId, variantId, quantity);
                            }
                        }
                        response.sendRedirect("CartControl?action=view");
                        return;
                    } catch (Exception e) {
                        System.out.println("Debug - Error in repeatOrder: " + e.getMessage());
                        e.printStackTrace();
                        request.setAttribute("error", "Không thể mua lại đơn hàng: " + e.getMessage());
                        request.getRequestDispatcher("Cart.jsp").forward(request, response);
                        return;
                    }
                default:
                    response.sendRedirect("CartControl?action=view");
                    break;
            }
        } catch (Exception e) {
            System.out.println("Debug - Error in processRequest: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("Cart.jsp").forward(request, response);
        }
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

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Cart Control Servlet";
    }
} 