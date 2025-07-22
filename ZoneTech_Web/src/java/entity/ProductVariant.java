package entity;

import java.util.List;
import entity.ProductSpec;

public class ProductVariant {
    private int variantId;
    private int productId;
    private String spec;
    private int stock;
    private double price;
    
    // Reference to Product entity
    private Product product;
    
    private List<ProductSpec> specs;
    
    public ProductVariant() {
    }
    
    public ProductVariant(int variantId, int productId, String spec, int stock, double price) {
        this.variantId = variantId;
        this.productId = productId;
        this.spec = spec;
        this.stock = stock;
        this.price = price;
    }
    
    public int getVariantId() {
        return variantId;
    }
    
    public void setVariantId(int variantId) {
        this.variantId = variantId;
    }
    
    public int getProductId() {
        return productId;
    }
    
    public void setProductId(int productId) {
        this.productId = productId;
    }
    
    public String getSpec() {
        return spec;
    }
    
    public void setSpec(String spec) {
        this.spec = spec;
    }
    
    public int getStock() {
        return stock;
    }
    
    public void setStock(int stock) {
        this.stock = stock;
    }
    
    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }
    
    public Product getProduct() {
        return product;
    }
    
    public void setProduct(Product product) {
        this.product = product;
    }
    
    public List<ProductSpec> getSpecs() {
        return specs;
    }
    
    public void setSpecs(List<ProductSpec> specs) {
        this.specs = specs;
    }
    
    @Override
    public String toString() {
        return "ProductVariant{" + "variantId=" + variantId + 
               ", productId=" + productId + 
               ", spec=" + spec + 
               ", stock=" + stock + 
               ", price=" + price + '}';
    }
} 