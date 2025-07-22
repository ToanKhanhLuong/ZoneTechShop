package entity;

import java.sql.Date;

public class Cart {
    private int cart_id;
    private int user_id;
    private Date created_id;

    public Cart() {
    }

    public Cart(int cart_id, int user_id, Date created_id) {
        this.cart_id = cart_id;
        this.user_id = user_id;
        this.created_id = created_id;
    }

    public int getCart_id() {
        return cart_id;
    }

    public void setCart_id(int cart_id) {
        this.cart_id = cart_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public Date getCreated_id() {
        return created_id;
    }

    public void setCreated_id(Date created_id) {
        this.created_id = created_id;
    }

    @Override
    public String toString() {
        return "Cart{" +
               "cart_id=" + cart_id +
               ", user_id=" + user_id +
               ", created_id=" + created_id +
               '}';
    }
} 