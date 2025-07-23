package entity;

import java.sql.Timestamp;

public class Feedback {
    private int id;
    private int designRating;
    private int overallRating;
    private String comment;
    private String contactInfo;
    private String visitPurpose;
    private String goalAchieved;
    private String visitFrequency;
    private String imageUrl;
    private Timestamp submittedAt;
    private int rating;

    // Constructors
    public Feedback() {}

    public Feedback(int designRating, int overallRating, String comment, String contactInfo,
                    String visitPurpose, String goalAchieved, String visitFrequency) {
        this.designRating = designRating;
        this.overallRating = overallRating;
        this.comment = comment;
        this.contactInfo = contactInfo;
        this.visitPurpose = visitPurpose;
        this.goalAchieved = goalAchieved;
        this.visitFrequency = visitFrequency;
    }

    // Getters & Setters
    
    // (Auto-generate or implement manually as needed)
    // ...

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getDesignRating() {
        return designRating;
    }

    public void setDesignRating(int designRating) {
        this.designRating = designRating;
    }

    public int getOverallRating() {
        return overallRating;
    }

    public void setOverallRating(int overallRating) {
        this.overallRating = overallRating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public String getContactInfo() {
        return contactInfo;
    }

    public void setContactInfo(String contactInfo) {
        this.contactInfo = contactInfo;
    }

    public String getVisitPurpose() {
        return visitPurpose;
    }

    public void setVisitPurpose(String visitPurpose) {
        this.visitPurpose = visitPurpose;
    }

    public String getGoalAchieved() {
        return goalAchieved;
    }

    public void setGoalAchieved(String goalAchieved) {
        this.goalAchieved = goalAchieved;
    }

    public String getVisitFrequency() {
        return visitFrequency;
    }

    public void setVisitFrequency(String visitFrequency) {
        this.visitFrequency = visitFrequency;
    }

    public String getImageUrl() {
        return imageUrl;
    }
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public Timestamp getSubmittedAt() {
        return submittedAt;
    }

    public void setSubmittedAt(Timestamp submittedAt) {
        this.submittedAt = submittedAt;
    }

    public int getRating() {
        return rating;
    }
    public void setRating(int rating) {
        this.rating = rating;
    }
}
