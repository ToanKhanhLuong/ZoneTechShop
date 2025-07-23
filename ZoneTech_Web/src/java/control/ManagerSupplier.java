package control;

import dao.SupplierDAO;
import entity.Supplier;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ManagerSupplier", urlPatterns = {"/manager-supplier"})
public class ManagerSupplier extends HttpServlet {
    private SupplierDAO supplierDAO = new SupplierDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Supplier editSupplier = supplierDAO.getSupplierById(editId);
                request.setAttribute("editSupplier", editSupplier);
                // fall through to list
            case "list":
            default:
                List<Supplier> suppliers = supplierDAO.getAllSuppliers();
                request.setAttribute("suppliers", suppliers);
                request.getRequestDispatcher("ManagerSupplier.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "add";
        String name = request.getParameter("name");
        String warehouseIdStr = request.getParameter("warehouse_id");
        int warehouseId = 0;
        if (warehouseIdStr != null && !warehouseIdStr.isEmpty()) {
            warehouseId = Integer.parseInt(warehouseIdStr);
        }
        String message = null;
        boolean result = false;
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        switch (action) {
            case "add":
                result = supplierDAO.addSupplier(new Supplier(0, name, warehouseId, phone, email));
                message = result ? "Thêm nhà cung cấp thành công!" : "Thêm nhà cung cấp thất bại!";
                break;
            case "edit":
                int id = Integer.parseInt(request.getParameter("id"));
                result = supplierDAO.updateSupplier(new Supplier(id, name, warehouseId, phone, email));
                message = result ? "Cập nhật nhà cung cấp thành công!" : "Cập nhật nhà cung cấp thất bại!";
                break;
            case "delete":
                int delId = Integer.parseInt(request.getParameter("id"));
                result = supplierDAO.deleteSupplier(delId);
                message = result ? "Xóa nhà cung cấp thành công!" : "Xóa nhà cung cấp thất bại!";
                break;
        }
        request.getSession().setAttribute(result ? "successMessage" : "errorMessage", message);
        response.sendRedirect("manager-supplier");
    }
} 