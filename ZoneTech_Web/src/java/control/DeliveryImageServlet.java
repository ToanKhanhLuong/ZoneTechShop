package control;

import com.google.gson.JsonObject;
import dao.DeliveryOrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet(name = "DeliveryImageServlet", urlPatterns = {"/delivery-image"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class DeliveryImageServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String deliveryOrderIdStr = request.getParameter("deliveryOrderId");
            Part filePart = request.getPart("deliveryImage");
            
            if (deliveryOrderIdStr == null || deliveryOrderIdStr.trim().isEmpty()) {
                sendJsonError(response, out, 400, "Delivery Order ID is required");
                return;
            }
            
            if (filePart == null) {
                sendJsonError(response, out, 400, "Delivery image is required");
                return;
            }
            
            int deliveryOrderId = Integer.parseInt(deliveryOrderIdStr);
            
            // Tạo thư mục uploads nếu chưa tồn tại
            String uploadPath = getServletContext().getRealPath("/uploads/delivery");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            // Tạo tên file unique
            String fileName = getSubmittedFileName(filePart);
            String fileExtension = "";
            if (fileName != null && fileName.contains(".")) {
                fileExtension = fileName.substring(fileName.lastIndexOf("."));
            }
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd_HHmmss");
            String timestamp = sdf.format(new Date());
            String newFileName = "delivery_" + deliveryOrderId + "_" + timestamp + fileExtension;
            
            // Lưu file
            String filePath = uploadPath + File.separator + newFileName;
            filePart.write(filePath);
            
            // Lưu đường dẫn tương đối vào database
            String relativePath = "uploads/delivery/" + newFileName;
            
            DeliveryOrderDAO deliveryOrderDAO = new DeliveryOrderDAO();
            System.out.println("DeliveryImageServlet: Saving delivery image for order " + deliveryOrderId + " with image " + relativePath);
            boolean success = deliveryOrderDAO.saveDeliveryImage(deliveryOrderId, relativePath);
            System.out.println("DeliveryImageServlet: Save image result: " + success);
            
            if (success) {
                JsonObject successResponse = new JsonObject();
                successResponse.addProperty("success", true);
                successResponse.addProperty("message", "Ảnh xác nhận giao hàng đã được lưu thành công");
                successResponse.addProperty("imagePath", relativePath);
                out.write(successResponse.toString());
            } else {
                sendJsonError(response, out, 500, "Không thể lưu ảnh xác nhận giao hàng");
            }
            
        } catch (Exception e) {
            System.out.println("DeliveryImageServlet: Exception occurred");
            e.printStackTrace();
            sendJsonError(response, out, 500, "Internal server error: " + e.getMessage());
        }
    }
    
    private String getSubmittedFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }

    private void sendJsonError(HttpServletResponse response, PrintWriter out, int status, String message) {
        System.out.println("DeliveryImageServlet: Sending error response - Status: " + status + ", Message: " + message);
        response.setStatus(status);
        JsonObject errorResponse = new JsonObject();
        errorResponse.addProperty("success", false);
        errorResponse.addProperty("error", message);
        out.write(errorResponse.toString());
    }
} 