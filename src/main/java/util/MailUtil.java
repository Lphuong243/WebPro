package util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import java.util.Properties;

public class MailUtil {

    // Cấu hình tài khoản Gmail gửi đi
    public static final String SENDER_EMAIL = System.getProperty("mail.sender", "thilanphuong2403@gmail.com");
    public static final String SENDER_APP_PASSWORD = System.getProperty("mail.password", "xljj ycku zbhi ixyg");

    /**
     * Gửi email sử dụng SMTP Gmail với Jakarta Mail
     */
    public static void sendMail(String to, String from, String subject, String body, boolean bodyIsHTML)
            throws MessagingException {

        // Nếu ứng dụng đang chạy trên Render hoặc có BREVO_API_KEY -> tự động dùng MailUtilRender (HTTP API)
        // để không bị lỗi kết nối do Render chặn cổng SMTP 587
        if (System.getenv("RENDER") != null || System.getenv("BREVO_API_KEY") != null) {
            System.out.println(">> [Mail] Phát hiện môi trường Render -> Gửi email qua MailUtilRender (Brevo API)...");
            MailUtilRender.sendMail(to, from != null && !from.isEmpty() ? from : SENDER_EMAIL, subject, body, bodyIsHTML);
            return;
        }

        Properties props = new Properties();
        props.put("mail.transport.protocol", "smtp");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2 TLSv1.3");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, SENDER_APP_PASSWORD);
            }
        });

        Message message = new MimeMessage(session);
        message.setSubject(subject);

        if (bodyIsHTML) {
            message.setContent(body, "text/html; charset=UTF-8");
        } else {
            message.setText(body);
        }

        Address fromAddress = new InternetAddress(from != null && !from.isEmpty() ? from : SENDER_EMAIL);
        Address toAddress = new InternetAddress(to);
        message.setFrom(fromAddress);
        message.setRecipient(Message.RecipientType.TO, toAddress);

        Transport.send(message);
        System.out.println(">> [JavaMail] Đã gửi email thành công tới: " + to);
    }

    /**
     * Phương thức tiện ích gửi email chào mừng (welcome email)
     */
    public static void sendWelcomeEmail(String toEmail, String firstName) throws MessagingException {
        String subject = "Welcome to our email list!";
        String body = "Dear " + firstName + ",\n\n"
                + "Thanks for joining our email list. We'll make sure to send you regular updates.\n\n"
                + "Have a great day!\n"
                + "The Murach Team";

        sendMail(toEmail, SENDER_EMAIL, subject, body, false);
    }

    /**
     * Gửi email bất đồng bộ trong Thread riêng (không làm chậm giao diện web)
     */
    public static void sendWelcomeEmailAsync(String toEmail, String firstName) {
        new Thread(() -> {
            try {
                sendWelcomeEmail(toEmail, firstName);
            } catch (Exception e) {
                System.err.println(">> [JavaMail Error] Không thể gửi email tới " + toEmail + ": " + e.getMessage());
                e.printStackTrace();
            }
        }).start();
    }
}
