package entity;

public class NewsCategory {
    private int newsCategoryID;
    private String categoryName;
    private String description;
    private String image;

    public NewsCategory() {
    }

    public NewsCategory(int newsCategoryID, String categoryName, String description, String image) {
        this.newsCategoryID = newsCategoryID;
        this.categoryName = categoryName;
        this.description = description;
        this.image = image;
    }

    public NewsCategory(int newsCategoryID, String categoryName) {
        this.newsCategoryID = newsCategoryID;
        this.categoryName = categoryName;
    }

    public int getNewsCategoryID() {
        return newsCategoryID;
    }

    public void setNewsCategoryID(int newsCategoryID) {
        this.newsCategoryID = newsCategoryID;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }
} 