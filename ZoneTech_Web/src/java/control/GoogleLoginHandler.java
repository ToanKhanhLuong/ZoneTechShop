package control;

import dao.LoginDAO;
import entity.GoogleUser;
import entity.account;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.GoogleUtils;

@WebServlet(name = "GoogleLoginHandler", urlPatterns = {"/GoogleLoginHandler"})
public class GoogleLoginHandler extends HttpServlet {

    private static final String CLIENT_ID = "232698013044-v74r2vag33o2c2jtv2636thsakksvns4.apps.googleusercontent.com";
    private static final String CLIENT_SECRET = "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";
    private static final String REDIRECT_URI = "http://localhost:9999/ZoneTech_Web/GoogleLoginHandler";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String code = request.getParameter("code");

        if (code == null || code.isEmpty()) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String accessToken = GoogleUtils.getToken(code, CLIENT_ID, CLIENT_SECRET, REDIRECT_URI);
        GoogleUser googleUser = GoogleUtils.getUserInfo(accessToken);

        LoginDAO dao = new LoginDAO();
        account acc = dao.getAccountByEmail(googleUser.getEmail());

        if (acc == null) {
            // Tạo tài khoản mới theo constructor
            acc = new account(
                0,                              // user_id sẽ auto tăng
                "",                             // phone
                "",                             // password (Google user không có)
                "",                             // address
                "",                             // ward
                "",                             // district
                "",                             // province
                googleUser.getEmail(),          // email
                googleUser.getName(),           // name
                googleUser.getAvatar(),         // avatar
                1                               // role_id = 1 (Customer)
            );

            dao.registerAccount(acc); // Lưu vào DB
            acc = dao.getAccountByEmail(googleUser.getEmail()); // Lấy lại user từ DB với user_id
        }

        // Lưu vào session
        HttpSession session = request.getSession();
        session.setAttribute("acc", acc);
        session.setAttribute("isGoogleAccount", true);
        response.sendRedirect("productList");
    }
}
