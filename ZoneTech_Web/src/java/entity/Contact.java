package entity;

import java.sql.Timestamp;

public class Contact {
    private int contact_id;
    private String name;
    private String email;
    private String phone;
    private String subject;
    private String message;
    private String status; // "Pending", "In Progress", "Resolved"
    private String admin_response;
    private Timestamp created_at;
    private Timestamp updated_at;
    private int user_id; // null if guest user

    public Contact() {
    }

    public Contact(int contact_id, String name, String email, String phone, String subject, String message, String status, String admin_response, Timestamp created_at, Timestamp updated_at, int user_id) {
        this.contact_id = contact_id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.subject = subject;
        this.message = message;
        this.status = status;
        this.admin_response = admin_response;
        this.created_at = created_at;
        this.updated_at = updated_at;
        this.user_id = user_id;
    }

    // Getters and Setters
    public int getContact_id() {
        return contact_id;
    }

    public void setContact_id(int contact_id) {
        this.contact_id = contact_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getAdmin_response() {
        return admin_response;
    }

    public void setAdmin_response(String admin_response) {
        this.admin_response = admin_response;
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

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    @Override
    public String toString() {
        return "Contact{" + "contact_id=" + contact_id + ", name=" + name + ", email=" + email + ", phone=" + phone + ", subject=" + subject + ", message=" + message + ", status=" + status + ", admin_response=" + admin_response + ", created_at=" + created_at + ", updated_at=" + updated_at + ", user_id=" + user_id + '}';
    }
} 