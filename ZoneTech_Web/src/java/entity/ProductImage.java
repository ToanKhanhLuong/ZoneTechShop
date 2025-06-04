package entity;

public class ProductImage {
    private int imageId;
    private int productId;
    private String imageUrl;
    private boolean isMain;
    
    // Reference to Product entity
    private Product product;
    
    public ProductImage() {
    }
    
    public ProductImage(int imageId, int productId, String imageUrl, boolean isMain) {
        this.imageId = imageId;
        this.productId = productId;
        this.imageUrl = imageUrl;
        this.isMain = isMain;
    }
    
    public int getImageId() {
        return imageId;
    }
    
    public void setImageId(int imageId) {
        this.imageId = imageId;
    }
    
    public int getProductId() {
        return productId;
    }
    
    public void setProductId(int productId) {
        this.productId = productId;
    }
    
    public String getImageUrl() {
        return imageUrl;
    }
    
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }
    
    public boolean isIsMain() {
        return isMain;
    }
    
    public void setIsMain(boolean isMain) {
        this.isMain = isMain;
    }
    
    public Product getProduct() {
        return product;
    }
    
    public void setProduct(Product product) {
        this.product = product;
    }
    
    @Override
    public String toString() {
        return "ProductImage{" + "imageId=" + imageId + 
               ", productId=" + productId + 
               ", imageUrl=" + imageUrl + 
               ", isMain=" + isMain + '}';
    }
} 