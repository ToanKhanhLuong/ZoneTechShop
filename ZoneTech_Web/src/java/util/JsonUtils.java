package util;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

/**
 * Utility class để xử lý JSON encoding an toàn cho tiếng Việt
 */
public class JsonUtils {
    
    /**
     * Escape string để sử dụng trong JSON
     */
    public static String escapeJsonString(String input) {
        if (input == null) {
            return "";
        }
        
        return input.replace("\\", "\\\\")
                   .replace("\"", "\\\"")
                   .replace("\b", "\\b")
                   .replace("\f", "\\f")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
    
    /**
     * Tạo JSON response an toàn
     */
    public static String createJsonResponse(boolean success, String message) {
        String escapedMessage = escapeJsonString(message);
        return "{\"success\": " + success + ", \"message\": \"" + escapedMessage + "\"}";
    }
    
    /**
     * Tạo JSON response với action note
     */
    public static String createActionNoteResponse(boolean success, String actionNote) {
        String escapedActionNote = escapeJsonString(actionNote);
        return "{\"success\": " + success + ", \"actionNote\": \"" + escapedActionNote + "\"}";
    }
    
    /**
     * Encode URL parameter an toàn
     */
    public static String encodeUrlParameter(String input) {
        if (input == null) {
            return "";
        }
        try {
            return URLEncoder.encode(input, StandardCharsets.UTF_8.toString());
        } catch (UnsupportedEncodingException e) {
            return input;
        }
    }
} 