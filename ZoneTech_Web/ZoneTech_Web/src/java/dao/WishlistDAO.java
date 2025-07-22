/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dal.DBContext;
import entity.Wishlist;
import entity.WishlistItem;
import entity.Product;
import entity.ProductImage;
import entity.ProductVariant;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author admin
 */
public class WishlistDAO extends DBContext {

    // Method to get a user's wishlist or create a new one if it doesn't exist
    public Wishlist getWishlistByUserId(int userId) {
        String query = "SELECT wishlist_id, user_id, name, created_at FROM Wishlist WHERE user_id = ?";
        Wishlist wishlist = null;
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    wishlist = new Wishlist();
                    wishlist.setWishlist_id(rs.getInt("wishlist_id"));
                    wishlist.setUser_id(rs.getInt("user_id"));
                    wishlist.setName(rs.getString("name"));
                    wishlist.setCreated_at(rs.getDate("created_at"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error getting wishlist by user ID: " + e.getMessage());
            e.printStackTrace();
        }
        return wishlist;
    }

    // Method to create a new wishlist for a user
    public int createWishlist(int userId) {
        String query = "INSERT INTO Wishlist (user_id, name, created_at) VALUES (?, 'My Wishlist', GETDATE())";
        int wishlistId = -1;
        try {
            System.out.println("Debug - Creating wishlist for user ID: " + userId);
            connection.setAutoCommit(false);
            
            try (PreparedStatement ps = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, userId);
                int affectedRows = ps.executeUpdate();
                System.out.println("Debug - Affected rows: " + affectedRows);
                
                if (affectedRows > 0) {
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) {
                            wishlistId = rs.getInt(1);
                            System.out.println("Debug - New wishlist created with ID: " + wishlistId);
                        }
                    }
                }
            }
            
            connection.commit();
            System.out.println("Debug - Wishlist creation transaction committed");
            return wishlistId;
        } catch (SQLException e) {
            try {
                connection.rollback();
                System.out.println("Debug - Wishlist creation transaction rolled back");
            } catch (SQLException ex) {
                System.out.println("Debug - Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Debug - Error creating wishlist: " + e.getMessage());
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

    // Method to get all items in a wishlist
    public List<WishlistItem> getWishlistItemsByWishlistId(int wishlistId) {
        List<WishlistItem> wishlistItems = new ArrayList<>();
        String query = "SELECT wi.wishlist_item_id, wi.wishlist_id, wi.variant_id, wi.added_at, wi.note, wi.quantity, " +
                       "p.product_id, p.name AS product_name, p.price AS product_price, " +
                       "pi.image_url AS product_image_url, pi.image_id AS product_image_id, pi.is_main AS product_image_is_main, " +
                       "pv.spec AS variant_spec, pv.price AS variant_price " +
                       "FROM Wishlist_Item wi " +
                       "JOIN ProductVariant pv ON wi.variant_id = pv.variant_id " +
                       "JOIN Product p ON pv.product_id = p.product_id " +
                       "LEFT JOIN ProductImage pi ON p.product_id = pi.product_id AND pi.is_main = 1 " +
                       "WHERE wi.wishlist_id = ?";

        System.out.println("Debug - Getting wishlist items for wishlist ID: " + wishlistId);

        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, wishlistId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    WishlistItem item = new WishlistItem();
                    item.setWishlist_item_id(rs.getInt("wishlist_item_id"));
                    item.setWishlist_id(rs.getInt("wishlist_id"));
                    item.setVariant_id(rs.getInt("variant_id"));
                    item.setAdded_at(rs.getDate("added_at"));
                    item.setNote(rs.getString("note"));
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

                    // Set ProductVariant details
                    ProductVariant variant = new ProductVariant();
                    variant.setVariantId(rs.getInt("variant_id"));
                    variant.setSpec(rs.getString("variant_spec"));
                    variant.setPrice(rs.getDouble("variant_price"));
                    item.setProductVariant(variant);
                    
                    wishlistItems.add(item);
                    System.out.println("Debug - Added item to list: " + item.getProduct().getName() + " - Quantity: " + item.getQuantity());
                }
            }
        } catch (SQLException e) {
            System.out.println("Debug - Error getting wishlist items: " + e.getMessage());
            e.printStackTrace();
        }
        System.out.println("Debug - Total items retrieved: " + wishlistItems.size());
        return wishlistItems;
    }

    // Method to add a new item to the wishlist
    public boolean addWishlistItem(int wishlistId, int variantId, String note, int quantity) {
        String insertQuery = "INSERT INTO Wishlist_Item (wishlist_id, variant_id, added_at, note, quantity) VALUES (?, ?, GETDATE(), ?, ?)";

        try {
            System.out.println("Debug - Adding wishlist item:");
            System.out.println("Debug - Wishlist ID: " + wishlistId);
            System.out.println("Debug - Variant ID: " + variantId);
            System.out.println("Debug - Note: " + note);
            System.out.println("Debug - Quantity: " + quantity);

            // Validate inputs
            if (wishlistId <= 0 || variantId <= 0 || quantity <= 0) {
                System.out.println("Debug - Invalid input parameters");
                return false;
            }

            connection.setAutoCommit(false);

            try (PreparedStatement insertPs = connection.prepareStatement(insertQuery)) {
                insertPs.setInt(1, wishlistId);
                insertPs.setInt(2, variantId);
                insertPs.setString(3, note);
                insertPs.setInt(4, quantity);
                int insertedRows = insertPs.executeUpdate();
                if (insertedRows == 0) {
                    throw new SQLException("Failed to insert wishlist item");
                }
            }
            
            connection.commit();
            System.out.println("Debug - Wishlist item addition transaction committed");
            return true;
        } catch (SQLException e) {
            try {
                connection.rollback();
                System.out.println("Debug - Wishlist item addition transaction rolled back");
            } catch (SQLException ex) {
                System.out.println("Debug - Error rolling back transaction: " + ex.getMessage());
            }
            System.out.println("Debug - Error adding wishlist item: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                connection.setAutoCommit(true);
            } catch (SQLException e) {
                System.out.println("Debug - Error resetting auto-commit: " + e.getMessage());
            }
        }
    }

    // Method to update wishlist item quantity
    public boolean updateWishlistItemQuantity(int wishlistItemId, int quantity) {
        String query = "UPDATE Wishlist_Item SET quantity = ? WHERE wishlist_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, quantity);
            ps.setInt(2, wishlistItemId);
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            System.out.println("Error updating wishlist item quantity: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Method to update wishlist item note
    public boolean updateWishlistItemNote(int wishlistItemId, String note) {
        String query = "UPDATE Wishlist_Item SET note = ? WHERE wishlist_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, note);
            ps.setInt(2, wishlistItemId);
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            System.out.println("Error updating wishlist item note: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Method to delete a wishlist item
    public boolean deleteWishlistItem(int wishlistItemId) {
        String query = "DELETE FROM Wishlist_Item WHERE wishlist_item_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, wishlistItemId);
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            System.out.println("Error deleting wishlist item: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Method to check if a variant is already in user's wishlist
    public boolean isVariantInWishlist(int wishlistId, int variantId) {
        String query = "SELECT COUNT(*) FROM Wishlist_Item WHERE wishlist_id = ? AND variant_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, wishlistId);
            ps.setInt(2, variantId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error checking if variant is in wishlist: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
}
