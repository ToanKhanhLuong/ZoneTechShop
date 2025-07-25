
package entity;

import java.sql.Date;
import java.util.List;
import entity.Brand;
import entity.Category;
import entity.ProductImage;
import entity.ProductVariant;

public class Product {
    private int product_id;
    private String name;
    private String description;
    private double price;
    private int stock;
    private int soldQuantity; // Số lượng đã bán
    private int category_id;
    private int brand_id;
    private int supplier_id;
    private Date manufacture_date;
    private int warranty_period;
    private String origin;
    private java.util.Date importDate;
    public int getSoldQuantity() {
        return soldQuantity;
    }

    public void setSoldQuantity(int soldQuantity) {
        this.soldQuantity = soldQuantity;
    }

    // Related entities
    private Category category;
    private Brand brand;
    private ProductImage mainImage;
    private List<ProductImage> images;
    private List<ProductVariant> variants;

    // Constructor
    public Product(int product_id, String name, String description, double price, int stock, 
                  int category_id, int brand_id, int supplier_id, Date manufacture_date, 
                  int warranty_period, String origin, Category category, Brand brand, 
                  ProductImage mainImage) {
        this.product_id = product_id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.stock = stock;
        this.category_id = category_id;
        this.brand_id = brand_id;
        this.supplier_id = supplier_id;
        this.manufacture_date = manufacture_date;
        this.warranty_period = warranty_period;
        this.origin = origin;
        this.category = category;
        this.brand = brand;
        this.mainImage = mainImage;
    }

    // Default constructor
    public Product() {
    }

    // Getters and Setters
    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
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

    public int getCategory_id() {
        return category_id;
    }

    public void setCategory_id(int category_id) {
        this.category_id = category_id;
    }

    public int getBrand_id() {
        return brand_id;
    }

    public void setBrand_id(int brand_id) {
        this.brand_id = brand_id;
    }

    public int getSupplier_id() {
        return supplier_id;
    }

    public void setSupplier_id(int supplier_id) {
        this.supplier_id = supplier_id;
    }

    public Date getManufacture_date() {
        return manufacture_date;
    }

    public void setManufacture_date(Date manufacture_date) {
        this.manufacture_date = manufacture_date;
    }

    public int getWarranty_period() {
        return warranty_period;
    }

    public void setWarranty_period(int warranty_period) {
        this.warranty_period = warranty_period;
    }

    public String getOrigin() {
        return origin;
    }

    public void setOrigin(String origin) {
        this.origin = origin;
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

    public ProductImage getMainImage() {
        return mainImage;
    }

    public void setMainImage(ProductImage mainImage) {
        this.mainImage = mainImage;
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

    public java.util.Date getImportDate() { return importDate; }
    public void setImportDate(java.util.Date importDate) { this.importDate = importDate; }

    @Override
    public String toString() {
        return "Product{" +
               "product_id=" + product_id +
               ", name='" + name + '\'' +
               ", description='" + description + '\'' +
               ", price=" + price +
               ", stock=" + stock +
               ", soldQuantity=" + soldQuantity +
               ", category_id=" + category_id +
               ", brand_id=" + brand_id +
               ", supplier_id=" + supplier_id +
               ", manufacture_date=" + manufacture_date +
               ", warranty_period=" + warranty_period +
               ", origin='" + origin + '\'' +
               ", category=" + category +
               ", brand=" + brand +
               ", mainImage=" + mainImage +
               ", images=" + images +
               ", variants=" + variants +
               '}';
    }
} 