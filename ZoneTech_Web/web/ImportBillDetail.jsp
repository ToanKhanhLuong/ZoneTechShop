<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.ImportBill" %>
<%@ page import="entity.ImportBillDetail" %>
<%@ page import="entity.Product" %>
<%
    ImportBill detailBill = (ImportBill) request.getAttribute("detailBill");
    List<ImportBillDetail> detailList = (List<ImportBillDetail>) request.getAttribute("detailList");
    java.util.Map<Integer, Product> productMap = (java.util.Map<Integer, Product>) request.getAttribute("productMap");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Chi tiết phiếu nhập kho</title>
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
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            padding: 32px 40px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .bill-table-container h4 {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 20px;
        }
        .bill-table-container .mb-4 {
            background: none;
            border-radius: 0;
            padding: 0;
            margin-bottom: 32px;
            font-size: 1.08rem;
            box-shadow: none;
        }
        .bill-table-container strong {
            color: var(--primary-color);
        }
        .table {
            background: var(--bg-primary);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px 0 rgb(0 0 0 / 0.04);
        }
        .table th {
            background: var(--primary-color);
            color: #fff;
            font-weight: 600;
            border: none;
        }
        .table td {
            background: var(--bg-secondary);
            border: none;
            vertical-align: middle !important;
        }
        .table tbody tr:hover {
            background: var(--accent-light);
            transition: background 0.2s;
        }
        .table img {
            border-radius: 8px;
            border: 1px solid var(--border-color);
            box-shadow: 0 2px 8px 0 rgb(0 0 0 / 0.08);
        }
        .info-card {
            background: var(--bg-tertiary);
            border-radius: 12px;
            box-shadow: 0 2px 8px 0 rgb(0 0 0 / 0.06);
            padding: 18px 24px 12px 24px;
            min-width: 170px;
            min-height: 80px;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            margin-bottom: 8px;
        }
        .info-label {
            color: var(--primary-color);
            font-size: 1.02rem;
            font-weight: 600;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .info-value {
            font-size: 1.08rem;
            color: var(--text-primary);
        }
        @media (max-width: 900px) {
            .main-content {
                padding: 16px 4px;
            }
            .bill-table-container {
                padding: 12px 2px;
            }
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
        <!-- Nút in bill ở dưới cùng bên phải -->
        <div class="d-flex justify-content-end mt-4">
            <button class="btn btn-success" onclick="printBill()"><i class="fas fa-print"></i> Xuất bill/In bill</button>
        </div>
        <div class="page-header">
            <div class="header-icon">
                <i class="fas fa-file-invoice"></i>
            </div>
            <h2>Chi tiết phiếu nhập kho</h2>
        </div>
        <div class="bill-table-container">
            <% if (detailBill != null) { %>
            <div class="row g-3 mb-4" style="display: flex; flex-wrap: wrap; justify-content: flex-start;">
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-user"></i> Người nhập bill</div>
                        <div class="info-value">
                            <%= detailBill.getNote() != null && detailBill.getNote().startsWith("CREATOR:") ? detailBill.getNote().substring(8).split(";")[0] : "" %>
                        </div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-barcode"></i> Mã phiếu</div>
                        <div class="info-value"><%= detailBill.getCode() %></div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-truck"></i> Nhà cung cấp</div>
                        <div class="info-value"><%= detailBill.getSupplierId() %></div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-warehouse"></i> Kho</div>
                        <div class="info-value"><%= detailBill.getWarehouseId() %></div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-user"></i> Người tạo</div>
                        <div class="info-value"><%= detailBill.getCreatedBy() %></div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-calendar"></i> Ngày tạo</div>
                        <div class="info-value"><%= detailBill.getCreatedAt() %></div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-money-bill-wave"></i> Tổng tiền</div>
                        <div class="info-value text-danger fw-bold"><%= detailBill.getTotalAmount() %> đ</div>
                    </div>
                </div>
                <div class="col-auto">
                    <div class="info-card">
                        <div class="info-label"><i class="fas fa-info-circle"></i> Trạng thái</div>
                        <div class="info-value"><%= detailBill.getStatus() %></div>
                    </div>
                </div>
            </div>
            <% } %>
            <h4>Danh sách sản phẩm nhập kho</h4>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Mã sản phẩm</th>
                        <th>Tên sản phẩm</th>
                        <th>Ảnh</th>
                        <th>Giá bán</th>
                        <th>Số lượng</th>
                        <th>Giá nhập</th>
                        <th>Thành tiền</th>
                        <th>Mã lô</th>
                        <th>Hạn dùng</th>
                        <th>Ghi chú</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                <% int dIdx = 1;
                   if (detailList != null) for (ImportBillDetail d : detailList) {
                       Product p = null;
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
                        <td><%= d.getImportPrice() %></td>
                        <td><%= d.getTotalPrice() %></td>
                        <td><%= d.getBatchCode() %></td>
                        <td><%= d.getExpiredDate() %></td>
                        <td><%= d.getNote() %></td>
                        <td>
                            <form method="post" action="ManagerImportBillServlet" style="display:inline;">
                                <input type="hidden" name="action" value="deleteDetail" />
                                <input type="hidden" name="detailId" value="<%= d.getId() %>" />
                                <input type="hidden" name="billCode" value="<%= detailBill.getCode() %>" />
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xoá sản phẩm này khỏi bill?')"><i class="fas fa-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    function printBill() {
        // Ẩn sidebar khi in
        var sidebar = document.getElementById('sidebar');
        if (sidebar) sidebar.style.display = 'none';
        window.print();
        if (sidebar) sidebar.style.display = '';
    }
    </script>
    <style>
    @media print {
        body, html {
            background: #fff !important;
        }
        #sidebar, .sidebar, .btn, .d-flex.justify-content-end, .page-header .header-icon {
            display: none !important;
        }
        .main-content {
            margin-left: 0 !important;
            padding: 0 !important;
        }
        .bill-table-container {
            box-shadow: none !important;
            padding: 0 !important;
            background: #fff !important;
        }
    }
    </style>
</body>
</html> 