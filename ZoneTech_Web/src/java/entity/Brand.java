package entity;

public class Brand {
    private int brand_id;
    private String name;
    private String description;

    

    // Constructor
    public Brand(int brand_id, String name, String description) {
        this.brand_id = brand_id;
        this.name = name;
        this.description = description;
    }

    // Getters and Setters
    public int getBrand_id() {
        return brand_id;
    }

    public void setBrand_id(int brand_id) {
        this.brand_id = brand_id;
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

    @Override
    public String toString() {
        return "Brand{" +
               "brand_id=" + brand_id +
               ", name='" + name + '\'' +
               ", description='" + description + '\'' +
               '}';
    }
} 