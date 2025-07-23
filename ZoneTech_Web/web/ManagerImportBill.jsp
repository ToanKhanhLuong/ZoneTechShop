<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.ImportBill" %>
<%
    List<ImportBill> billList = (List<ImportBill>) request.getAttribute("billList");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý phiếu nhập kho</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #D10024;
            --primary-hover: #a8001a;
            --secondary-color: #0f172a;
            --secondary-light: #1e293b;
            --accent-color: #ff3b3f;
            --accent-light: #ffb3b5;
            --text-primary: #0f172a;
            --text-secondary: #64748b;
            --text-muted: #94a3b8;
            --bg-primary: #ffffff;
            --bg-secondary: #f8fafc;
            --bg-tertiary: #f1f5f9;
            --border-color: #e2e8f0;
            --border-light: #f1f5f9;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
        }
        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            color: var(--text-primary);
            min-height: 100vh;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 280px;
            background: linear-gradient(180deg, var(--secondary-color) 0%, var(--secondary-light) 100%);
            box-shadow: var(--shadow-xl);
            z-index: 1000;
            overflow-y: auto;
        }
        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            background: rgba(0, 0, 0, 0.2);
        }
        .sidebar-header h3 {
            color: var(--bg-primary);
            font-size: 1.25rem;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .sidebar-header .header-icon {
            width: 32px;
            height: 32px;
            background: var(--primary-color);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }
        .sidebar-nav {
            padding: 20px 0;
        }
        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            padding: 12px 20px;
            margin: 2px 16px;
            border-radius: 8px;
            transition: all 0.2s ease;
            font-weight: 500;
            position: relative;
        }
        .sidebar-nav a:hover {
            background: rgba(255, 255, 255, 0.1);
            color: var(--bg-primary);
            transform: translateX(4px);
        }
        .sidebar-nav a.active {
            background: var(--primary-color);
            color: var(--bg-primary);
            box-shadow: var(--shadow-md);
        }
        .sidebar-nav a i {
            width: 20px;
            font-size: 16px;
            text-align: center;
        }
        .main-content {
            margin-left: 280px;
            padding: 40px 24px;
            min-height: 100vh;
        }
        .page-header {
            background: var(--bg-primary);
            padding: 32px;
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            margin-bottom: 24px;
            border: 1px solid var(--border-light);
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .page-header .header-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 18px;
        }
        .bill-table-container {
            background: var(--bg-primary);
            border-radius: 12px;
            box-shadow: var(--shadow-md);
            padding: 32px 40px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .table th, .table td {
            vertical-align: middle !important;
        }
    </style>
</head>
<body>
    <!-- Sidebar Menu -->
    <div class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <h3>
                <div class="header-icon">
                    <i class="fas fa-microchip"></i>
                </div>
                Quản lý sản phẩm
            </h3>
        </div>
        <nav class="sidebar-nav">
            <a href="add-product"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
            <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
            <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
            <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
            <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
            <a href="warehouse-management"><i class="fas fa-warehouse"></i> Quản lý kho</a>
            <a href="ManagerImportBillServlet"><i class="fas fa-file-invoice"></i> Nhập bill</a>
            <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
            <a href="inventory"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
            <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
        </nav>
    </div>
    <!-- Main Content -->
    <div class="main-content" id="main-content">
        <div class="page-header d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center gap-3">
                <div class="header-icon">
                    <i class="fas fa-file-invoice"></i>
                </div>
                <h2 class="mb-0">Quản lý phiếu nhập kho</h2>
            </div>
            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createBillModal">
                <i class="fas fa-plus"></i> Tạo bill mới
            </button>
        </div>
        <!-- Form lọc bill -->
        <form class="row g-3 align-items-end mb-4 filter-form" method="get" action="ManagerImportBillServlet">
            <div class="col-md-2">
                <label for="filterCode" class="form-label">Mã bill</label>
                <select class="form-select" id="filterCode" name="filterCode">
                    <option value="">-- Tất cả --</option>
                    <% List<entity.ImportBill> filterBillList = (List<entity.ImportBill>) request.getAttribute("billList");
                       java.util.Set<String> codeSet = new java.util.HashSet<>();
                       if (filterBillList != null) for (entity.ImportBill b : filterBillList) {
                           if (b.getCode() != null && codeSet.add(b.getCode())) { %>
                        <option value="<%= b.getCode() %>" <%= (request.getParameter("filterCode") != null && request.getParameter("filterCode").equals(b.getCode()) ? "selected" : "") %>><%= b.getCode() %></option>
                    <%   }
                       }
                    %>
                </select>
            </div>
            <div class="col-md-3">
                <label for="filterSupplier" class="form-label">Nhà cung cấp</label>
                <select class="form-select" id="filterSupplier" name="filterSupplier">
                    <option value="">-- Tất cả --</option>
                    <% List<entity.Supplier> filterSuppliers = (List<entity.Supplier>) request.getAttribute("supplierList");
                       if (filterSuppliers != null) for (entity.Supplier s : filterSuppliers) { %>
                        <option value="<%= s.getSupplierID() %>" <%= (request.getParameter("filterSupplier") != null && request.getParameter("filterSupplier").equals(String.valueOf(s.getSupplierID())) ? "selected" : "") %>><%= s.getSupplierName() %></option>
                    <% } %>
                </select>
            </div>
            <div class="col-md-2">
                <label for="filterStatus" class="form-label">Trạng thái</label>
                <select class="form-select" id="filterStatus" name="filterStatus">
                    <option value="">-- Tất cả --</option>
                    <option value="draft" <%= "draft".equals(request.getParameter("filterStatus")) ? "selected" : "" %>>Nháp</option>
                    <option value="pending" <%= "pending".equals(request.getParameter("filterStatus")) ? "selected" : "" %>>Chờ duyệt</option>
                    <option value="completed" <%= "completed".equals(request.getParameter("filterStatus")) ? "selected" : "" %>>Hoàn thành</option>
                </select>
            </div>
            <div class="col-md-3">
                <label for="filterCreator" class="form-label">Tên người nhập</label>
                <input type="text" class="form-control" id="filterCreator" name="filterCreator" value="<%= request.getParameter("filterCreator") != null ? request.getParameter("filterCreator") : "" %>">
            </div>
            <div class="col-md-2 d-flex gap-2">
                <button type="submit" class="btn btn-primary"><i class="fas fa-filter"></i> Lọc</button>
                <a href="ManagerImportBillServlet" class="btn btn-outline-secondary">Xóa lọc</a>
            </div>
        </form>
        
        <!-- Modal tạo bill mới -->
        <div class="modal fade" id="createBillModal" tabindex="-1" aria-labelledby="createBillModalLabel" aria-hidden="true">
          <div class="modal-dialog">
            <div class="modal-content">
              <form action="ManagerImportBillServlet" method="post">
                <div class="modal-header">
                  <h5 class="modal-title" id="createBillModalLabel">Tạo phiếu nhập kho mới</h5>
                  <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                  <div class="mb-3">
                    <label for="code" class="form-label">Mã phiếu nhập (tùy chọn)</label>
                    <input type="text" class="form-control" id="code" name="code" placeholder="Tự động nếu để trống">
                  </div>
                  <div class="mb-3">
                    <label for="supplierId" class="form-label">Nhà cung cấp</label>
                    <select class="form-select" id="supplierId" name="supplierId" required onchange="fillSupplierInfo()">
                      <option value="">-- Chọn nhà cung cấp --</option>
                      <% List<entity.Supplier> supplierList = (List<entity.Supplier>) request.getAttribute("supplierList");
                         if (supplierList != null) for (entity.Supplier s : supplierList) { %>
                        <option value="<%= s.getSupplierID() %>" data-phone="<%= s.getPhone() %>" data-email="<%= s.getEmail() %>"><%= s.getSupplierName() %></option>
                      <% } %>
                    </select>
                  </div>
                  <div class="mb-3">
                    <label for="supplierPhone" class="form-label">Số điện thoại nhà cung cấp</label>
                    <input type="text" class="form-control" id="supplierPhone" name="supplierPhone" readonly>
                  </div>
                  <div class="mb-3">
                    <label for="supplierEmail" class="form-label">Email nhà cung cấp</label>
                    <input type="email" class="form-control" id="supplierEmail" name="supplierEmail" readonly>
                  </div>
                  <div class="mb-3">
                    <label for="note" class="form-label">Ghi chú</label>
                    <textarea class="form-control" id="note" name="note" rows="2"></textarea>
                  </div>
                  <div class="mb-3">
                    <label for="status" class="form-label">Trạng thái</label>
                    <select class="form-select" id="status" name="status">
                      <option value="draft">Nháp</option>
                      <option value="pending">Chờ duyệt</option>
                      <option value="completed">Hoàn thành</option>
                    </select>
                  </div>
                  <div class="mb-3">
                    <label for="creatorName" class="form-label">Tên người nhập bill</label>
                    <input type="text" class="form-control" id="creatorName" name="creatorName" placeholder="Nhập tên người nhập bill" required>
                  </div>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                  <button type="submit" class="btn btn-primary">Tạo bill</button>
                </div>
              </form>
            </div>
          </div>
        </div>
        <div class="bill-table-container">
            <table class="table table-bordered mt-4">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Mã phiếu</th>
                        <th>Nhà cung cấp</th>
                        <th>Kho</th>
                        <th>Người tạo</th>
                        <th>Ngày tạo</th>
                        <th>Tổng tiền</th>
                        <th>Trạng thái</th>
                        <th>Chi tiết</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int idx = 1;
                    if (billList != null) for (ImportBill bill : billList) {
                %>
                    <tr>
                        <td><%= idx++ %></td>
                        <td><%= bill.getCode() %></td>
                        <td><%= bill.getSupplierId() %></td>
                        <td><%= bill.getWarehouseId() %></td>
                        <td><%= bill.getNote() != null && bill.getNote().startsWith("CREATOR:") ? bill.getNote().substring(8).split(";")[0] : "" %></td>
                        <td><%= bill.getCreatedAt() %></td>
                        <td><%= String.format("%,.0f", bill.getTotalAmount()) %> đ</td>
                        <td>
                            <% if ("approved".equals(bill.getStatus())) { %>
                                <span class="badge bg-success">Đã duyệt</span>
                            <% } else if ("pending".equals(bill.getStatus())) { %>
                                <span class="badge bg-warning text-dark">Chờ duyệt</span>
                            <% } else if ("rejected".equals(bill.getStatus())) { %>
                                <span class="badge bg-danger">Từ chối</span>
                            <% } else { %>
                                <span class="badge bg-secondary"><%= bill.getStatus() %></span>
                            <% } %>
                        </td>
                        <td>
                            <a href="ManagerImportBillServlet?detail=<%= bill.getCode() %>" class="btn btn-info btn-sm">Xem chi tiết</a>
                            <button type="button" class="btn btn-warning btn-sm" data-bs-toggle="modal" data-bs-target="#editBillModal<%= bill.getCode() %>"><i class="fas fa-edit"></i></button>
                            <form method="post" action="ManagerImportBillServlet" style="display:inline;">
                                <input type="hidden" name="action" value="deleteBill" />
                                <input type="hidden" name="billCode" value="<%= bill.getCode() %>" />
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xoá bill này?')"><i class="fas fa-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
        <%-- Hiển thị chi tiết bill nếu có --%>
        <%
            entity.ImportBill detailBill = (entity.ImportBill) request.getAttribute("detailBill");
            java.util.List<entity.ImportBillDetail> detailList = (java.util.List<entity.ImportBillDetail>) request.getAttribute("detailList");
            if (detailBill != null && detailList != null) {
        %>
        <div class="mt-4">
            <h4>Chi tiết phiếu nhập: <%= detailBill.getCode() %></h4>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Mã sản phẩm</th>
                        <th>Tên sản phẩm</th>
                        <th>Ảnh</th>
                        <th>Giá bán</th>
                        <th>Số lượng</th>
                        <th>Mã lô</th>
                        <th>Hạn dùng</th>
                        <th>Ghi chú</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int dIdx = 1;
                    for (entity.ImportBillDetail d : detailList) {
                        entity.Product p = null;
                        java.util.Map<Integer, entity.Product> productMap = (java.util.Map<Integer, entity.Product>) request.getAttribute("productMap");
                        if (productMap != null) p = productMap.get(d.getProductId());
                %>
                    <tr>
                        <td><%= dIdx++ %></td>
                        <td><%= d.getProductId() %></td>
                        <td><%= (p != null ? p.getName() : "") %></td>
                        <td>
                            <% if (p != null && p.getMainImage() != null) { %>
                                <img src="<%= p.getMainImage().getImage_url() %>" alt="Ảnh" style="width:50px;height:50px;object-fit:cover;" />
                            <% } %>
                        </td>
                        <td><%= (p != null ? p.getPrice() : "") %></td>
                        <td><%= d.getQuantity() %></td>
                        <td><%= d.getBatchCode() %></td>
                        <td><%= d.getExpiredDate() %></td>
                        <td><%= d.getNote() %></td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
        <!-- Nút in bill ở dưới cùng bên phải -->
        <div class="d-flex justify-content-end mt-4">
            <button class="btn btn-success" onclick="printBill()"><i class="fas fa-print"></i> Xuất bill/In bill</button>
        </div>
        <% } %>
    </div>
    <!-- Thêm link Bootstrap JS cho modal hoạt động -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
function printBill() {
    var sidebar = document.getElementById('sidebar');
    if (sidebar) sidebar.style.display = 'none';
    window.print();
    if (sidebar) sidebar.style.display = '';
}
function fillSupplierInfo() {
  var select = document.getElementById('supplierId');
  var phone = '';
  var email = '';
  if (select.selectedIndex > 0) {
    var option = select.options[select.selectedIndex];
    phone = option.getAttribute('data-phone') || '';
    email = option.getAttribute('data-email') || '';
  }
  document.getElementById('supplierPhone').value = phone;
  document.getElementById('supplierEmail').value = email;
}
</script>
<style>
    .filter-form {
        background: var(--bg-tertiary);
        border-radius: 14px;
        box-shadow: 0 2px 8px 0 rgb(0 0 0 / 0.06);
        padding: 18px 24px 8px 24px;
        margin-bottom: 32px;
        border: 1px solid var(--border-light);
    }
    .filter-form label {
        font-weight: 500;
        color: var(--primary-color);
    }
    .filter-form .form-control, .filter-form .form-select {
        border-radius: 8px;
        box-shadow: none;
        border: 1px solid var(--border-color);
    }
    .filter-form .btn-primary {
        background: var(--primary-color);
        border: none;
        border-radius: 8px;
        font-weight: 500;
    }
    .filter-form .btn-outline-secondary {
        border-radius: 8px;
        font-weight: 500;
    }
</style>
<%-- Modal sửa bill --%>
<% for (ImportBill bill : billList) { 
     String creatorName = (bill.getNote() != null && bill.getNote().startsWith("CREATOR:")) ? bill.getNote().substring(8).split(";")[0] : "";
     String noteText = (bill.getNote() != null && bill.getNote().startsWith("CREATOR:")) ? bill.getNote().substring(8 + creatorName.length() + 1) : (bill.getNote() != null ? bill.getNote() : "");
%>
<div class="modal fade" id="editBillModal<%= bill.getCode() %>" tabindex="-1" aria-labelledby="editBillModalLabel<%= bill.getCode() %>" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form action="ManagerImportBillServlet" method="post">
        <input type="hidden" name="action" value="editBill" />
        <input type="hidden" name="billCode" value="<%= bill.getCode() %>" />
        <div class="modal-header">
          <h5 class="modal-title" id="editBillModalLabel<%= bill.getCode() %>">Sửa phiếu nhập kho</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <div class="mb-3">
            <label class="form-label">Mã phiếu nhập</label>
            <input type="text" class="form-control" value="<%= bill.getCode() %>" readonly>
          </div>
          <div class="mb-3">
            <label for="supplierId<%= bill.getCode() %>" class="form-label">Nhà cung cấp</label>
            <select class="form-select" id="supplierId<%= bill.getCode() %>" name="supplierId" required>
              <option value="">-- Chọn nhà cung cấp --</option>
              <% List<entity.Supplier> allSuppliers = (List<entity.Supplier>) request.getAttribute("supplierList");
                 if (allSuppliers != null) for (entity.Supplier s : allSuppliers) { %>
                <option value="<%= s.getSupplierID() %>" <%= (s.getSupplierID() == bill.getSupplierId() ? "selected" : "") %>><%= s.getSupplierName() %></option>
              <% } %>
            </select>
          </div>
          <div class="mb-3">
            <label for="warehouseId<%= bill.getCode() %>" class="form-label">Kho</label>
            <input type="number" class="form-control" id="warehouseId<%= bill.getCode() %>" name="warehouseId" value="<%= bill.getWarehouseId() %>" required>
          </div>
          <div class="mb-3">
            <label for="creatorName<%= bill.getCode() %>" class="form-label">Tên người nhập bill</label>
            <input type="text" class="form-control" id="creatorName<%= bill.getCode() %>" name="creatorName" value="<%= creatorName %>" required>
          </div>
          <div class="mb-3">
            <label for="note<%= bill.getCode() %>" class="form-label">Ghi chú</label>
            <textarea class="form-control" id="note<%= bill.getCode() %>" name="note" rows="2"><%= noteText %></textarea>
          </div>
          <div class="mb-3">
            <label for="status<%= bill.getCode() %>" class="form-label">Trạng thái</label>
            <select class="form-select" id="status<%= bill.getCode() %>" name="status">
              <option value="draft" <%= "draft".equals(bill.getStatus()) ? "selected" : "" %>>Nháp</option>
              <option value="pending" <%= "pending".equals(bill.getStatus()) ? "selected" : "" %>>Chờ duyệt</option>
              <option value="completed" <%= "completed".equals(bill.getStatus()) ? "selected" : "" %>>Hoàn thành</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
          <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
        </div>
      </form>
    </div>
  </div>
</div>
<% } %>
</body>
</html> 