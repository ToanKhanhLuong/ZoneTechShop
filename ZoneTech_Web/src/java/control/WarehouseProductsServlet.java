package control;

import dao.ProductWarehouseDAO;
import dao.WarehouseDAO;
import entity.Product;
import entity.Warehouse;
import entity.ProductWarehouse;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "WarehouseProductsServlet", urlPatterns = {"/warehouse-products"})
public class WarehouseProductsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String warehouseIdStr = request.getParameter("warehouseId");
        int warehouseId = 0;
        try {
            warehouseId = Integer.parseInt(warehouseIdStr);
        } catch (Exception e) {
            response.sendRedirect("error.jsp");
            return;
        }
        ProductWarehouseDAO pwDAO = new ProductWarehouseDAO();
        List<ProductWarehouse> productWarehouses = pwDAO.getProductsByWarehouseId(warehouseId);
        WarehouseDAO warehouseDAO = new WarehouseDAO();
        Warehouse warehouse = warehouseDAO.getWarehouseById(warehouseId);
        request.setAttribute("productWarehouses", productWarehouses);
        request.setAttribute("warehouse", warehouse);
        request.getRequestDispatcher("WarehouseProducts.jsp").forward(request, response);
    }
} 