/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package entity;

/**
 *
 * @author admin
 */
public class account {
    private int user_id;
    private String phone;
    private String password;
    private String address;
    private String email;
    private String name;
    private int role_id;

    public account(int user_id, String phone, String password, String address, String email, String name, int role_id) {
        this.user_id = user_id;
        this.phone = phone;
        this.password = password;
        this.address = address;
        this.email = email;
        this.name = name;
        this.role_id = role_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getRole_id() {
        return role_id;
    }

    public void setRole_id(int role_id) {
        this.role_id = role_id;
    }

    @Override
    public String toString() {
        return "account{" + "user_id=" + user_id + ", phone=" + phone + ", password=" + password + ", address=" + address + ", email=" + email + ", name=" + name + ", role_id=" + role_id + '}';
    }
    
    
}
