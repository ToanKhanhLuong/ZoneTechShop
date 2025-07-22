package entity;

import java.sql.Date;

public class Wishlist {
    private int wishlist_id;
    private int user_id;
    private String name;
    private Date created_at;

    public Wishlist() {
    }

    public Wishlist(int wishlist_id, int user_id, String name, Date created_at) {
        this.wishlist_id = wishlist_id;
        this.user_id = user_id;
        this.name = name;
        this.created_at = created_at;
    }

    public int getWishlist_id() {
        return wishlist_id;
    }

    public void setWishlist_id(int wishlist_id) {
        this.wishlist_id = wishlist_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Date getCreated_at() {
        return created_at;
    }

    public void setCreated_at(Date created_at) {
        this.created_at = created_at;
    }

    @Override
    public String toString() {
        return "Wishlist{" + "wishlist_id=" + wishlist_id + ", user_id=" + user_id + ", name=" + name + ", created_at=" + created_at + '}';
    }
} 