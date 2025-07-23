package control;

import dao.BrandDAO;
import entity.Brand;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "BrandManagementServlet", urlPatterns = {"/manager-brand"})
public class ManagerBrand extends HttpServlet {
    private BrandDAO brandDAO = new BrandDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Brand editBrand = brandDAO.getBrandById(editId);
                request.setAttribute("editBrand", editBrand);
                // fall through to list
            case "list":
            default:
                List<Brand> brands = brandDAO.getAllBrands();
                request.setAttribute("brands", brands);
                request.getRequestDispatcher("ManagerBrand.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "add";
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String message = null;
        boolean result = false;
        switch (action) {
            case "add":
                result = brandDAO.addBrand(new Brand(0, name, description));
                message = result ? "Thêm thương hiệu thành công!" : "Thêm thương hiệu thất bại!";
                break;
            case "edit":
                int id = Integer.parseInt(request.getParameter("id"));
                result = brandDAO.updateBrand(new Brand(id, name, description));
                message = result ? "Cập nhật thương hiệu thành công!" : "Cập nhật thương hiệu thất bại!";
                break;
            case "delete":
                int delId = Integer.parseInt(request.getParameter("id"));
                result = brandDAO.deleteBrand(delId);
                message = result ? "Xóa thương hiệu thành công!" : "Xóa thương hiệu thất bại!";
                break;
        }
        request.getSession().setAttribute(result ? "successMessage" : "errorMessage", message);
        response.sendRedirect("manager-brand");
    }
} 