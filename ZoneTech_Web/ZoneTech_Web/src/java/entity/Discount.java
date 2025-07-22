package entity;

import java.sql.Date;
import java.sql.Timestamp;

public class Discount {
    private int discount_id;
    private String name;
    private String discount_type;
    private double discount_value;
    private Timestamp start_date;
    private Timestamp end_date;
    private boolean is_active;
    private Timestamp created_at;
    private Timestamp updated_at;

    // Default constructor
    public Discount() {
    }

    // Constructor đầy đủ tham số
    public Discount(int discount_id, String name, String discount_type, double discount_value,
            Timestamp start_date, Timestamp end_date, boolean is_active,
            Timestamp created_at, Timestamp updated_at) {
        this.discount_id = discount_id;
        this.name = name;
        this.discount_type = discount_type;
        this.discount_value = discount_value;
        this.start_date = start_date;
        this.end_date = end_date;
        this.is_active = is_active;
        this.created_at = created_at;
        this.updated_at = updated_at;
    }

    // Constructor cho thêm mới (không có id và timestamps)
    public Discount(String name, String discount_type, double discount_value,
            Timestamp start_date, Timestamp end_date, boolean is_active) {
        this.name = name;
        this.discount_type = discount_type;
        this.discount_value = discount_value;
        this.start_date = start_date;
        this.end_date = end_date;
        this.is_active = is_active;
    }

    // Getters and Setters
    public int getDiscount_id() {
        return discount_id;
    }

    public void setDiscount_id(int discount_id) {
        this.discount_id = discount_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDiscount_type() {
        return discount_type;
    }

    public void setDiscount_type(String discount_type) {
        this.discount_type = discount_type;
    }

    public double getDiscount_value() {
        return discount_value;
    }

    public void setDiscount_value(double discount_value) {
        this.discount_value = discount_value;
    }

    public Timestamp getStart_date() {
        return start_date;
    }

    public void setStart_date(Timestamp start_date) {
        this.start_date = start_date;
    }

    public Timestamp getEnd_date() {
        return end_date;
    }

    public void setEnd_date(Timestamp end_date) {
        this.end_date = end_date;
    }

    public boolean isIs_active() {
        return is_active;
    }

    public void setIs_active(boolean is_active) {
        this.is_active = is_active;
    }

    public Timestamp getCreated_at() {
        return created_at;
    }

    public void setCreated_at(Timestamp created_at) {
        this.created_at = created_at;
    }

    public Timestamp getUpdated_at() {
        return updated_at;
    }

    public void setUpdated_at(Timestamp updated_at) {
        this.updated_at = updated_at;
    }

    @Override
    public String toString() {
        return "Discount{" +
                "discount_id=" + discount_id +
                ", name='" + name + '\'' +
                ", discount_type='" + discount_type + '\'' +
                ", discount_value=" + discount_value +
                ", start_date=" + start_date +
                ", end_date=" + end_date +
                ", is_active=" + is_active +
                ", created_at=" + created_at +
                ", updated_at=" + updated_at +
                '}';
    }
}