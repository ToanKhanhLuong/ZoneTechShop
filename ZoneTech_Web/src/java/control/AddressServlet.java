/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package control;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

/**
 *
 * @author admin
 */

public class AddressServlet extends HttpServlet {
    private static final String GHN_TOKEN = "d486ace9-5d65-11f0-a62d-4e0fdd2786c5";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String type = request.getParameter("type");
        String apiUrl = null;

        if (type == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing 'type' parameter");
            return;
        }

        switch (type) {
            case "province":
                apiUrl = "https://online-gateway.ghn.vn/shiip/public-api/master-data/province";
                break;

            case "district":
                String provinceId = request.getParameter("province_id");
                if (provinceId == null || provinceId.isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing 'province_id'");
                    return;
                }
                apiUrl = "https://online-gateway.ghn.vn/shiip/public-api/master-data/district?province_id=" + provinceId;
                break;

            case "ward":
                String districtId = request.getParameter("district_id");
                if (districtId == null || districtId.isEmpty()) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing 'district_id'");
                    return;
                }
                apiUrl = "https://online-gateway.ghn.vn/shiip/public-api/master-data/ward?district_id=" + districtId;
                break;

            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid 'type' value");
                return;
        }

        sendGetRequest(apiUrl, response);
    }

    private void sendGetRequest(String apiUrl, HttpServletResponse response) throws IOException {
    HttpURLConnection con = (HttpURLConnection) new URL(apiUrl).openConnection();
    con.setRequestMethod("GET");
    con.setRequestProperty("Token", GHN_TOKEN);
    con.setRequestProperty("Content-Type", "application/json; charset=UTF-8");

    int status = con.getResponseCode();
    BufferedReader in = new BufferedReader(new InputStreamReader(
        status >= 400 ? con.getErrorStream() : con.getInputStream(), "UTF-8"));

    String inputLine;
    StringBuilder content = new StringBuilder();
    while ((inputLine = in.readLine()) != null) {
        content.append(inputLine);
    }
    in.close();
    con.disconnect();

    // Đảm bảo response servlet trả đúng UTF-8
    response.setCharacterEncoding("UTF-8");
    response.setContentType("application/json; charset=UTF-8");
    PrintWriter out = response.getWriter();
    out.write(content.toString());
    out.flush();
    
    System.out.println("GHN Response: " + content.toString());

}

}
