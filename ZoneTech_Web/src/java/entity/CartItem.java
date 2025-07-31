package entity;

import entity.Product;
import entity.ProductVariant;

public class CartItem {
    private int cart_item_id;
    private int cart_id;
    private int product_id;
    private int variant_id;
    private int quantity;

    // Additional fields for displaying in JSP
    private Product product;
    private ProductVariant productVariant;
    private boolean outOfStock; // Thêm field để đánh dấu sản phẩm hết hàng

    public CartItem() {
    }

    public CartItem(int cart_item_id, int cart_id, int product_id, int variant_id, int quantity) {
        this.cart_item_id = cart_item_id;
        this.cart_id = cart_id;
        this.product_id = product_id;
        this.variant_id = variant_id;
        this.quantity = quantity;
    }

    // Getters and Setters
    public int getCart_item_id() {
        return cart_item_id;
    }

    public void setCart_item_id(int cart_item_id) {
        this.cart_item_id = cart_item_id;
    }

    public int getCart_id() {
        return cart_id;
    }

    public void setCart_id(int cart_id) {
        this.cart_id = cart_id;
    }

    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }

    public int getVariant_id() {
        return variant_id;
    }

    public void setVariant_id(int variant_id) {
        this.variant_id = variant_id;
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

    public boolean isOutOfStock() {
        return outOfStock;
    }

    public void setOutOfStock(boolean outOfStock) {
        this.outOfStock = outOfStock;
    }

    @Override
    public String toString() {
        return "CartItem{" +
               "cart_item_id=" + cart_item_id +
               ", cart_id=" + cart_id +
               ", product_id=" + product_id +
               ", variant_id=" + variant_id +
               ", quantity=" + quantity +
               ", product=" + (product != null ? product.getName() : "null") +
               ", productVariant=" + (productVariant != null ? productVariant.getSpec() : "null") +
               ", outOfStock=" + outOfStock +
               '}' ;
    }
} 