package entity;
import java.util.Date;


public class News {
    private int newsID;
    private String title;
    private String content;
    private String image;
    private Date createdAt;
    private Date updatedAt;
    private int authorID;
    private int status;
    private int newsCategoryID;
    private String categoryName;
    private String categoryDescription;
    private String categoryImage;

    // Default constructor
    public News() {
    }

    public News(int newsID, String title, String content, String image, Date createdAt, Date updatedAt, int authorID, int status, int newsCategoryID, String categoryName) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.image = image;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.authorID = authorID;
        this.status = status;
        this.newsCategoryID = newsCategoryID;
        this.categoryName = categoryName;
    }

    public News(int newsID, String title, String content, String image, Date createdAt, Date updatedAt, int authorID, int status, int newsCategoryID) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.image = image;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.authorID = authorID;
        this.status = status;
        this.newsCategoryID = newsCategoryID;
    }

    public News(int newsID, String title, String content, String image, Date createdAt, Date updatedAt, int authorID, int status, int newsCategoryID, String categoryName, String categoryDescription, String categoryImage) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.image = image;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.authorID = authorID;
        this.status = status;
        this.newsCategoryID = newsCategoryID;
        this.categoryName = categoryName;
        this.categoryDescription = categoryDescription;
        this.categoryImage = categoryImage;
    }

    public News(int newsID, String title, String image, int status) {
        this.newsID = newsID;
        this.title = title;
        this.image = image;
        this.status = status;
    }

    public News(int newsID, String title, String content, String image, Date createdAt, Date updatedAt, int status, int newsCategoryID) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.image = image;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.status = status;
        this.newsCategoryID = newsCategoryID;
    }

    public News(int newsID, String title, String content, String image, int status, int categoryID) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.image = image;
        this.status = status;
        this.newsCategoryID = categoryID;
    }

    public News(int newsID, String title, String image, Date createdAt) {
        this.newsID = newsID;
        this.title = title;
        this.image = image;
        this.createdAt = createdAt;
    }

    public News(String title, String content, String image, int status, int newsCategoryID) {
        this.title = title;
        this.content = content;
        this.image = image;
        this.status = status;
        this.newsCategoryID = newsCategoryID;
    }

    public int getNewsID() {
        return newsID;
    }

    public void setNewsID(int newsID) {
        this.newsID = newsID;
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

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    public int getAuthorID() {
        return authorID;
    }

    public void setAuthorID(int authorID) {
        this.authorID = authorID;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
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

    public String getCategoryDescription() {
        return categoryDescription;
    }

    public void setCategoryDescription(String categoryDescription) {
        this.categoryDescription = categoryDescription;
    }

    public String getCategoryImage() {
        return categoryImage;
    }

    public void setCategoryImage(String categoryImage) {
        this.categoryImage = categoryImage;
    }
}
