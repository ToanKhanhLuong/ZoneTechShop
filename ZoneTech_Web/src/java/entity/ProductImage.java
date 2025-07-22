package entity;

public class ProductImage {
    private int image_id;
    private int product_id;
    private String image_url;
    private boolean is_main;

    // Constructor
    public ProductImage(int image_id, int product_id, String image_url, boolean is_main) {
        this.image_id = image_id;
        this.product_id = product_id;
        this.image_url = image_url;
        this.is_main = is_main;
    }

    // Getters and Setters
    public int getImage_id() {
        return image_id;
    }

    public void setImage_id(int image_id) {
        this.image_id = image_id;
    }

    public int getProduct_id() {
        return product_id;
    }

    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }

    public String getImage_url() {
        return image_url;
    }

    public void setImage_url(String image_url) {
        this.image_url = image_url;
    }

    public boolean isIs_main() {
        return is_main;
    }

    public void setIs_main(boolean is_main) {
        this.is_main = is_main;
    }

    @Override
    public String toString() {
        return "ProductImage{" +
               "image_id=" + image_id +
               ", product_id=" + product_id +
               ", image_url='" + image_url + '\'' +
               ", is_main=" + is_main +
               '}';
    }
} 