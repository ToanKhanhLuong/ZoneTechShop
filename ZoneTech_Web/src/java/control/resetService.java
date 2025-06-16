///*
// * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
// * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
// */
//package control;
//
//import java.time.LocalDateTime;
//import java.util.Properties;
//import java.util.UUID;
//import javax.mail.Authenticator;
//import javax.mail.Message;
//import javax.mail.PasswordAuthentication;
//import javax.mail.Session;
//import javax.mail.Transport;
//import javax.mail.internet.InternetAddress;
//import javax.mail.internet.MimeMessage;
//
///**
// *
// * @author HP
// */
//public class resetService {
//
//    private final int LIMIT_MINUS = 10;
//    static final String from = "casualreward00@gmail.com";
//    static final String password = "ueit ojih lmer tsil";
//
//    public String generateToken() {
//        return UUID.randomUUID().toString();
//    }
//
//    public LocalDateTime expireDateTime() {
//        return LocalDateTime.now().plusMinutes(LIMIT_MINUS);
//    }
//
//    public boolean isExpireTime(LocalDateTime time) {
//        return LocalDateTime.now().isAfter(time);
//    }
//
//    public boolean sendEmail(String to, String link, String name) {
//        Properties props = new Properties();
//        props.put("mail.smtp.host", "smtp.gmail.com");
//        props.put("mail.smtp.port", "587");
//        props.put("mail.smtp.auth", "true");
//        props.put("mail.smtp.starttls.enable", "true");
//        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
//        props.put("mail.smtp.ssl.protocols", "TLSv1.2");
//
//        Authenticator auth = new Authenticator() {
//            @Override
//            protected PasswordAuthentication getPasswordAuthentication() {
//                return new PasswordAuthentication(from, password);
//            }
//        };
//
//        Session session = Session.getInstance(props, auth);
//
//        try {
//            MimeMessage msg = new MimeMessage(session);
//            msg.addHeader("Content-type", "text/html; charset=UTF-8");
//            msg.setFrom(new InternetAddress(from));
//            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
//            msg.setSubject("Reset Password - ZoneTech", "UTF-8");
//
//            String content = "<div style='font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;'>"
//                    + "<h2 style='color: #333;'>Hello " + name + ",</h2>"
//                    + "<p>We received a request to reset your password. Click the button below to reset it:</p>"
//                    + "<div style='text-align: center; margin: 30px 0;'>"
//                    + "<a href='" + link + "' style='background-color: #4CAF50; color: white; padding: 12px 24px; "
//                    + "text-decoration: none; border-radius: 4px; display: inline-block;'>Reset Password</a>"
//                    + "</div>"
//                    + "<p>This link will expire in 10 minutes.</p>"
//                    + "<p>If you didn't request this, you can safely ignore this email.</p>"
//                    + "<p>Best regards,<br>ZoneTech Team</p>"
//                    + "</div>";
//
//            msg.setContent(content, "text/html; charset=UTF-8");
//            Transport.send(msg);
//            System.out.println("Email sent successfully to: " + to);
//            return true;
//        } catch (Exception e) {
//            System.out.println("Error sending email: " + e.getMessage());
//            e.printStackTrace();
//            return false;
//        }
//    }
//
//    public static void main(String[] args) {
//        resetService service = new resetService();
//        boolean sent = service.sendEmail("nguyenvyvu9@gmail.com", "http://test-link.com", "vytest");
//        System.out.println("Kết quả gửi: " + sent);
//    }
//
//}
