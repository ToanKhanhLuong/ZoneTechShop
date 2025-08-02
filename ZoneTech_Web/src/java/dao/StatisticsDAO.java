package dao;

import dal.DBContext;
import java.sql.*;
import java.util.*;

public class StatisticsDAO extends DBContext {
    
    // Lấy số lượng sản phẩm nhập vào theo ngày trong tuần
    public Map<String, Integer> getWeeklyImportData() {
        Map<String, Integer> importData = new LinkedHashMap<>();
        
        String sql = "SELECT DATENAME(dw, ib.created_at) as day_name, " +
                    "SUM(ibd.quantity) as total_quantity " +
                    "FROM ImportBill ib " +
                    "JOIN ImportBillDetail ibd ON ib.id = ibd.bill_id " +
                    "WHERE ib.created_at >= DATEADD(day, -7, GETDATE()) " +
                    "GROUP BY DATENAME(dw, ib.created_at) " +
                    "ORDER BY CASE DATENAME(dw, ib.created_at) " +
                    "WHEN 'Sunday' THEN 1 " +
                    "WHEN 'Monday' THEN 2 " +
                    "WHEN 'Tuesday' THEN 3 " +
                    "WHEN 'Wednesday' THEN 4 " +
                    "WHEN 'Thursday' THEN 5 " +
                    "WHEN 'Friday' THEN 6 " +
                    "WHEN 'Saturday' THEN 7 END";
        
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            // Khởi tạo tất cả các ngày với giá trị 0
            String[] days = {"Chủ nhật", "Thứ 2", "Thứ 3", "Thứ 4", "Thứ 5", "Thứ 6", "Thứ 7"};
            for (String day : days) {
                importData.put(day, 0);
            }
            
            // Cập nhật dữ liệu thực tế
            while (rs.next()) {
                String dayName = rs.getString("day_name");
                int quantity = rs.getInt("total_quantity");
                
                // Chuyển đổi tên ngày sang tiếng Việt
                String vietnameseDay = convertDayToVietnamese(dayName);
                importData.put(vietnameseDay, quantity);
            }
            
        } catch (SQLException e) {
            System.out.println("Error getting weekly import data: " + e.getMessage());
            e.printStackTrace();
        }
        
        return importData;
    }
    
    // Lấy số lượng sản phẩm bán ra theo ngày trong tuần
    public Map<String, Integer> getWeeklySalesData() {
        Map<String, Integer> salesData = new LinkedHashMap<>();
        
        String sql = "SELECT DATENAME(dw, o.order_date) as day_name, " +
                    "SUM(oi.quantity) as total_quantity " +
                    "FROM Orders o " +
                    "JOIN Order_Item oi ON o.order_id = oi.order_id " +
                    "WHERE o.order_date >= DATEADD(day, -7, GETDATE()) " +
                    "AND o.status IN ('Packed', 'ReadyToShip', 'Shipping', 'Delivered') " +
                    "GROUP BY DATENAME(dw, o.order_date) " +
                    "ORDER BY CASE DATENAME(dw, o.order_date) " +
                    "WHEN 'Sunday' THEN 1 " +
"WHEN 'Monday' THEN 2 " +
                    "WHEN 'Tuesday' THEN 3 " +
                    "WHEN 'Wednesday' THEN 4 " +
                    "WHEN 'Thursday' THEN 5 " +
                    "WHEN 'Friday' THEN 6 " +
                    "WHEN 'Saturday' THEN 7 END";
        
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            // Khởi tạo tất cả các ngày với giá trị 0
            String[] days = {"Chủ nhật", "Thứ 2", "Thứ 3", "Thứ 4", "Thứ 5", "Thứ 6", "Thứ 7"};
            for (String day : days) {
                salesData.put(day, 0);
            }
            
            // Cập nhật dữ liệu thực tế
            while (rs.next()) {
                String dayName = rs.getString("day_name");
                int quantity = rs.getInt("total_quantity");
                
                // Chuyển đổi tên ngày sang tiếng Việt
                String vietnameseDay = convertDayToVietnamese(dayName);
                salesData.put(vietnameseDay, quantity);
            }
            
        } catch (SQLException e) {
            System.out.println("Error getting weekly sales data: " + e.getMessage());
            e.printStackTrace();
        }
        
        return salesData;
    }
    
    // Lấy tổng số lượng nhập và bán trong tuần
    public Map<String, Integer> getWeeklySummary() {
        Map<String, Integer> summary = new HashMap<>();
        
        // Tổng nhập hàng
        String importSql = "SELECT SUM(ibd.quantity) as total_import " +
                          "FROM ImportBill ib " +
                          "JOIN ImportBillDetail ibd ON ib.id = ibd.bill_id " +
                          "WHERE ib.created_at >= DATEADD(day, -7, GETDATE())";
        
        // Tổng bán hàng
        String salesSql = "SELECT SUM(oi.quantity) as total_sales " +
                         "FROM Orders o " +
                         "JOIN Order_Item oi ON o.order_id = oi.order_id " +
                         "WHERE o.order_date >= DATEADD(day, -7, GETDATE()) " +
                         "AND o.status IN ('Packed', 'ReadyToShip', 'Shipping', 'Delivered')";
        
        try (PreparedStatement psImport = connection.prepareStatement(importSql);
             PreparedStatement psSales = connection.prepareStatement(salesSql)) {
            
            // Lấy tổng nhập hàng
            try (ResultSet rsImport = psImport.executeQuery()) {
                if (rsImport.next()) {
                    summary.put("total_import", rsImport.getInt("total_import"));
                } else {
                    summary.put("total_import", 0);
                }
            }
            
            // Lấy tổng bán hàng
            try (ResultSet rsSales = psSales.executeQuery()) {
                if (rsSales.next()) {
                    summary.put("total_sales", rsSales.getInt("total_sales"));
} else {
                    summary.put("total_sales", 0);
                }
            }
            
        } catch (SQLException e) {
            System.out.println("Error getting weekly summary: " + e.getMessage());
            e.printStackTrace();
            summary.put("total_import", 0);
            summary.put("total_sales", 0);
        }
        
        return summary;
    }
    
    // Chuyển đổi tên ngày từ tiếng Anh sang tiếng Việt
    private String convertDayToVietnamese(String englishDay) {
        switch (englishDay.toLowerCase()) {
            case "sunday": return "Chủ nhật";
            case "monday": return "Thứ 2";
            case "tuesday": return "Thứ 3";
            case "wednesday": return "Thứ 4";
            case "thursday": return "Thứ 5";
            case "friday": return "Thứ 6";
            case "saturday": return "Thứ 7";
            default: return englishDay;
        }
    }
}