package entity;

import java.sql.Date;

public class WishlistItem {
    private int wishlist_item_id;
    private int wishlist_id;
    private int variant_id;
    private Date added_at;
    private String note;
    private int quantity;
    
    // Additional fields for display
    private Product product;
    private ProductVariant productVariant;
    private ProductImage mainImage;

    public WishlistItem() {
    }

    public WishlistItem(int wishlist_item_id, int wishlist_id, int variant_id, Date added_at, String note, int quantity) {
        this.wishlist_item_id = wishlist_item_id;
        this.wishlist_id = wishlist_id;
        this.variant_id = variant_id;
        this.added_at = added_at;
        this.note = note;
        this.quantity = quantity;
    }

    public int getWishlist_item_id() {
        return wishlist_item_id;
    }

    public void setWishlist_item_id(int wishlist_item_id) {
        this.wishlist_item_id = wishlist_item_id;
    }

    public int getWishlist_id() {
        return wishlist_id;
    }

    public void setWishlist_id(int wishlist_id) {
        this.wishlist_id = wishlist_id;
    }

    public int getVariant_id() {
        return variant_id;
    }

    public void setVariant_id(int variant_id) {
        this.variant_id = variant_id;
    }

    public Date getAdded_at() {
        return added_at;
    }

    public void setAdded_at(Date added_at) {
        this.added_at = added_at;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public ProductVariant getProductVariant() {
        return productVariant;
    }

    public void setProductVariant(ProductVariant productVariant) {
        this.productVariant = productVariant;
    }

    public ProductImage getMainImage() {
        return mainImage;
    }

    public void setMainImage(ProductImage mainImage) {
        this.mainImage = mainImage;
    }

    @Override
    public String toString() {
        return "WishlistItem{" + "wishlist_item_id=" + wishlist_item_id + ", wishlist_id=" + wishlist_id + ", variant_id=" + variant_id + ", added_at=" + added_at + ", note=" + note + ", quantity=" + quantity + '}';
    }
} 