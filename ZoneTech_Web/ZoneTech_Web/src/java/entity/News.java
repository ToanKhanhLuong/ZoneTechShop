package entity;

public class News {
    private int id;
    private String title;
    private String content;
    private String createdAt;
    private String updatedAt;
    private String imageUrl;
    private String shortDescription;
    private String category;
    private String author;
    private String status;

    public News() {
    }

    public News(int id, String title, String content, String createdAt, String updatedAt, String imageUrl, String shortDescription, String category, String author, String status) {
        this.id = id;
        this.title = title;
        this.content = content;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.imageUrl = imageUrl;
        this.shortDescription = shortDescription;
        this.category = category;
        this.author = author;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    public String getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(String updatedAt) {
        this.updatedAt = updatedAt;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getShortDescription() {
        return shortDescription;
    }

    public void setShortDescription(String shortDescription) {
        this.shortDescription = shortDescription;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "News{" +
                "id=" + id +
                ", title=" + title +
                ", content=" + content +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                ", imageUrl=" + imageUrl +
                ", shortDescription=" + shortDescription +
                ", category=" + category +
                ", author=" + author +
                ", status=" + status +
                '}';
    }
} 