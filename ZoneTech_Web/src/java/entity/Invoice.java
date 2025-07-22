package entity;

import java.util.Date;

public class Invoice {
    private int invoiceId;
    private int orderId;
    private int userId;
    private String userName;
    private Date invoiceDate;
    private int paymentMethodId;
    private String paymentMethodName;
    private double totalAmount;
    private String status;

    public Invoice() {}

    public Invoice(int invoiceId, int orderId, int userId, String userName, Date invoiceDate, int paymentMethodId, String paymentMethodName, double totalAmount, String status) {
        this.invoiceId = invoiceId;
        this.orderId = orderId;
        this.userId = userId;
        this.userName = userName;
        this.invoiceDate = invoiceDate;
        this.paymentMethodId = paymentMethodId;
        this.paymentMethodName = paymentMethodName;
        this.totalAmount = totalAmount;
        this.status = status;
    }

    public int getInvoiceId() { return invoiceId; }
    public void setInvoiceId(int invoiceId) { this.invoiceId = invoiceId; }

    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public Date getInvoiceDate() { return invoiceDate; }
    public void setInvoiceDate(Date invoiceDate) { this.invoiceDate = invoiceDate; }

    public int getPaymentMethodId() { return paymentMethodId; }
    public void setPaymentMethodId(int paymentMethodId) { this.paymentMethodId = paymentMethodId; }

    public String getPaymentMethodName() { return paymentMethodName; }
    public void setPaymentMethodName(String paymentMethodName) { this.paymentMethodName = paymentMethodName; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    @Override
    public String toString() {
        return "Invoice{" +
                "invoiceId=" + invoiceId +
                ", orderId=" + orderId +
                ", userId=" + userId +
                ", userName='" + userName + '\'' +
                ", invoiceDate=" + invoiceDate +
                ", paymentMethodId=" + paymentMethodId +
                ", paymentMethodName='" + paymentMethodName + '\'' +
                ", totalAmount=" + totalAmount +
                ", status='" + status + '\'' +
                '}';
    }
} 