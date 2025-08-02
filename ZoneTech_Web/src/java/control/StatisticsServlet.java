package control;

import dao.StatisticsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet("/statistics")
public class StatisticsServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        StatisticsDAO statisticsDAO = new StatisticsDAO();
        
        // Lấy dữ liệu thống kê
        Map<String, Integer> weeklyImportData = statisticsDAO.getWeeklyImportData();
        Map<String, Integer> weeklySalesData = statisticsDAO.getWeeklySalesData();
        Map<String, Integer> weeklySummary = statisticsDAO.getWeeklySummary();
        
        // Chuyển đổi Map thành JSON string
        String weeklyImportDataJson = convertMapToJson(weeklyImportData);
        String weeklySalesDataJson = convertMapToJson(weeklySalesData);
        
        // Set attributes cho JSP
        request.setAttribute("weeklyImportDataJson", weeklyImportDataJson);
        request.setAttribute("weeklySalesDataJson", weeklySalesDataJson);
        request.setAttribute("weeklySummary", weeklySummary);
        
        // Forward đến trang JSP
        request.getRequestDispatcher("Statistics.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    // Helper method để chuyển đổi Map thành JSON string
    private String convertMapToJson(Map<String, Integer> map) {
        StringBuilder json = new StringBuilder("{");
        boolean first = true;
        for (Map.Entry<String, Integer> entry : map.entrySet()) {
            if (!first) {
                json.append(",");
            }
            json.append("\"").append(entry.getKey()).append("\":").append(entry.getValue());
            first = false;
        }
        json.append("}");
        return json.toString();
    }
}