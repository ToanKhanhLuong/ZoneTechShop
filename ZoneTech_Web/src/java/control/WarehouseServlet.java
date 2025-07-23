package control;

import dao.WarehouseDAO;
import entity.Warehouse;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import dao.DAOUser;
import entity.User;
import java.util.HashMap;
import java.util.Map;
import entity.account;

@WebServlet(name = "WarehouseServlet", urlPatterns = {"/warehouse-management"})
public class WarehouseServlet extends HttpServlet {
    private WarehouseDAO warehouseDAO = new WarehouseDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";
        try {
            switch (action) {
                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    Warehouse editWarehouse = warehouseDAO.getWarehouseById(editId);
                    request.setAttribute("editWarehouse", editWarehouse);
                    // fall through to list
                case "list":
                default:
                    List<Warehouse> warehouses = warehouseDAO.getAllWarehouses();
                    // Lấy tên user cho từng kho
                    DAOUser userDAO = new DAOUser();
                    Map<Integer, String> userNameMap = new HashMap<>();
                    for (Warehouse w : warehouses) {
                        int uid = w.getUserId();
                        if (uid > 0 && !userNameMap.containsKey(uid)) {
                            User u = userDAO.getUserById(uid);
                           if (u != null && u.getUserName() != null && !u.getUserName().isEmpty()) {
                                userNameMap.put(uid, u.getUserName());
                            } else {
                                // Nếu không có User, thử lấy từ account
                                for (account acc : userDAO.getAllUser()) {
                                    if (acc.getUser_id() == uid) {
                                        userNameMap.put(uid, acc.getName());
                                        break;
                                    }
                                }
                                if (!userNameMap.containsKey(uid)) {
                                    userNameMap.put(uid, "(Không xác định)");
                                }
                            }
                        }
                    }
                    // Lấy danh sách user cho select box
                    List<account> allUsers = userDAO.getAllUser();
                    request.setAttribute("warehouses", warehouses);
                    request.setAttribute("userNameMap", userNameMap);
                    request.setAttribute("allUsers", allUsers);
                    request.getRequestDispatcher("WarehouseManagement.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "add";
        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String userIdStr = request.getParameter("user_id");
        int userId = 0;
        if (userIdStr != null && !userIdStr.isEmpty()) {
            userId = Integer.parseInt(userIdStr);
        }
        String message = null;
        boolean result = false;
        try {
            switch (action) {
                case "add":
                    result = warehouseDAO.addWarehouse(new Warehouse(0, name, location, userId));
                    message = result ? "Thêm kho thành công!" : "Thêm kho thất bại!";
                    break;
                case "edit":
                    int id = Integer.parseInt(request.getParameter("id"));
                    result = warehouseDAO.updateWarehouse(new Warehouse(id, name, location, userId));
                    message = result ? "Cập nhật kho thành công!" : "Cập nhật kho thất bại!";
                    break;
                case "delete":
                    int delId = Integer.parseInt(request.getParameter("id"));
                    result = warehouseDAO.deleteWarehouse(delId);
                    message = result ? "Xóa kho thành công!" : "Xóa kho thất bại!";
                    break;
            }
            request.getSession().setAttribute(result ? "successMessage" : "errorMessage", message);
            response.sendRedirect("warehouse-management");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Có lỗi xảy ra khi xử lý kho!");
            response.sendRedirect("warehouse-management");
        }
    }
} 