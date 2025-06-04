package entity;

import java.sql.Date;
import java.util.List;

public class Product {
    private int productId;
    private String name;
    private String description;
    private double price;
    private int stock;
    private int categoryId;
    private int brandId;
    private int supplierId;
    private Date manufactureDate;
    private int warrantyPeriod;
    private String origin;
    
    // Additional fields for display
    private String categoryName;
    private String brandName;
    private String supplierName;
    
    // Reference objects for foreign keys
    private Category category;
    private Brand brand;
    private Supplier supplier;
    
    // Lists for images and variants
    private List<ProductImage> images;
    private List<ProductVariant> variants;
    
    public Product() {
    }
    
    public Product(int productId, String name, String description, double price, int stock, 
            int categoryId, int brandId, int supplierId, Date manufactureDate, 
            int warrantyPeriod, String origin) {
        this.productId = productId;
        this.name = name;
        this.description = description;
        this.price = price;
        this.stock = stock;
        this.categoryId = categoryId;
        this.brandId = brandId;
        this.supplierId = supplierId;
        this.manufactureDate = manufactureDate;
        this.warrantyPeriod = warrantyPeriod;
        this.origin = origin;
    }
    
    public int getProductId() {
        return productId;
    }
    
    public void setProductId(int productId) {
        this.productId = productId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }
    
    public int getStock() {
        return stock;
    }
    
    public void setStock(int stock) {
        this.stock = stock;
    }
    
    public int getCategoryId() {
        return categoryId;
    }
    
    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }
    
    public int getBrandId() {
        return brandId;
    }
    
    public void setBrandId(int brandId) {
        this.brandId = brandId;
    }
    
    public int getSupplierId() {
        return supplierId;
    }
    
    public void setSupplierId(int supplierId) {
        this.supplierId = supplierId;
    }
    
    public Date getManufactureDate() {
        return manufactureDate;
    }
    
    public void setManufactureDate(Date manufactureDate) {
        this.manufactureDate = manufactureDate;
    }
    
    public int getWarrantyPeriod() {
        return warrantyPeriod;
    }
    
    public void setWarrantyPeriod(int warrantyPeriod) {
        this.warrantyPeriod = warrantyPeriod;
    }
    
    public String getOrigin() {
        return origin;
    }
    
    public void setOrigin(String origin) {
        this.origin = origin;
    }
    
    public String getCategoryName() {
        return categoryName;
    }
    
    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }
    
    public String getBrandName() {
        return brandName;
    }
    
    public void setBrandName(String brandName) {
        this.brandName = brandName;
    }
    
    public String getSupplierName() {
        return supplierName;
    }
    
    public void setSupplierName(String supplierName) {
        this.supplierName = supplierName;
    }
    
    public Category getCategory() {
        return category;
    }
    
    public void setCategory(Category category) {
        this.category = category;
    }
    
    public Brand getBrand() {
        return brand;
    }
    
    public void setBrand(Brand brand) {
        this.brand = brand;
    }
    
    public Supplier getSupplier() {
        return supplier;
    }
    
    public void setSupplier(Supplier supplier) {
        this.supplier = supplier;
    }
    
    public List<ProductImage> getImages() {
        return images;
    }
    
    public void setImages(List<ProductImage> images) {
        this.images = images;
    }
    
    public List<ProductVariant> getVariants() {
        return variants;
    }
    
    public void setVariants(List<ProductVariant> variants) {
        this.variants = variants;
    }
    
    @Override
    public String toString() {
        return "Product{" + "productId=" + productId + 
               ", name=" + name + 
               ", description=" + description + 
               ", price=" + price + 
               ", stock=" + stock + 
               ", categoryId=" + categoryId + 
               ", brandId=" + brandId + 
               ", supplierId=" + supplierId + 
               ", manufactureDate=" + manufactureDate + 
               ", warrantyPeriod=" + warrantyPeriod + 
               ", origin=" + origin + 
               ", images=" + images + 
               ", variants=" + variants + '}';
    }
} 