/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import com.google.gson.JsonObject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import dal.DBContext;

/**
 *
 * @author admin
 */
@WebServlet(name = "ChatbotServlet", urlPatterns = {"/chatbot"})
public class ChatbotServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String userMessage = request.getParameter("message");
            System.out.println("ChatbotServlet: User message: " + userMessage);
            
            if (userMessage == null || userMessage.trim().isEmpty()) {
                sendJsonError(response, out, 400, "Message cannot be empty");
                return;
            }

            String reply;
            
            // Kiểm tra xem có phải câu hỏi về sản phẩm không
            if (isProductQuery(userMessage)) {
                reply = processProductQuery(userMessage);
            } else {
                // Sử dụng Gemini cho các câu hỏi khác
                reply = getGeminiResponse(userMessage);
            }
            
            JsonObject successResponse = new JsonObject();
            successResponse.addProperty("reply", reply);
            out.write(successResponse.toString());
            
        } catch (Exception e) {
            System.out.println("ChatbotServlet: Exception occurred");
            e.printStackTrace();
            sendJsonError(response, out, 500, "Internal server error: " + e.getMessage());
        }
    }

    private boolean isProductQuery(String userMessage) {
        String message = userMessage.toLowerCase();
        return message.contains("laptop") || message.contains("máy tính") || 
               message.contains("pc") || message.contains("sản phẩm") ||
               message.contains("giá") || message.contains("triệu") ||
               message.contains("tìm") || message.contains("có") ||
               message.contains("linh kiện") || message.contains("card") ||
               message.contains("cpu") || message.contains("ram") ||
               message.contains("ssd") || message.contains("gaming") ||
               message.contains("workstation") || message.contains("server");
    }

    private String processProductQuery(String userQuery) {
        StringBuilder response = new StringBuilder();
        
        try {
            // Kết nối database
            DBContext dbContext = new DBContext();
            Connection connection = dbContext.getConnection();
            
            // Parse price range từ câu hỏi
            String message = userQuery.toLowerCase();
            Double minPrice = null;
            Double maxPrice = null;
            
            // Parse các khoảng giá khác nhau
            if (message.contains("6") && message.contains("76") && message.contains("triệu")) {
                minPrice = 6000000.0;
                maxPrice = 76000000.0;
            } else if (message.contains("10") && message.contains("20") && message.contains("triệu")) {
                minPrice = 10000000.0;
                maxPrice = 20000000.0;
            } else if (message.contains("15") && message.contains("triệu")) {
                maxPrice = 15000000.0;
            } else if (message.contains("25") && message.contains("triệu")) {
                maxPrice = 25000000.0;
            } else if (message.contains("dưới") && message.contains("triệu")) {
                // Tìm số trước "triệu" và "dưới"
                String[] words = message.split("\\s+");
                for (int i = 0; i < words.length - 1; i++) {
                    if (words[i].equals("dưới") && words[i + 1].matches("\\d+")) {
                        maxPrice = Double.parseDouble(words[i + 1]) * 1000000.0;
                        break;
                    }
                }
            } else if (message.contains("trên") && message.contains("triệu")) {
                // Tìm số trước "triệu" và "trên"
                String[] words = message.split("\\s+");
                for (int i = 0; i < words.length - 1; i++) {
                    if (words[i].equals("trên") && words[i + 1].matches("\\d+")) {
                        minPrice = Double.parseDouble(words[i + 1]) * 1000000.0;
                        break;
                    }
                }
            }
            
            // Xác định category dựa trên từ khóa
            Integer categoryId = null;
            String categoryName = "";
            
            if (message.contains("laptop") || message.contains("máy tính xách tay")) {
                categoryId = 5;
                categoryName = "Laptop";
            } else if (message.contains("pc gaming") || message.contains("gaming")) {
                categoryId = 1;
                categoryName = "PC Gaming";
            } else if (message.contains("pc văn phòng") || message.contains("văn phòng")) {
                categoryId = 2;
                categoryName = "PC Văn phòng";
            } else if (message.contains("workstation") || message.contains("đồ họa")) {
                categoryId = 3;
                categoryName = "PC Workstation";
            } else if (message.contains("server")) {
                categoryId = 4;
                categoryName = "PC Server";
            } else if (message.contains("linh kiện") || message.contains("card") || 
                      message.contains("cpu") || message.contains("ram") || 
                      message.contains("ssd") || message.contains("ổ cứng")) {
                categoryId = 6;
                categoryName = "Linh kiện máy tính";
            } else if (message.contains("gaming gear") || message.contains("ghế") || 
                      message.contains("bàn phím") || message.contains("chuột")) {
                categoryId = 7;
                categoryName = "Gaming Gear";
            }
            
            // Xây dựng SQL query
            StringBuilder sql = new StringBuilder();
            sql.append("SELECT p.product_id, p.name, p.price, p.category_id, p.description, b.name as brand_name ");
            sql.append("FROM Product p ");
            sql.append("LEFT JOIN Brand b ON p.brand_id = b.brand_id ");
            sql.append("WHERE 1=1 ");
            
            if (minPrice != null || maxPrice != null) {
                if (minPrice != null) {
                    sql.append("AND p.price >= ? ");
                }
                if (maxPrice != null) {
                    sql.append("AND p.price <= ? ");
                }
            }
            
            // Filter theo category nếu có
            if (categoryId != null) {
                sql.append("AND p.category_id = ? ");
            }
            
            sql.append("ORDER BY p.price");
            
            PreparedStatement stmt = connection.prepareStatement(sql.toString());
            
            // Set parameters
            int paramIndex = 1;
            if (minPrice != null) {
                stmt.setDouble(paramIndex++, minPrice);
            }
            if (maxPrice != null) {
                stmt.setDouble(paramIndex++, maxPrice);
            }
            if (categoryId != null) {
                stmt.setInt(paramIndex++, categoryId);
            }
            
            ResultSet rs = stmt.executeQuery();
            
            // Format response
            response.append("🔍 **Kết quả tìm kiếm cho: ").append(userQuery).append("**\n\n");
            
            // Thêm thông tin filter nếu có
            if (categoryId != null) {
                response.append("📂 **Loại sản phẩm:** ").append(categoryName).append("\n");
            }
            if (minPrice != null || maxPrice != null) {
                response.append("💰 **Khoảng giá:** ");
                if (minPrice != null && maxPrice != null) {
                    response.append(String.format("%,.0f - %,.0f VNĐ", minPrice, maxPrice));
                } else if (minPrice != null) {
                    response.append("Từ ").append(String.format("%,.0f VNĐ", minPrice));
                } else if (maxPrice != null) {
                    response.append("Đến ").append(String.format("%,.0f VNĐ", maxPrice));
                }
                response.append("\n\n");
            }
            
            int count = 0;
            while (rs.next()) {
                count++;
                int productId = rs.getInt("product_id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                String description = rs.getString("description");
                String brandName = rs.getString("brand_name");
                
                response.append("📦 **").append(name).append("**\n");
                response.append("💰 Giá: ").append(String.format("%,.0f VNĐ", price)).append("\n");
                response.append("🏷️ Thương hiệu: ").append(brandName).append("\n");
                response.append("📝 Mô tả: ").append(description).append("\n");
                response.append("🔗 Xem chi tiết: [Click here](product-detail?id=").append(productId).append(")\n\n");
            }
            
            if (count == 0) {
                response.append("❌ Không tìm thấy sản phẩm nào phù hợp với yêu cầu của bạn.\n");
                response.append("💡 **Gợi ý:** Thử mở rộng khoảng giá hoặc loại sản phẩm.\n");
            } else if (count > 10) {
                response.append("... và ").append(count - 10).append(" sản phẩm khác.\n");
                response.append("💡 **Gợi ý:** Thử thêm điều kiện tìm kiếm để thu hẹp kết quả.\n");
            }
            
            connection.close();
            
        } catch (SQLException e) {
            response.append("❌ Có lỗi xảy ra khi tìm kiếm sản phẩm: ").append(e.getMessage());
        } catch (Exception e) {
            response.append("❌ Có lỗi xảy ra: ").append(e.getMessage());
        }
        
        return response.toString();
    }

    private String getGeminiResponse(String userMessage) {
        // Giữ nguyên logic Gemini cũ
        try {
            // API key và URL của Gemini
            String apiKey = "AIzaSyBxGQqQqQqQqQqQqQqQqQqQqQqQqQqQqQ";
            String url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + apiKey;
            
            // Tạo request body
            String requestBody = "{\n" +
                "  \"contents\": [\n" +
                "    {\n" +
                "      \"parts\": [\n" +
                "        {\n" +
                "          \"text\": \"Bạn là một trợ lý AI thân thiện của ZoneTech, một cửa hàng bán máy tính và linh kiện. Hãy trả lời bằng tiếng Việt một cách tự nhiên và hữu ích. Nếu khách hàng hỏi về sản phẩm, hãy gợi ý họ sử dụng tính năng tìm kiếm sản phẩm của chúng tôi.\\n\\nCâu hỏi của khách hàng: " + userMessage + "\"\n" +
                "        }\n" +
                "      ]\n" +
                "    }\n" +
                "  ]\n" +
                "}";
            
            // Tạo HTTP request
            java.net.http.HttpClient client = java.net.http.HttpClient.newHttpClient();
            java.net.http.HttpRequest request = java.net.http.HttpRequest.newBuilder()
                .uri(java.net.URI.create(url))
                .header("Content-Type", "application/json")
                .POST(java.net.http.HttpRequest.BodyPublishers.ofString(requestBody))
                .build();
            
            // Gửi request và nhận response
            java.net.http.HttpResponse<String> httpResponse = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString());
            
            if (httpResponse.statusCode() == 200) {
                // Parse JSON response
                String responseBody = httpResponse.body();
                
                // Tìm text trong response
                int textStart = responseBody.indexOf("\"text\": \"");
                if (textStart != -1) {
                    textStart += 9;
                    int textEnd = responseBody.indexOf("\"", textStart);
                    if (textEnd != -1) {
                        String geminiResponse = responseBody.substring(textStart, textEnd);
                        // Unescape JSON
                        geminiResponse = geminiResponse.replace("\\n", "\n").replace("\\\"", "\"");
                        return geminiResponse;
                    }
                }
                
                return "Xin lỗi, tôi không thể xử lý câu trả lời từ AI. Vui lòng thử lại.";
            } else {
                return "Xin lỗi, có lỗi xảy ra khi kết nối với AI. Vui lòng thử lại sau.";
            }
            
        } catch (Exception e) {
            System.out.println("Error calling Gemini API: " + e.getMessage());
            return "Xin lỗi, có lỗi xảy ra. Vui lòng thử lại sau.";
        }
    }

    private void sendJsonError(HttpServletResponse response, PrintWriter out, int status, String message) {
        System.out.println("ChatbotServlet: Sending error response - Status: " + status + ", Message: " + message);
        response.setStatus(status);
        JsonObject errorResponse = new JsonObject();
        errorResponse.addProperty("error", message);
        out.write(errorResponse.toString());
    }
}
