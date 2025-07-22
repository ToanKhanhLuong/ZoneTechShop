package entity;

public class PaymentMethod {
    private int paymentMethodId;
    private String name;
    private String type;

    public int getPaymentMethodId() {
        return paymentMethodId;
    }
    public void setPaymentMethodId(int paymentMethodId) {
        this.paymentMethodId = paymentMethodId;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public String getType() {
        return type;
    }
    public void setType(String type) {
        this.type = type;
    }
} 