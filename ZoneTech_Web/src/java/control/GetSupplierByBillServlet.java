package control;

import dao.ImportBillDAO;
import entity.ImportBill;
import dal.DBContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/get-supplier-by-bill")
public class GetSupplierByBillServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String billCode = request.getParameter("billCode");
        response.setContentType("application/json;charset=UTF-8");
        try (Connection conn = new DBContext().getConnection()) {
            ImportBillDAO billDAO = new ImportBillDAO(conn);
            ImportBill bill = billDAO.getImportBillByCode(billCode);
            if (bill != null) {
                response.getWriter().write("{\"supplierId\":" + bill.getSupplierId() + "}");
            } else {
                response.getWriter().write("{}");
            }
        } catch (Exception e) {
            response.getWriter().write("{}");
        }
    }
} 