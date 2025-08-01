package dao;

import dal.DBContext;
import entity.Cart;
import entity.CartItem;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CartDAO extends DBContext {

    // Method to get a user's active cart or create a new one if it doesn't exist
    public Cart getCartByUserId(int userId) {
        String query = "SELECT cart_id, user_id, created_id FROM Cart WHERE user_id = ?";
        Cart cart = null;
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    cart = new Cart();
                    cart.setCart_id(rs.getInt("cart_id"));
                    cart.setUser_id(rs.getInt("user_id"));
                    cart.setCreated_id(rs.getDate("created_id"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting cart by user ID: " + e.getMessage());
            e.printStackTrace();
        }
        return cart;
    }

    // Method to create a new cart for a user
    public int createCart(int userId) {
        String query = "INSERT INTO Cart (user_id, created_id) VALUES (?, GETDATE())";
        int cartId = -1;
        try {
            System.out.println("Debug - Creating cart for user ID: " + userId);
            connection.setAutoCommit(false);
            
            try (PreparedStatement ps = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, userId);
                int affectedRows = ps.executeUpdate();
                System.out.println("Debug - Affected rows: " + affectedRows);
                
                if (affectedRows > 0) {
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) {
                            cartId = rs.getInt(1);
                            System.out.println("Debug - New cart created with ID: " + cartId);
                        }
                    }
                }
            }
            
            connection.commit();
            System.out.println("Debug - Cart creation transaction committed");
            return cartId;
        } catch (SQLException e) {
            try {
                connection.rollback();
                System.out.println("Debug - Cart creation transaction rolled back");
            } catch (SQLException ex) {
                System.out.println("Debug - Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Debug - Error creating cart: " + e.getMessage());
            e.printStackTrace();
            return -1;
        } finally {
            try {
                connection.setAutoCommit(true);
            } catch (SQLException e) {
                System.out.println("Debug - Error resetting auto-commit: " + e.getMessage());
            }
        }
    }

    // Method to get all items in a cart
    public List<CartItem> getCartItemsByCartId(int cartId) {
        List<CartItem> cartItems = new ArrayList<>();
        String query = "SELECT ci.cart_item_id, ci.cart_id, ci.product_id, ci.variant_id, ci.quantity, " +
                       "p.name AS product_name, p.price AS product_price, " +
                       "pi.image_url AS product_image_url, pi.image_id AS product_image_id, pi.is_main AS product_image_is_main, " +
                       "pv.spec AS variant_spec, pv.price AS variant_price " +
                       "FROM Cart_Item ci " +
                       "JOIN Product p ON ci.product_id = p.product_id " +
                       "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                       "LEFT JOIN ProductVariant pv ON ci.variant_id = pv.variant_id " +
                       "WHERE ci.cart_id = ?";

        System.out.println("Debug - Getting cart items for cart ID: " + cartId);

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, cartId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem item = new CartItem();
                    item.setCart_item_id(rs.getInt("cart_item_id"));
                    item.setCart_id(rs.getInt("cart_id"));
                    item.setProduct_id(rs.getInt("product_id"));
                    item.setVariant_id(rs.getInt("variant_id"));
                    item.setQuantity(rs.getInt("quantity"));

                    // Set Product details
                    Product product = new Product();
                    product.setProduct_id(rs.getInt("product_id"));
                    product.setName(rs.getString("product_name"));
                    product.setPrice(rs.getDouble("product_price"));
                    
                    // Set main image for product
                    ProductImage mainImage = null;
                    if (rs.getString("product_image_url") != null) {
                        mainImage = new ProductImage(
                                rs.getInt("product_image_id"),
                                rs.getInt("product_id"),
                                rs.getString("product_image_url"),
                                rs.getBoolean("product_image_is_main")
                        );
                    }
                    product.setMainImage(mainImage);
                    item.setProduct(product);

                    // Set ProductVariant details if variant_id is not null/0
                    if (rs.getInt("variant_id") != 0) {
                        ProductVariant variant = new ProductVariant();
                        variant.setVariantId(rs.getInt("variant_id"));
                        variant.setSpec(rs.getString("variant_spec"));
                        variant.setPrice(rs.getDouble("variant_price"));
                        item.setProductVariant(variant);
                    }
                    cartItems.add(item);
                    System.out.println("Debug - Added item to list: " + item.getProduct().getName() + " - Quantity: " + item.getQuantity());
                }
            }
        } catch (SQLException e) {
            System.out.println("Debug - Error getting cart items: " + e.getMessage());
            e.printStackTrace();
        }
        System.out.println("Debug - Total items retrieved: " + cartItems.size());
        return cartItems;
    }

    // Method to add a new item to the cart or update quantity if it exists
    public boolean addOrUpdateCartItem(int cartId, int productId, int variantId, int quantity) {
        String checkQuery = "SELECT cart_item_id, quantity FROM Cart_Item WHERE cart_id = ? AND product_id = ? AND variant_id = ?";
        String updateQuery = "UPDATE Cart_Item SET quantity = quantity + ? WHERE cart_item_id = ?";
        String insertQuery = "INSERT INTO Cart_Item (cart_id, product_id, variant_id, quantity) VALUES (?, ?, ?, ?)";

        try {
            System.out.println("Debug - Adding/Updating cart item:");
            System.out.println("Debug - Cart ID: " + cartId);
            System.out.println("Debug - Product ID: " + productId);
            System.out.println("Debug - Variant ID: " + variantId);
            System.out.println("Debug - Quantity: " + quantity);

            // Validate inputs
            if (cartId <= 0 || productId <= 0 || quantity <= 0) {
                System.out.println("Debug - Invalid input parameters");
                return false;
            }

            connection.setAutoCommit(false);

            try (PreparedStatement checkPs = connection.prepareStatement(checkQuery)) {
                checkPs.setInt(1, cartId);
                checkPs.setInt(2, productId);
                checkPs.setInt(3, variantId);
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next()) {
                        // Item exists, update quantity
                        int cartItemId = rs.getInt("cart_item_id");
                        System.out.println("Debug - Item exists, updating quantity for cart_item_id: " + cartItemId);
                        try (PreparedStatement updatePs = connection.prepareStatement(updateQuery)) {
                            updatePs.setInt(1, quantity);
                            updatePs.setInt(2, cartItemId);
                            int updatedRows = updatePs.executeUpdate();
                            if (updatedRows == 0) {
                                throw new SQLException("Failed to update cart item quantity");
                            }
                        }
                    } else {
                        // Item does not exist, insert new
                        System.out.println("Debug - Item does not exist, inserting new item");
                        try (PreparedStatement insertPs = connection.prepareStatement(insertQuery)) {
                            insertPs.setInt(1, cartId);
                            insertPs.setInt(2, productId);
                            if (variantId == 0) {
                                insertPs.setNull(3, java.sql.Types.INTEGER);
                            } else {
                                insertPs.setInt(3, variantId);
                            }
                            insertPs.setInt(4, quantity);
                            int insertedRows = insertPs.executeUpdate();
                            if (insertedRows == 0) {
                                throw new SQLException("Failed to insert new cart item");
                            }
                        }
                    }
                }
            }
            connection.commit();
            System.out.println("Debug - Successfully added/updated cart item");
            return true;
        } catch (SQLException e) {
            try {
                connection.rollback();
                System.out.println("Debug - Transaction rolled back due to error");
            } catch (SQLException ex) {
                System.out.println("Debug - Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Debug - Error adding or updating cart item: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                connection.setAutoCommit(true);
                System.out.println("Debug - Auto-commit restored");
            } catch (SQLException e) {
                System.out.println("Debug - Error resetting auto-commit: " + e.getMessage());
            }
        }
    }

    // Method to update the quantity of an item in the cart
    public boolean updateCartItemQuantity(int cartItemId, int quantity) {
        String query = "UPDATE Cart_Item SET quantity = ? WHERE cart_item_id = ?";
        try {
            System.out.println("Debug - Updating cart item quantity:");
            System.out.println("Debug - Cart Item ID: " + cartItemId);
            System.out.println("Debug - New Quantity: " + quantity);
            System.out.println("Debug - SQL Query: " + query);
            
            try (PreparedStatement ps = connection.prepareStatement(query)) {
                ps.setInt(1, quantity);
                ps.setInt(2, cartItemId);
                
                System.out.println("Debug - Executing update...");
                int affectedRows = ps.executeUpdate();
                System.out.println("Debug - Affected rows: " + affectedRows);
                
                boolean result = affectedRows > 0;
                System.out.println("Debug - Update result: " + result);
                return result;
            }
        } catch (SQLException e) {
            System.out.println("Debug - Error updating cart item quantity: " + e.getMessage());
            System.out.println("Debug - SQL State: " + e.getSQLState());
            System.out.println("Debug - Error Code: " + e.getErrorCode());
            e.printStackTrace();
            return false;
        }
    }

    // Method to delete an item from the cart
    public boolean deleteCartItem(int cartItemId) {
        String query = "DELETE FROM Cart_Item WHERE cart_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error deleting cart item: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Xóa toàn bộ sản phẩm trong giỏ hàng (chỉ xóa CartItem, không xóa Cart)
        public void clearCart(int cartId) {
        String sql = "DELETE FROM Cart_Item WHERE cart_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error clearing cart: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static void main(String[] args) {
        CartDAO cartDAO = new CartDAO();
        int userId = 1; // Assuming user with ID 1 exists for testing

        // 1. Get or create cart
        System.out.println("\n--- Testing getCartByUserId and createCart ---");
        Cart cart = cartDAO.getCartByUserId(userId);
        if (cart == null) {
            System.out.println("No cart found for user " + userId + ". Creating a new cart...");
            int newCartId = cartDAO.createCart(userId);
            if (newCartId != -1) {
                System.out.println("New cart created with ID: " + newCartId);
                cart = cartDAO.getCartByUserId(userId); // Re-fetch the newly created cart
            } else {
                System.out.println("Failed to create cart for user: " + userId);
                return;
            }
        } else {
            System.out.println("Cart found for user " + userId + ", Cart ID: " + cart.getCart_id());
        }

        if (cart == null) {
            System.out.println("Cart is null after creation attempt. Exiting.");
            return;
        }

        int cartId = cart.getCart_id();

        // 2. Add items to cart
        System.out.println("\n--- Testing addOrUpdateCartItem  hú hú hú hú hú---");
        System.out.println("Adding product 2, variant 2, quantity 1...");
        cartDAO.addOrUpdateCartItem(cartId, 2, 2, 1); // product_id=2, variant_id=2, quantity=1
        System.out.println("Adding product 3, variant 3, quantity 2...");
        cartDAO.addOrUpdateCartItem(cartId, 3, 3, 2); // product_id=3, variant_id=3, quantity=2
        System.out.println("Adding product 2, variant 2, quantity 1 (should update existing)...");
        cartDAO.addOrUpdateCartItem(cartId, 2, 2, 1); // Should update quantity for product 2

        // 3. Get all items in cart
        System.out.println("\n--- Testing getCartItemsByCartId (after adding) ---");
        List<CartItem> items = cartDAO.getCartItemsByCartId(cartId);
        if (items.isEmpty()) {
            System.out.println("Cart is empty.");
        } else {
            System.out.println("Items in cart:");
            for (CartItem item : items) {
                System.out.println("  CartItem ID: " + item.getCart_item_id() +
                                   ", Product: " + item.getProduct().getName() +
                                   (item.getProductVariant() != null ? " (Variant: " + item.getProductVariant().getSpec() + ")" : "") +
                                   ", Quantity: " + item.getQuantity() +
                                   ", Price: " + (item.getProductVariant() != null ? item.getProductVariant().getPrice() : item.getProduct().getPrice()) +
                                   ", Image: " + (item.getProduct().getMainImage() != null ? item.getProduct().getMainImage().getImage_url() : "N/A"));
            }
        }

        // Test updateCartItemQuantity
        System.out.println("\n--- Testing updateCartItemQuantity ---");
        
        // First get all cart items to find a valid cart_item_id
        List<CartItem> allItems = cartDAO.getCartItemsByCartId(1); // Replace with actual cart_id
        if (allItems.isEmpty()) {
            System.out.println("No items found in cart. Cannot test updateCartItemQuantity.");
            return;
        }
        
        // Use the first item's ID for testing
        int testCartItemId = allItems.get(0).getCart_item_id();
        System.out.println("Using cart item ID: " + testCartItemId + " for testing");
        
        // Test Case 1: Update quantity of existing item
        int newQuantity = 5;
        System.out.println("\nTest Case 1: Update quantity of existing item");
        System.out.println("Updating cart item ID: " + testCartItemId + " to quantity: " + newQuantity);
        boolean updateResult = cartDAO.updateCartItemQuantity(testCartItemId, newQuantity);
        System.out.println("Update result: " + updateResult);
        
        // Verify the update
        allItems = cartDAO.getCartItemsByCartId(1); // Replace with actual cart_id
        for (CartItem item : allItems) {
            if (item.getCart_item_id() == testCartItemId) {
                System.out.println("Verified quantity after update: " + item.getQuantity());
                break;
            }
        }
        
        // Test Case 2: Update non-existent item
        int nonExistentItemId = 99999;
        System.out.println("\nTest Case 2: Update non-existent item");
        System.out.println("Attempting to update non-existent cart item ID: " + nonExistentItemId);
        boolean nonExistentResult = cartDAO.updateCartItemQuantity(nonExistentItemId, 1);
        System.out.println("Update result for non-existent item: " + nonExistentResult);
        
        // Test Case 3: Update with zero quantity
        System.out.println("\nTest Case 3: Update with zero quantity");
        System.out.println("Attempting to update cart item ID: " + testCartItemId + " to quantity: 0");
        boolean zeroQuantityResult = cartDAO.updateCartItemQuantity(testCartItemId, 0);
        System.out.println("Update result for zero quantity: " + zeroQuantityResult);
        
        // Test Case 4: Update with negative quantity
        System.out.println("\nTest Case 4: Update with negative quantity");
        System.out.println("Attempting to update cart item ID: " + testCartItemId + " to quantity: -1");
        boolean negativeQuantityResult = cartDAO.updateCartItemQuantity(testCartItemId, -1);
        System.out.println("Update result for negative quantity: " + negativeQuantityResult);
        
        // Test Case 5: Update with large quantity
        System.out.println("\nTest Case 5: Update with large quantity");
        System.out.println("Attempting to update cart item ID: " + testCartItemId + " to quantity: 999999");
        boolean largeQuantityResult = cartDAO.updateCartItemQuantity(testCartItemId, 999999);
        System.out.println("Update result for large quantity: " + largeQuantityResult);
        
        // Verify final state
        System.out.println("\nFinal state of cart item:");
        allItems = cartDAO.getCartItemsByCartId(1); // Replace with actual cart_id
        for (CartItem item : allItems) {
            if (item.getCart_item_id() == testCartItemId) {
                System.out.println("Final quantity: " + item.getQuantity());
                break;
            }
        }

        // 5. Delete an item
        System.out.println("\n--- Testing deleteCartItem ---");
        if (items.size() > 1) { // Ensure there's at least one item to delete after possible update test
            // Find a suitable item to delete, maybe the one with variant 1 (product 2) if it exists
            int itemToDeleteId = -1;
            for(CartItem item : items) {
                if (item.getProduct().getProduct_id() == 3 && item.getVariant_id() == 3) {
                    itemToDeleteId = item.getCart_item_id();
                    break;
                }
            }

            if (itemToDeleteId != -1) {
                System.out.println("Deleting CartItem ID: " + itemToDeleteId + " (Product ID 3, Variant ID 3)...");
                boolean deleted = cartDAO.deleteCartItem(itemToDeleteId);
                System.out.println("Delete successful: " + deleted);

                // Verify delete
                System.out.println("\n--- Verifying delete (getCartItemsByCartId final) ---");
                items = cartDAO.getCartItemsByCartId(cartId);
                if (items.isEmpty()) {
                    System.out.println("Cart is empty after deletion.");
                } else {
                    System.out.println("Items remaining in cart:");
                    for (CartItem item : items) {
                        System.out.println("  CartItem ID: " + item.getCart_item_id() +
                                           ", Product: " + item.getProduct().getName() +
                                           ", Quantity: " + item.getQuantity());
                    }
                }
            } else {
                System.out.println("Could not find item with Product ID 3, Variant ID 3 to delete.");
            }
        } else {
            System.out.println("Not enough items in cart to test deletion (need at least 2).");
        }

        // 6. Test clearCart
        System.out.println("\n--- Testing clearCart ---");
        cartDAO.clearCart(cartId);
        List<CartItem> itemsAfterClear = cartDAO.getCartItemsByCartId(cartId);
        if (itemsAfterClear.isEmpty()) {
            System.out.println("✅ Cart cleared successfully. No items left in cart.");
        } else {
            System.out.println("❌ Cart not cleared. Items remaining:");
            for (CartItem item : itemsAfterClear) {
                System.out.println("  CartItem ID: " + item.getCart_item_id() +
                                   ", Product: " + item.getProduct().getName() +
                                   ", Quantity: " + item.getQuantity());
            }
        }
    }

} 