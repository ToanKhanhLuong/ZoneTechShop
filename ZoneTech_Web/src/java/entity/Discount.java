package entity;


import java.sql.Date;

public class Discount {
    private int discount_id;
    private Date startDate;
    private Date endDate;
    private String discountType;
    private String condition;
    private double amount;
    private int promotion_id;

    // Constructor m?c ??nh
    public Discount() {
    }

    // Constructor ??y ?? tham s?
    public Discount(int discount_id, Date startDate, Date endDate, String discountType, String condition, double amount, int promotion_id) {
        this.discount_id = discount_id;
        this.startDate = startDate;
        this.endDate = endDate;
        this.discountType = discountType;
        this.condition = condition;
        this.amount = amount;
        this.promotion_id = promotion_id;
    }

    // Getters and Setters
    public int getDiscount_id() {
        return discount_id;
    }

    public void setDiscount_id(int discount_id) {
        this.discount_id = discount_id;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public String getDiscountType() {
        return discountType;
    }

    public void setDiscountType(String discountType) {
        this.discountType = discountType;
    }

    public String getCondition() {
        return condition;
    }

    public void setCondition(String condition) {
        this.condition = condition;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public int getPromotion_id() {
        return promotion_id;
    }

    public void setPromotion_id(int promotion_id) {
        this.promotion_id = promotion_id;
    }

    @Override
    public String toString() {
        return "Discount{" + 
               "discount_id=" + discount_id + 
               ", startDate=" + startDate + 
               ", endDate=" + endDate + 
               ", discountType='" + discountType + '\'' + 
               ", condition='" + condition + '\'' + 
               ", amount=" + amount + 
               ", promotion_id=" + promotion_id + 
               '}';
    }
} 