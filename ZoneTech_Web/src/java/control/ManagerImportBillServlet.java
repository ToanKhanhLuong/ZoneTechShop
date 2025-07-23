package control;

import dao.ImportBillDAO;
import entity.ImportBill;
import dal.DBContext;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/ManagerImportBillServlet")
public class ManagerImportBillServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String detailCode = request.getParameter("detail");
        String filterCode = request.getParameter("filterCode");
        String filterSupplier = request.getParameter("filterSupplier");
        String filterStatus = request.getParameter("filterStatus");
        String filterCreator = request.getParameter("filterCreator");
        try (Connection conn = new DBContext().getConnection()) {
            ImportBillDAO billDAO = new ImportBillDAO(conn);
            List<ImportBill> billList = billDAO.getAllImportBills();
            // Lọc theo các filter nếu có
            if ((filterCode != null && !filterCode.isEmpty()) ||
                (filterSupplier != null && !filterSupplier.isEmpty()) ||
                (filterStatus != null && !filterStatus.isEmpty()) ||
                (filterCreator != null && !filterCreator.isEmpty())) {
                List<ImportBill> filtered = new java.util.ArrayList<>();
                for (ImportBill b : billList) {
                    boolean match = true;
                    if (filterCode != null && !filterCode.isEmpty() && (b.getCode() == null || !b.getCode().toLowerCase().contains(filterCode.toLowerCase()))) match = false;
                    if (filterSupplier != null && !filterSupplier.isEmpty() && (b.getSupplierId() != Integer.parseInt(filterSupplier))) match = false;
                    if (filterStatus != null && !filterStatus.isEmpty() && (b.getStatus() == null || !b.getStatus().equals(filterStatus))) match = false;
                    if (filterCreator != null && !filterCreator.isEmpty()) {
                        String creator = (b.getNote() != null && b.getNote().startsWith("CREATOR:")) ? b.getNote().substring(8).split(";")[0] : "";
                        if (!creator.toLowerCase().contains(filterCreator.toLowerCase())) match = false;
                    }
                    if (match) filtered.add(b);
                }
                billList = filtered;
            }
            request.setAttribute("billList", billList);
            // Lấy danh sách nhà cung cấp
            dao.SupplierDAO supplierDAO = new dao.SupplierDAO();
            List<entity.Supplier> supplierList = supplierDAO.getAllSuppliers();
            request.setAttribute("supplierList", supplierList);

            // Nếu có yêu cầu xem chi tiết bill
            if (detailCode != null && !detailCode.isEmpty()) {
ImportBill bill = billDAO.getImportBillByCode(detailCode);
                if (bill != null) {
                    dao.ImportBillDetailDAO detailDAO = new dao.ImportBillDetailDAO(conn);
                    List<entity.ImportBillDetail> detailList = new java.util.ArrayList<>();
                    java.util.Map<Integer, entity.Product> productMap = new java.util.HashMap<>();
                    dao.ProductDAO productDAO = new dao.ProductDAO();
                    // Lấy danh sách chi tiết sản phẩm của bill
                    String sql = "SELECT * FROM ImportBillDetail WHERE bill_id = ?";
                    try (java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, bill.getId());
                        try (java.sql.ResultSet rs = ps.executeQuery()) {
                            while (rs.next()) {
                                entity.ImportBillDetail d = new entity.ImportBillDetail();
                                d.setId(rs.getInt("id"));
                                d.setBillId(rs.getInt("bill_id"));
                                d.setProductId(rs.getInt("product_id"));
                                d.setQuantity(rs.getInt("quantity"));
                                d.setImportPrice(rs.getDouble("import_price"));
                                d.setTotalPrice(rs.getDouble("total_price"));
                                d.setBatchCode(rs.getString("batch_code"));
                                d.setExpiredDate(rs.getDate("expired_date"));
                                d.setNote(rs.getString("note"));
                                detailList.add(d);
                                // Lấy thông tin sản phẩm nếu chưa có
                                int pid = d.getProductId();
                                if (!productMap.containsKey(pid)) {
                                    entity.Product p = productDAO.getProductById(pid);
                                    if (p != null) productMap.put(pid, p);
                                }
                            }
                        }
                    }
                    request.setAttribute("detailBill", bill);
                    request.setAttribute("detailList", detailList);
                    request.setAttribute("productMap", productMap);
                    request.getRequestDispatcher("ImportBillDetail.jsp").forward(request, response);
                    return;
                }
            }
            request.getRequestDispatcher("ManagerImportBill.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
try (Connection conn = new DBContext().getConnection()) {
            if ("deleteBill".equals(action)) {
                String billCode = request.getParameter("billCode");
                if (billCode != null && !billCode.isEmpty()) {
                    ImportBillDAO billDAO = new ImportBillDAO(conn);
                    // Xóa chi tiết trước
                    entity.ImportBill bill = billDAO.getImportBillByCode(billCode);
                    if (bill != null) {
                        String sql = "DELETE FROM ImportBillDetail WHERE bill_id = ?";
                        try (java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setInt(1, bill.getId());
                            ps.executeUpdate();
                        }
                        // Xóa bill
                        sql = "DELETE FROM ImportBill WHERE id = ?";
                        try (java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setInt(1, bill.getId());
                            ps.executeUpdate();
                        }
                    }
                }
                response.sendRedirect("ManagerImportBillServlet");
                return;
            } else if ("deleteDetail".equals(action)) {
                String detailIdStr = request.getParameter("detailId");
                String billCode = request.getParameter("billCode");
                if (detailIdStr != null && !detailIdStr.isEmpty()) {
                    int detailId = Integer.parseInt(detailIdStr);
                    String sql = "DELETE FROM ImportBillDetail WHERE id = ?";
                    try (java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, detailId);
                        ps.executeUpdate();
                    }
                    // Sau khi xóa, cập nhật lại tổng tiền bill
                    ImportBillDAO billDAO = new ImportBillDAO(conn);
                    entity.ImportBill bill = billDAO.getImportBillByCode(billCode);
                    if (bill != null) {
                        billDAO.updateTotalAmount(bill.getId());
                    }
                }
                // Quay lại trang chi tiết bill
                response.sendRedirect("ManagerImportBillServlet?detail=" + billCode);
                return;
            } else if ("editBill".equals(action)) {
                String billCode = request.getParameter("billCode");
                String supplierIdStr = request.getParameter("supplierId");
                String warehouseIdStr = request.getParameter("warehouseId");
                String creatorName = request.getParameter("creatorName");
                String note = request.getParameter("note");
                String status = request.getParameter("status");
                if (billCode != null && !billCode.isEmpty()) {
ImportBillDAO billDAO = new ImportBillDAO(conn);
                    entity.ImportBill bill = billDAO.getImportBillByCode(billCode);
                    if (bill != null) {
                        int supplierId = Integer.parseInt(supplierIdStr);
                        int warehouseId = Integer.parseInt(warehouseIdStr);
                        String newNote = (creatorName != null ? "CREATOR:" + creatorName + ";" : "") + (note != null ? note : "");
                        String sql = "UPDATE ImportBill SET supplier_id=?, warehouse_id=?, note=?, status=? WHERE id=?";
                        try (java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
                            ps.setInt(1, supplierId);
                            ps.setInt(2, warehouseId);
                            ps.setString(3, newNote);
                            ps.setString(4, status);
                            ps.setInt(5, bill.getId());
                            ps.executeUpdate();
                        }
                    }
                }
                response.sendRedirect("ManagerImportBillServlet");
                return;
            }
            String code = request.getParameter("code");
            String supplierIdStr = request.getParameter("supplierId");
            String creatorName = request.getParameter("creatorName");
            String note = request.getParameter("note");
            String status = request.getParameter("status");

            int supplierId = Integer.parseInt(supplierIdStr);
            // Lấy warehouseId từ SupplierDAO nếu cần, tạm thời để 0
            int warehouseId = 0;
            dao.SupplierDAO supplierDAO = new dao.SupplierDAO();
            entity.Supplier supplier = supplierDAO.getSupplierById(supplierId);
            if (supplier != null) {
                warehouseId = supplier.getWarehouseId();
            }

            // Lấy người tạo từ session (nếu có đăng nhập)
            HttpSession session = request.getSession();
            entity.account acc = (entity.account) session.getAttribute("acc");
            int createdBy = (acc != null) ? acc.getUser_id() : 0;

            java.util.Date now = new java.util.Date();
            entity.ImportBill bill = new entity.ImportBill();
            bill.setCode((code == null || code.isEmpty()) ? ("BILL-" + System.currentTimeMillis()) : code);
            bill.setSupplierId(supplierId);
            bill.setWarehouseId(warehouseId);
            bill.setCreatedBy(createdBy);
            bill.setCreatedAt(now);
            bill.setUpdatedAt(now);
            bill.setTotalAmount(0.0); // Chưa có sản phẩm
            bill.setNote((creatorName != null ? "CREATOR:" + creatorName + ";" : "") + (note != null ? note : ""));
            bill.setStatus(status);
            bill.setPaymentStatus("unpaid");
            bill.setAttachment(null);

            ImportBillDAO billDAO = new ImportBillDAO(conn);
int newBillId = billDAO.insertImportBill(bill);

            // Có thể lưu thông báo vào session để hiển thị lại
            if (newBillId > 0) {
                session.setAttribute("successMessage", "Tạo bill thành công! Mã bill: " + bill.getCode());
            } else {
                session.setAttribute("errorMessage", "Tạo bill thất bại!");
            }
            response.sendRedirect("ManagerImportBillServlet");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMessage", "Có lỗi xảy ra khi tạo bill!");
            response.sendRedirect("ManagerImportBillServlet");
        }
    }
}