/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package control;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author admin
 */
@WebServlet(name = "ChatbotServlet", urlPatterns = {"/chatbot"})
public class ChatbotServlet extends HttpServlet {

    // Using the current recommended model and API version for generateContent
    private static final String API_KEY = "AIzaSyB8NR79zbbCY_TjSSP60FQZDsvxsDm4sF8";
    private static final String API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + API_KEY;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Set character encoding for the request to ensure proper reading of parameters
        request.setCharacterEncoding("UTF-8");

        System.out.println("ChatbotServlet: Request received");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            String userMessage = request.getParameter("message");
            System.out.println("ChatbotServlet: User message: " + userMessage);
            
            if (userMessage == null || userMessage.trim().isEmpty()) {
                System.out.println("ChatbotServlet: Empty message received");
                sendJsonError(response, out, 400, "Message cannot be empty");
                return;
            }

            // Prepare the request body
            System.out.println("ChatbotServlet: Preparing request body");
            JsonObject part = new JsonObject();
            part.addProperty("text", userMessage);
            
            JsonArray parts = new JsonArray();
            parts.add(part);
            
            JsonObject content = new JsonObject();
            content.add("parts", parts);
            
            JsonArray contents = new JsonArray();
            contents.add(content);
            
            JsonObject body = new JsonObject();
            body.add("contents", contents);

            // Add safety settings
            JsonObject safetySettings = new JsonObject();
            safetySettings.addProperty("category", "HARM_CATEGORY_HARASSMENT");
            safetySettings.addProperty("threshold", "BLOCK_MEDIUM_AND_ABOVE");
            
            JsonArray safetySettingsArray = new JsonArray();
            safetySettingsArray.add(safetySettings);
            body.add("safety_settings", safetySettingsArray);

            String requestBodyString = body.toString();
            System.out.println("ChatbotServlet: Request body: " + requestBodyString);

            // Create connection
            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Accept", "application/json");
            conn.setDoOutput(true);
            conn.setConnectTimeout(30000);
            conn.setReadTimeout(30000);

            // Send request
            System.out.println("ChatbotServlet: Sending request to Gemini API");
            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = requestBodyString.getBytes("utf-8");
                os.write(input, 0, input.length);
            }

            // Get response
            int responseCode = conn.getResponseCode();
            System.out.println("ChatbotServlet: Response code: " + responseCode);

            if (responseCode != HttpURLConnection.HTTP_OK) {
                StringBuilder errorResponse = new StringBuilder();
                try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getErrorStream(), "utf-8"))) {
                    String responseLine;
                    while ((responseLine = br.readLine()) != null) {
                        errorResponse.append(responseLine.trim());
                    }
                }
                System.out.println("ChatbotServlet: Error response from API: " + errorResponse.toString());
                sendJsonError(response, out, responseCode, "API request failed: " + errorResponse.toString());
                return;
            }

            // Read response
            StringBuilder jsonResponse = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "utf-8"))) {
                String responseLine;
                while ((responseLine = br.readLine()) != null) {
                    jsonResponse.append(responseLine.trim());
                }
            }
            
            String json = jsonResponse.toString();
            System.out.println("ChatbotServlet: API response: " + json);

            JsonObject jsonObj = JsonParser.parseString(json).getAsJsonObject();

            if (!jsonObj.has("candidates") || jsonObj.getAsJsonArray("candidates").size() == 0) {
                System.out.println("ChatbotServlet: No candidates in response");
                sendJsonError(response, out, 500, "No response from AI model");
                return;
            }

            JsonObject candidate = jsonObj.getAsJsonArray("candidates").get(0).getAsJsonObject();
            if (!candidate.has("content")) {
                System.out.println("ChatbotServlet: No content in candidate");
                sendJsonError(response, out, 500, "Invalid response format from AI model");
                return;
            }

            JsonObject contentObj = candidate.getAsJsonObject("content");
            if (!contentObj.has("parts") || contentObj.getAsJsonArray("parts").size() == 0) {
                System.out.println("ChatbotServlet: No parts in content");
                sendJsonError(response, out, 500, "No content parts in AI response");
                return;
            }

            String reply = contentObj.getAsJsonArray("parts")
                .get(0).getAsJsonObject()
                .get("text").getAsString();

            System.out.println("ChatbotServlet: Sending successful response");
            JsonObject successResponse = new JsonObject();
            successResponse.addProperty("reply", reply);
            out.write(successResponse.toString());
        } catch (Exception e) {
            System.out.println("ChatbotServlet: Exception occurred");
            e.printStackTrace();
            sendJsonError(response, out, 500, "Internal server error: " + e.getMessage());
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
