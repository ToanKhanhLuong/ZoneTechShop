package entity;

import java.sql.Timestamp;

public class ProductReviewArticle {
    private int review_id;
    private int product_id;
    private int user_id;
    private String title;
    private String summary;
    private String content;
    private String image_url;
    private Timestamp created_at;
    private String review_type;
    private String authorName; // join từ Users

    public ProductReviewArticle() {}

    public ProductReviewArticle(int review_id, int product_id, int user_id, String title, String summary, String content, String image_url, Timestamp created_at, String review_type, String authorName) {
        this.review_id = review_id;
        this.product_id = product_id;
        this.user_id = user_id;
        this.title = title;
        this.summary = summary;
        this.content = content;
        this.image_url = image_url;
        this.created_at = created_at;
        this.review_type = review_type;
        this.authorName = authorName;
    }

    public int getReview_id() {
        return review_id;
    }
    public void setReview_id(int review_id) {
        this.review_id = review_id;
    }
    public int getProduct_id() {
        return product_id;
    }
    public void setProduct_id(int product_id) {
        this.product_id = product_id;
    }
    public int getUser_id() {
        return user_id;
    }
    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public String getSummary() {
        return summary;
    }
    public void setSummary(String summary) {
        this.summary = summary;
    }
    public String getContent() {
        return content;
    }
    public void setContent(String content) {
        this.content = content;
    }
    public String getImage_url() {
        return image_url;
    }
    public void setImage_url(String image_url) {
        this.image_url = image_url;
    }
    public Timestamp getCreated_at() {
        return created_at;
    }
    public void setCreated_at(Timestamp created_at) {
        this.created_at = created_at;
    }
    public String getReview_type() {
        return review_type;
    }
    public void setReview_type(String review_type) {
        this.review_type = review_type;
    }
    public String getAuthorName() {
        return authorName;
    }
    public void setAuthorName(String authorName) {
        this.authorName = authorName;
    }
} 