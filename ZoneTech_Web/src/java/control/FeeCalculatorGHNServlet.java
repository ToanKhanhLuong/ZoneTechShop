package control;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "FeeCalculatorGHNServlet", urlPatterns = {"/ghn/fee"})
public class FeeCalculatorGHNServlet extends HttpServlet {

    private static final String GHN_TOKEN = "d486ace9-5d65-11f0-a62d-4e0fdd2786c5";
    private static final String SHOP_ID = "985003";
    private static final String GHN_API_URL = "https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/fee";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");

        PrintWriter out = response.getWriter();
        String path = request.getServletPath();
        try {
            if (request.getRequestURI().endsWith("/calc-by-name")) {
                // 1. Nhận tên district, ward từ người dùng
                String districtName = request.getParameter("districtName");
                String wardName = request.getParameter("wardName");
                int fromDistrict = Integer.parseInt(request.getParameter("from_district"));
                int serviceId = Integer.parseInt(request.getParameter("service_id"));
                int weight = Integer.parseInt(request.getParameter("weight"));
                int insuranceValue = Integer.parseInt(request.getParameter("insurance_value"));
                int length = Integer.parseInt(request.getParameter("length"));
                int width = Integer.parseInt(request.getParameter("width"));
                int height = Integer.parseInt(request.getParameter("height"));

                // 2. Gọi GHN API /district để lấy district_id
                int toDistrict = getDistrictIdByName(districtName);
                if (toDistrict == -1) throw new Exception("Không tìm thấy district_id cho " + districtName);
                // 3. Gọi GHN API /ward?district_id=... để lấy ward_code
                String toWardCode = getWardCodeByName(toDistrict, wardName);
                if (toWardCode == null) throw new Exception("Không tìm thấy ward_code cho " + wardName);
                // 4. Gọi lại logic tính phí ship
                int shipFee = calculateShipFee(fromDistrict, toDistrict, toWardCode, serviceId, weight, insuranceValue, length, width, height);
                // 5. Trả về JSON
                out.print("{\"shipFee\":" + shipFee + "}");
                return;
            }
            // Nhận tham số từ frontend hoặc Postman
            int fromDistrict = Integer.parseInt(request.getParameter("from_district"));
            int toDistrict = Integer.parseInt(request.getParameter("to_district"));
            String toWardCode = request.getParameter("to_ward_code");
            int serviceId = Integer.parseInt(request.getParameter("service_id"));
            int weight = Integer.parseInt(request.getParameter("weight"));
            int insuranceValue = Integer.parseInt(request.getParameter("insurance_value"));
            int length = Integer.parseInt(request.getParameter("length"));
            int width = Integer.parseInt(request.getParameter("width"));
            int height = Integer.parseInt(request.getParameter("height"));

            // Tạo JSON body (dùng chuỗi nối cho Java 8/11)
            String jsonInputString = "{" +
                "\"service_id\":" + serviceId + "," +
                "\"insurance_value\":" + insuranceValue + "," +
                "\"from_district_id\":" + fromDistrict + "," +
                "\"to_district_id\":" + toDistrict + "," +
                "\"to_ward_code\":\"" + toWardCode + "\"," +
                "\"height\":" + height + "," +
                "\"length\":" + length + "," +
                "\"weight\":" + weight + "," +
                "\"width\":" + width +
                "}";

            // Gửi POST request tới GHN API
            URL url = new URL(GHN_API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Token", GHN_TOKEN);
            conn.setRequestProperty("ShopId", SHOP_ID);

            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = jsonInputString.getBytes(StandardCharsets.UTF_8);
                os.write(input, 0, input.length);
            }

            int status = conn.getResponseCode();
            BufferedReader reader = new BufferedReader(new InputStreamReader(
                    status >= 200 && status < 300 ?
                            conn.getInputStream() :
                            conn.getErrorStream(),
                    StandardCharsets.UTF_8
            ));

            StringBuilder responseBody = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                responseBody.append(line);
            }
            conn.disconnect();

            response.setStatus(status);
            out.print(responseBody.toString());

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"success\": false, \"error\": \"" + e.getMessage().replace("\"", "'") + "\"}");
        } finally {
            out.close();
        }
    }

    // Hàm tiện ích lấy district_id từ districtName
    private int getDistrictIdByName(String districtName) throws IOException {
        URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/master-data/district");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("Token", GHN_TOKEN);
        conn.setDoOutput(true);
        conn.getOutputStream().write("{}".getBytes(StandardCharsets.UTF_8));
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        int id = -1;
        if (json.contains(districtName)) {
            int idx = json.indexOf(districtName);
            int idIdx = json.lastIndexOf("district_id", idx);
            if (idIdx != -1) {
                String sub = json.substring(idIdx, idx);
                String[] parts = sub.split(":");
                if (parts.length > 1) {
                    String num = parts[parts.length - 1].replaceAll("[^0-9]", "");
                    if (!num.isEmpty()) id = Integer.parseInt(num);
                }
            }
        }
        return id;
    }
    // Hàm tiện ích lấy ward_code từ wardName
    private String getWardCodeByName(int districtId, String wardName) throws IOException {
        URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/master-data/ward?district_id=" + districtId);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Token", GHN_TOKEN);
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        if (json.contains(wardName)) {
            int idx = json.indexOf(wardName);
            int codeIdx = json.lastIndexOf("ward_code", idx);
            if (codeIdx != -1) {
                int start = json.indexOf(":", codeIdx) + 1;
                int end = json.indexOf(",", start);
                if (start > 0 && end > start) {
                    return json.substring(start, end).replaceAll("[\"{}]", "").trim();
                }
            }
        }
        return null;
    }
    // Hàm tiện ích gọi lại GHN fee API
    private int calculateShipFee(int fromDistrict, int toDistrict, String toWardCode, int serviceId, int weight, int insuranceValue, int length, int width, int height) throws IOException {
        String jsonInputString = "{" +
            "\"service_id\":" + serviceId + "," +
            "\"insurance_value\":" + insuranceValue + "," +
            "\"from_district_id\":" + fromDistrict + "," +
            "\"to_district_id\":" + toDistrict + "," +
            "\"to_ward_code\":\"" + toWardCode + "\"," +
            "\"height\":" + height + "," +
            "\"length\":" + length + "," +
            "\"weight\":" + weight + "," +
            "\"width\":" + width +
            "}";
        URL url = new URL(GHN_API_URL);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setDoOutput(true);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("Token", GHN_TOKEN);
        conn.setRequestProperty("ShopId", SHOP_ID);
        try (OutputStream os = conn.getOutputStream()) {
            byte[] input = jsonInputString.getBytes(StandardCharsets.UTF_8);
            os.write(input, 0, input.length);
        }
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        // Parse "total" từ JSON
        int total = -1;
        int idx = json.indexOf("\"total\":");
        if (idx != -1) {
            int start = idx + 8;
            int end = json.indexOf(",", start);
            if (end == -1) end = json.indexOf("}", start);
            if (end > start) {
                String num = json.substring(start, end).replaceAll("[^0-9]", "");
                if (!num.isEmpty()) total = Integer.parseInt(num);
            }
        }
        return total;
    }
    // Hàm tiện ích lấy tên tỉnh/thành từ provinceId
    public String getProvinceNameById(int provinceId) throws IOException {
        URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/master-data/province");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Token", GHN_TOKEN);
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        String idStr = "\"ProvinceID\":" + provinceId;
        int idx = json.indexOf(idStr);
        if (idx != -1) {
            int nameIdx = json.indexOf("\"ProvinceName\":\"", idx) + 16;
            int nameEnd = json.indexOf("\"", nameIdx);
            return json.substring(nameIdx, nameEnd);
        }
        return null;
    }
    // Hàm tiện ích lấy tên quận/huyện từ districtId
    public String getDistrictNameById(int districtId) throws IOException {
        URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/master-data/district");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Token", GHN_TOKEN);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);
        conn.getOutputStream().write("{}".getBytes(StandardCharsets.UTF_8));
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        String idStr = "\"DistrictID\":" + districtId;
        int idx = json.indexOf(idStr);
        if (idx != -1) {
            int nameIdx = json.indexOf("\"DistrictName\":\"", idx) + 16;
            int nameEnd = json.indexOf("\"", nameIdx);
            return json.substring(nameIdx, nameEnd);
        }
        return null;
    }
    // Hàm tiện ích lấy tên phường/xã từ wardCode (chuỗi)
    public String getWardNameByCode(String wardCode, int districtId) throws IOException {
        URL url = new URL("https://online-gateway.ghn.vn/shiip/public-api/master-data/ward?district_id=" + districtId);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Token", GHN_TOKEN);
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) response.append(line);
        conn.disconnect();
        String json = response.toString();
        String idStr = "\"WardCode\":\"" + wardCode + "\"";
        int idx = json.indexOf(idStr);
        if (idx != -1) {
            int nameIdx = json.indexOf("\"WardName\":\"", idx) + 12;
            int nameEnd = json.indexOf("\"", nameIdx);
            return json.substring(nameIdx, nameEnd);
        }
        return null;
    }

    public static void main(String[] args) throws Exception {
        FeeCalculatorGHNServlet test = new FeeCalculatorGHNServlet();
        int testProvinceId = 268; // ví dụ: Hà Nội
        int testDistrictId = 2045; // ví dụ: Quận Ba Đình
        String testWardCode = "221007"; // ví dụ: Phường Phúc Xá (cần đúng districtId)

        String provinceName = test.getProvinceNameById(testProvinceId);
        String districtName = test.getDistrictNameById(testDistrictId);
        String wardName = test.getWardNameByCode(testWardCode, testDistrictId);

        System.out.println("Province name for id " + testProvinceId + ": " + provinceName);
        System.out.println("District name for id " + testDistrictId + ": " + districtName);
        System.out.println("Ward name for code " + testWardCode + ": " + wardName);
    }
}
