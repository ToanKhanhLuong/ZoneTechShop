package control;

import dao.FeedbackDAO;
import entity.Feedback;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet(name = "FeedbackWebControl", urlPatterns = {"FeedbackWebControl"})
public class FeedbackWebControl extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        System.out.println("Received feedback form submission");

        String service = request.getParameter("service");
        if ("feedback".equals(service)) {
            try {
                int designRating = Integer.parseInt(request.getParameter("design_rating"));
                if (designRating < 1 || designRating > 5) {
                    request.setAttribute("msg", "⚠ Vui lòng chọn đánh giá cho Thiết kế.");
                    request.getRequestDispatcher("FeedbackWeb.jsp").forward(request, response);
                    return;
                }

                int overallRating = Integer.parseInt(request.getParameter("overall_rating"));
                String comment = request.getParameter("comment");
                String contactInfo = request.getParameter("contact_info");
                String visitPurpose = request.getParameter("visit_purpose");
                String goalAchieved = request.getParameter("goal_achieved");
                String visitFrequency = request.getParameter("visit_frequency");

                System.out.println("Parsed parameters:");
                System.out.println("Design Rating: " + designRating);
                System.out.println("Overall Rating: " + overallRating);
                System.out.println("Comment: " + comment);
                System.out.println("Contact Info: " + contactInfo);
                System.out.println("Visit Purpose: " + visitPurpose);
                System.out.println("Goal Achieved: " + goalAchieved);
                System.out.println("Visit Frequency: " + visitFrequency);

                Feedback fb = new Feedback(designRating, overallRating, comment, contactInfo,
                        visitPurpose, goalAchieved, visitFrequency);

                FeedbackDAO dao = new FeedbackDAO();
                boolean success = dao.insertFeedback(fb);

                if (success) {
                    System.out.println("Feedback inserted successfully");
                    request.setAttribute("msg", "✔ Gửi góp ý thành công!");
                } else {
                    System.out.println("Failed to insert feedback");
                    request.setAttribute("msg", "❌ Có lỗi xảy ra khi gửi góp ý.");
                }

            } catch (Exception e) {
                System.out.println("Error processing feedback: " + e.getMessage());
                e.printStackTrace();
                request.setAttribute("msg", "⚠ Dữ liệu không hợp lệ hoặc thiếu thông tin.");
            }

            // 👉 Đây là nơi cần sửa
            request.getRequestDispatcher("FeedbackWeb.jsp").forward(request, response);
        } else if ("viewFeedback".equals(service)) {
            FeedbackDAO feedbackDAO = new FeedbackDAO();
            List<Feedback> feedbackList = feedbackDAO.getAllFeedback();

            request.setAttribute("feedbackList", feedbackList);
            request.getRequestDispatcher("ViewFeedback.jsp").forward(request, response);
        }

    }

    @Override

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
