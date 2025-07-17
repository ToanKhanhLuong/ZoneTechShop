package control;

import dao.DAOUser;
import dao.LoginDAO;
import entity.account;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name = "EditProfileControl", urlPatterns = {"/editProfile"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1 MB
        maxFileSize = 1024 * 1024 * 10, // 10 MB
        maxRequestSize = 1024 * 1024 * 15 // 15 MB
)
public class AccountManagement extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String service = request.getParameter("service");
        if ("editProfile".equals(service)) {
            HttpSession session = request.getSession();
            account currentUser = (account) session.getAttribute("acc");

            if (currentUser == null) {
                response.sendRedirect("Login.jsp");
                return;
            }

            // Get form data
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String ward = request.getParameter("ward");
            String district = request.getParameter("district");
            String province = request.getParameter("province");
            String oldPassword = request.getParameter("oldPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            // Handle avatar upload
            String avatarPath = currentUser.getAvatar(); // Keep existing avatar by default
            Part filePart = request.getPart("avatar");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + getSubmittedFileName(filePart);
                String uploadPath = getServletContext().getRealPath("/uploads");

                // Create uploads directory if it doesn't exist
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                // Save the file
                Path path = Paths.get(uploadPath + File.separator + fileName);
                Files.copy(filePart.getInputStream(), path);

                // Update avatar path
                avatarPath = "uploads/" + fileName;
            }

            // Handle password change if provided
            if (oldPassword != null && !oldPassword.isEmpty()) {
                if (newPassword == null || newPassword.isEmpty() || !newPassword.equals(confirmPassword)) {
                    request.setAttribute("mess", "New passwords do not match!");
                    request.getRequestDispatcher("EditProfile.jsp").forward(request, response);
                    return;
                }

                // Verify old password
                if (!BCrypt.checkpw(oldPassword, currentUser.getPassword())) {
                    request.setAttribute("mess", "Old password is incorrect!");
                    request.getRequestDispatcher("EditProfile.jsp").forward(request, response);
                    return;
                }

                // Update password
                currentUser.setPassword(BCrypt.hashpw(newPassword, BCrypt.gensalt()));
            }

            // Update other fields
            currentUser.setName(name);
            currentUser.setPhone(phone);
            currentUser.setAddress(address);
            currentUser.setWard(ward);
            currentUser.setDistrict(district);
            currentUser.setProvince(province);
            currentUser.setAvatar(avatarPath);

            // Save to database
            LoginDAO dao = new LoginDAO();
            boolean success = dao.updateProfile(currentUser);

            if (success) {
                session.setAttribute("acc", currentUser);
                response.sendRedirect("Profile.jsp");
            } else {
                request.setAttribute("mess", "Failed to update profile!");
                request.getRequestDispatcher("EditProfile.jsp").forward(request, response);
            }
        } else if ("access".equals(service)) {
            //List all User 
            List<account> listUser = new ArrayList<>();
            DAOUser dao = new DAOUser();
            listUser = dao.getAllUser();
            request.setAttribute("listUser", listUser);
             request.getRequestDispatcher("/AdminConsole/access.jsp").forward(request, response);
        } else if ("products".equals(service)) {
            
            request.getRequestDispatcher("admin-product").forward(request, response);
        } else if ("orders".equals(service)) {
            
            request.getRequestDispatcher("/AdminConsole/orders.jsp").forward(request, response);
        } else if ("updateUserRole".equals(service)) {
            String userIdStr = request.getParameter("user_id");
            String roleIdStr = request.getParameter("role_id");
            System.out.println("user_id: " + userIdStr);
            System.out.println("role_id: " + roleIdStr);
            if (userIdStr != null && !userIdStr.isEmpty() && roleIdStr != null && !roleIdStr.isEmpty()) {
                try {
                    int userId = Integer.parseInt(userIdStr);
                    int roleId = Integer.parseInt(roleIdStr);
                    DAOUser daoUser = new DAOUser();
                    boolean success = daoUser.updateUserRole(userId, roleId);
                    if (success) {
                        request.setAttribute("message", "User role updated successfully!");
                    } else {
                        request.setAttribute("error", "Failed to update user role.");
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "Invalid User ID or Role ID format.");
                    System.out.println("NumberFormatException in updateUserRole: " + e.getMessage());
                }
            } else {
                request.setAttribute("error", "User ID or Role ID cannot be empty.");
            }
            request.getRequestDispatcher("editProfile?service=access").forward(request, response);
        } else if ("deleteUser".equals(service)) {
            String userIdStr = request.getParameter("user_id");

            if (userIdStr != null && !userIdStr.isEmpty()) {
                try {
                    int userId = Integer.parseInt(userIdStr);
                    DAOUser daoUser = new DAOUser();
                    boolean success = daoUser.deleteUser(userId);
                    if (success) {
                        request.setAttribute("message", "User deleted successfully!");
                    } else {
                        request.setAttribute("error", "Failed to delete user.");
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "Invalid User ID format.");
                    System.out.println("NumberFormatException in deleteUser: " + e.getMessage());
                }
            } else {
                request.setAttribute("error", "User ID cannot be empty.");
            }
            request.getRequestDispatcher("editProfile?service=access").forward(request, response);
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
