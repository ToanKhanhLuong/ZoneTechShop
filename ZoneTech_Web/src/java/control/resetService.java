/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package control;

import java.time.LocalDateTime;
import java.util.Properties;
import java.util.UUID;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/**
 *
 * @author HP
 */
public class resetService {

    private final int LIMIT_MINUS = 10;
    static final String from = "casualreward00@gmail.com";
    static final String password = "ueit ojih lmer tsil";

    public String generateToken() {
        return UUID.randomUUID().toString();
    }

    public LocalDateTime expireDateTime() {
        return LocalDateTime.now().plusMinutes(LIMIT_MINUS);
    }

    public boolean isExpireTime(LocalDateTime time) {
        return LocalDateTime.now().isAfter(time);
    }

    public boolean sendEmail(String to, String link, String name) {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Authenticator auth = new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(from, password);
            }
        };

        Session session = Session.getInstance(props, auth);

        try {
            MimeMessage msg = new MimeMessage(session);
            msg.addHeader("Content-type", "text/html; charset=UTF-8");
            msg.setFrom(new InternetAddress(from));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to, false));
            msg.setSubject("Reset Password - ZoneTech", "UTF-8");

            String content = "<div style='font-family: -apple-system, BlinkMacSystemFont, \"Segoe UI\", Roboto, \"Helvetica Neue\", Arial, sans-serif; max-width: 600px; margin: 0 auto; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 16px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.1);'>"
                    + "<div style='background: rgba(255,255,255,0.95); backdrop-filter: blur(10px); margin: 2px; border-radius: 14px; padding: 40px;'>"
                    + "<div style='text-align: center; margin-bottom: 30px;'>"
                    + "<div style='width: 60px; height: 60px; background: linear-gradient(135deg, #667eea, #764ba2); border-radius: 50%; margin: 0 auto 20px; display: flex; align-items: center; justify-content: center;'>"
                    + "<svg width='24' height='24' fill='white' viewBox='0 0 24 24'><path d='M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zM9 6c0-1.66 1.34-3 3-3s3 1.34 3 3v2H9V6z'/></svg>"
                    + "</div>"
                    + "<h2 style='color: #2d3748; margin: 0; font-size: 28px; font-weight: 700; letter-spacing: -0.5px;'>Xin chào " + name + ",</h2>"
                    + "</div>"
                    + "<div style='background: #f8fafc; border-radius: 12px; padding: 24px; margin: 24px 0; border-left: 4px solid #667eea;'>"
                    + "<p style='color: #4a5568; font-size: 16px; line-height: 1.6; margin: 0;'>Chúng tôi đã nhận được yêu cầu đặt lại mật khẩu của bạn. Nhấp vào nút bên dưới để tạo mật khẩu mới cho tài khoản của bạn.</p>"
                    + "</div>"
                    + "<div style='text-align: center; margin: 40px 0;'>"
                    + "<a href='" + link + "' style='background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 16px 32px; text-decoration: none; border-radius: 50px; display: inline-block; font-weight: 600; font-size: 16px; letter-spacing: 0.5px; box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3); transition: all 0.3s ease; border: none;'>🔐 Đặt lại mật khẩu</a>"
                    + "</div>"
                    + "<div style='background: #fff3cd; border: 1px solid #ffeaa7; border-radius: 8px; padding: 16px; margin: 24px 0;'>"
                    + "<p style='color: #856404; font-size: 14px; margin: 0; font-weight: 500;'>⏰ Liên kết này sẽ hết hạn sau 10 phút để đảm bảo bảo mật.</p>"
                    + "</div>"
                    + "<div style='border-top: 1px solid #e2e8f0; padding-top: 24px; margin-top: 32px;'>"
                    + "<p style='color: #718096; font-size: 14px; line-height: 1.5; margin: 0 0 16px 0;'>Nếu bạn không yêu cầu đặt lại mật khẩu này, bạn có thể bỏ qua email này một cách an toàn. Tài khoản của bạn sẽ vẫn được bảo mật.</p>"
                    + "<div style='margin-top: 24px;'>"
                    + "<p style='color: #2d3748; font-size: 16px; font-weight: 600; margin: 0;'>Trân trọng,</p>"
                    + "<p style='color: #667eea; font-size: 16px; font-weight: 700; margin: 4px 0 0 0;'>ZoneTech Team 🚀</p>"
                    + "</div>"
                    + "</div>"
                    + "</div>"
                    + "</div>";

            msg.setContent(content, "text/html; charset=UTF-8");
            Transport.send(msg);
            System.out.println("Email sent successfully to: " + to);
            return true;
        } catch (Exception e) {
            System.out.println("Error sending email: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public static void main(String[] args) {
        resetService service = new resetService();
        boolean sent = service.sendEmail("nguyenvyvu9@gmail.com", "http://test-link.com", "vytest");
        System.out.println("Kết quả gửi: " + sent);
    }

}
