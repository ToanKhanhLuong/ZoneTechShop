package control;

import dao.NewsDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import entity.account;

@WebServlet(name = "DeleteNewsServlet", urlPatterns = {"/delete-news"})
public class DeleteNewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        try {
            int newsId = Integer.parseInt(request.getParameter("id"));
            NewsDAO newsDAO = new NewsDAO();
            boolean success = newsDAO.deleteNews(newsId);

            if (success) {
                request.getSession().setAttribute("successMessage", "News deleted successfully!");
            } else {
                request.getSession().setAttribute("errorMessage", "Failed to delete news. Please try again.");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid News ID.");
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage", "An error occurred: " + e.getMessage());
        }
        response.sendRedirect("manager-news");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        account acc = (account) request.getSession().getAttribute("acc");
        if (acc == null || acc.getRole_id() != 3) {
            response.sendRedirect("error.jsp");
            return;
        }
        doGet(request, response);
    }
} 