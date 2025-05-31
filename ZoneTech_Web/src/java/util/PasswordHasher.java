package util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordHasher {
    public static void main(String[] args) {
        // Mật khẩu cần mã hóa
        String password = "admin123";
        
        // Tạo salt và mã hóa mật khẩu
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        
        // In ra mật khẩu đã mã hóa
        System.out.println("Original password: " + password);
        System.out.println("Hashed password: " + hashedPassword);
        
        // Kiểm tra mật khẩu
        boolean isMatch = BCrypt.checkpw(password, hashedPassword);
        System.out.println("Password matches: " + isMatch);
    }
} 