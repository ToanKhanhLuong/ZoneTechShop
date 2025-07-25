package dao;

import dal.DBContext;
import entity.Contact;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO extends DBContext {
    
    // Thêm contact mới
    public boolean addContact(Contact contact) {
        String sql = "INSERT INTO Contact (name, email, phone, subject, message, status, created_at, user_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, contact.getName());
            st.setString(2, contact.getEmail());
            st.setString(3, contact.getPhone());
            st.setString(4, contact.getSubject());
            st.setString(5, contact.getMessage());
            st.setString(6, "Pending");
            st.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
            if (contact.getUser_id() == 0) {
                st.setNull(8, java.sql.Types.INTEGER);
            } else {
                st.setInt(8, contact.getUser_id());
            }
            
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in addContact: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy tất cả contacts
    public List<Contact> getAllContacts() {
        List<Contact> contacts = new ArrayList<>();
        String sql = "SELECT * FROM Contact ORDER BY created_at DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                contacts.add(contact);
            }
        } catch (SQLException e) {
            System.out.println("Error in getAllContacts: " + e.getMessage());
        }
        return contacts;
    }
    
    // Lấy contact theo ID
    public Contact getContactById(int contactId) {
        String sql = "SELECT * FROM Contact WHERE contact_id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, contactId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                return contact;
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactById: " + e.getMessage());
        }
        return null;
    }
    
    // Cập nhật status và admin response
    public boolean updateContactResponse(int contactId, String status, String adminResponse) {
        String sql = "UPDATE Contact SET status = ?, admin_response = ?, updated_at = ? WHERE contact_id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, status);
            st.setString(2, adminResponse);
            st.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
            st.setInt(4, contactId);
            
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in updateContactResponse: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy contacts theo status
    public List<Contact> getContactsByStatus(String status) {
        List<Contact> contacts = new ArrayList<>();
        String sql = "SELECT * FROM Contact WHERE status = ? ORDER BY created_at DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, status);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                contacts.add(contact);
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactsByStatus: " + e.getMessage());
        }
        return contacts;
    }
    
    // Đếm số lượng contacts theo status
    public int getContactCountByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM Contact WHERE status = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, status);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactCountByStatus: " + e.getMessage());
        }
        return 0;
    }
    
    // Xóa contact
    public boolean deleteContact(int contactId) {
        String sql = "DELETE FROM Contact WHERE contact_id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, contactId);
            
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            System.out.println("Error in deleteContact: " + e.getMessage());
            return false;
        }
    }
    
    // Lấy contacts của user cụ thể
    public List<Contact> getContactsByUserId(int userId) {
        List<Contact> contacts = new ArrayList<>();
        String sql = "SELECT * FROM Contact WHERE user_id = ? ORDER BY created_at DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                contacts.add(contact);
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactsByUserId: " + e.getMessage());
        }
        return contacts;
    }
    
    // Lấy contacts theo subject (so sánh chính xác)
    public List<Contact> getContactsBySubjectExact(String subject) {
        List<Contact> contacts = new ArrayList<>();
        String sql = "SELECT * FROM Contact WHERE subject = ? ORDER BY created_at DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, subject);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                contacts.add(contact);
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactsBySubjectExact: " + e.getMessage());
        }
        return contacts;
    }

    // Lấy contacts theo status và subject (so sánh chính xác)
    public List<Contact> getContactsByStatusAndSubject(String status, String subject) {
        List<Contact> contacts = new ArrayList<>();
        String sql = "SELECT * FROM Contact WHERE status = ? AND subject = ? ORDER BY created_at DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, status);
            st.setString(2, subject);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Contact contact = new Contact();
                contact.setContact_id(rs.getInt("contact_id"));
                contact.setName(rs.getString("name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setSubject(rs.getString("subject"));
                contact.setMessage(rs.getString("message"));
                contact.setStatus(rs.getString("status"));
                contact.setAdmin_response(rs.getString("admin_response"));
                contact.setCreated_at(rs.getTimestamp("created_at"));
                contact.setUpdated_at(rs.getTimestamp("updated_at"));
                contact.setUser_id(rs.getInt("user_id"));
                contacts.add(contact);
            }
        } catch (SQLException e) {
            System.out.println("Error in getContactsByStatusAndSubject: " + e.getMessage());
        }
        return contacts;
    }
    
//     public static void main(String[] args) {
//        ContactDAO dao = new ContactDAO();
//
//        // 1. Test thêm contact mới
//        Contact newContact = new Contact();
//        newContact.setName("Nguyen Van A");
//        newContact.setEmail("vana@example.com");
//        newContact.setPhone("0912345678");
//        newContact.setSubject("Hỏi về sản phẩm");
//        newContact.setMessage("Cho tôi hỏi sản phẩm này còn hàng không?");
//        newContact.setUser_id(0); // hoặc set id của user nếu có
//
//        boolean added = dao.addContact(newContact);
//        System.out.println("Thêm contact thành công? " + added);
//
//        // 2. Test lấy tất cả contact
//        System.out.println("\n--- Danh sách contact ---");
//        List<Contact> contacts = dao.getAllContacts();
//        for (Contact c : contacts) {
//            System.out.println(c);
//        }
//
//        // 3. Test get contact by id
//        if (!contacts.isEmpty()) {
//            int testId = contacts.get(0).getContact_id();
//            Contact contact = dao.getContactById(testId);
//            System.out.println("\n--- Contact theo ID: " + testId + " ---");
//            System.out.println(contact);
//        }
//
//        // 4. Test đếm contact theo status
//        int pendingCount = dao.getContactCountByStatus("Pending");
//        System.out.println("\nSố lượng contact đang chờ xử lý: " + pendingCount);
//
//        // 5. Test update phản hồi admin
//        if (!contacts.isEmpty()) {
//            int contactId = contacts.get(0).getContact_id();
//            boolean updated = dao.updateContactResponse(contactId, "Đã xử lý", "Cảm ơn bạn, chúng tôi sẽ liên hệ lại.");
//            System.out.println("\nCập nhật phản hồi admin thành công? " + updated);
//        }
//
//        // 6. Test get contact theo status
//        System.out.println("\n--- Contact với status = 'Pending' ---");
//        List<Contact> pendingContacts = dao.getContactsByStatus("Pending");
//        for (Contact c : pendingContacts) {
//            System.out.println(c);
//        }
//
//        // 7. Test xóa contact
//        if (!contacts.isEmpty()) {
//            int contactId = contacts.get(0).getContact_id();
//            boolean deleted = dao.deleteContact(contactId);
//            System.out.println("\nXóa contact ID " + contactId + " thành công? " + deleted);
//        }
//    }
} 