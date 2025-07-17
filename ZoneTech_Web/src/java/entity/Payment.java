package entity;

import java.sql.Date;

public class Payment {
    private int paymentId;
    private int userId;
    private int orderId;
    private Date paymentDate;
    private String transactionId;
    private double amount;
    private int paymentMethodId; // 1: VNPay, 2: COD, etc.
    private String paymentStatus; // Pending, Success, Failed

    public Payment() {
    }

    public Payment(int userId, int orderId, String transactionId, double amount, int paymentMethodId, String paymentStatus) {
        this.userId = userId;
        this.orderId = orderId;
        this.transactionId = transactionId;
        this.amount = amount;
        this.paymentMethodId = paymentMethodId;
        this.paymentStatus = paymentStatus;
        this.paymentDate = new Date(System.currentTimeMillis());
    }

    // Getters and Setters
    public int getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(int paymentId) {
        this.paymentId = paymentId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public int getPaymentMethodId() {
        return paymentMethodId;
    }

    public void setPaymentMethodId(int paymentMethodId) {
        this.paymentMethodId = paymentMethodId;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public Date getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(Date paymentDate) {
        this.paymentDate = paymentDate;
    }

    public Date getCreatedAt() {
        return paymentDate; // Alias cho paymentDate
    }

    public void setCreatedAt(Date createdAt) {
        this.paymentDate = createdAt; // Alias cho paymentDate
    }
} 