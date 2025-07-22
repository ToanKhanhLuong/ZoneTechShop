<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>
            <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
                <!DOCTYPE html>
                <html>

                <head>
                    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Quản Lí Discount - Electronics Shop Manager</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                        rel="stylesheet">
                    <link rel="stylesheet"
                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
                    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                        rel="stylesheet">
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
                            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
                            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
                            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
                            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
                        }

                        * {
                            margin: 0;
                            padding: 0;
                            box-sizing: border-box;
                        }

                        body {
                            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
                            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                            color: var(--text-primary);
                            line-height: 1.6;
                            min-height: 100vh;
                        }

                        /* Sidebar Styles */
                        .sidebar {
                            position: fixed;
                            top: 0;
                            left: 0;
                            height: 100vh;
                            width: 280px;
                            background: linear-gradient(180deg, var(--secondary-color) 0%, var(--secondary-light) 100%);
                            padding: 0;
                            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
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

                        /* Main Content */
                        .main-content {
                            margin-left: 280px;
                            padding: 24px;
                            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                            min-height: 100vh;
                        }

                        .page-header {
                            background: var(--bg-primary);
                            padding: 32px;
                            border-radius: 16px;
                            box-shadow: var(--shadow-md);
                            margin-bottom: 24px;
                            border: 1px solid var(--border-light);
                        }

                        .page-header h2 {
                            font-size: 2rem;
                            font-weight: 700;
                            color: var(--text-primary);
                            margin: 0;
                            display: flex;
                            align-items: center;
                            gap: 12px;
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

                        /* Content Container */
                        .content-container {
                            background: var(--bg-primary);
                            border-radius: 16px;
                            box-shadow: var(--shadow-md);
                            border: 1px solid var(--border-light);
                            overflow: hidden;
                        }

                        .content-header {
                            padding: 24px 32px;
                            border-bottom: 1px solid var(--border-light);
                            display: flex;
                            justify-content: between;
                            align-items: center;
                            flex-wrap: wrap;
                            gap: 16px;
                        }

                        .content-header h3 {
                            font-weight: 600;
                            color: var(--text-primary);
                            margin: 0;
                        }

                        .btn {
                            border-radius: 12px;
                            padding: 12px 24px;
                            font-weight: 600;
                            transition: all 0.3s ease;
                            border: none;
                            cursor: pointer;
                            text-decoration: none;
                            display: inline-flex;
                            align-items: center;
                            gap: 8px;
                        }

                        .btn-primary {
                            background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                            color: white;
                        }

                        .btn-primary:hover {
                            transform: translateY(-2px);
                            box-shadow: var(--shadow-lg);
                            color: white;
                        }

                        .btn-success {
                            background: linear-gradient(135deg, var(--success), #34d399);
                            color: white;
                        }

                        .btn-warning {
                            background: linear-gradient(135deg, var(--warning), #fbbf24);
                            color: white;
                        }

                        .btn-danger {
                            background: linear-gradient(135deg, var(--danger), #f87171);
                            color: white;
                        }

                        .btn-sm {
                            padding: 8px 16px;
                            font-size: 0.875rem;
                        }

                        .alert {
                            border-radius: 12px;
                            border: none;
                            font-weight: 500;
                            margin-bottom: 24px;
                        }

                        .alert-success {
                            background: linear-gradient(135deg, var(--success), #34d399);
                            color: white;
                        }

                        .alert-danger {
                            background: linear-gradient(135deg, var(--danger), #f87171);
                            color: white;
                        }

                        /* Table Styles */
                        .table-container {
                            padding: 32px;
                        }

                        .table {
                            margin-bottom: 0;
                        }

                        .table th {
                            background: var(--bg-secondary);
                            border-bottom: 2px solid var(--border-color);
                            font-weight: 600;
                            color: var(--text-primary);
                            padding: 16px;
                        }

                        .table td {
                            padding: 16px;
                            vertical-align: middle;
                            border-bottom: 1px solid var(--border-light);
                        }

                        .table tbody tr:hover {
                            background: var(--bg-secondary);
                        }

                        .badge {
                            padding: 6px 12px;
                            border-radius: 20px;
                            font-size: 0.75rem;
                            font-weight: 600;
                        }

                        .badge-success {
                            background: var(--success);
                            color: white;
                        }

                        .badge-warning {
                            background: var(--warning);
                            color: white;
                        }

                        .badge-danger {
                            background: var(--danger);
                            color: white;
                        }

                        .badge-secondary {
                            background: var(--text-secondary);
                            color: white;
                        }

                        .status-active {
                            color: var(--success);
                            font-weight: 600;
                        }

                        .status-inactive {
                            color: var(--text-secondary);
                            font-weight: 600;
                        }

                        .discount-value {
                            font-weight: 600;
                            color: var(--primary-color);
                        }

                        .discount-type {
                            font-size: 0.875rem;
                            color: var(--text-secondary);
                        }

                        .empty-state {
                            text-align: center;
                            padding: 60px 20px;
                            color: var(--text-secondary);
                        }

                        .empty-state i {
                            font-size: 4rem;
                            margin-bottom: 16px;
                            color: var(--border-color);
                        }

                        .empty-state h4 {
                            margin-bottom: 8px;
                            color: var(--text-primary);
                        }

                        .empty-state p {
                            margin-bottom: 24px;
                        }
                    </style>
                </head>

                <body>
                    <!-- Sidebar -->
                    <div class="sidebar" id="sidebar">
                        <div class="sidebar-header">
                            <h3>
                                <div class="header-icon">
                                    <i class="fas fa-cog"></i>
                                </div>
                                Sale Manager
                            </h3>
                        </div>
                        <nav class="sidebar-nav">
                            <!--                        <a href="manager-product">
                                            <i class="fas fa-box"></i>
                                            Quáº£n lÃ½ sáº£n pháº©m
                                        </a>-->
                            <!--                        <a href="manager-shop">
                                            <i class="fas fa-store"></i>
                                            Quáº£n lÃ½ cá»­a hÃ ng
                                        </a>-->
                            <a href="discount-management" class="active">
                                <i class="fas fa-percentage"></i>
                                Quản Lí Discount
                            </a>
                            <a href="banner-management">
                                <i class="fas fa-comments"></i>
                                Quản Lí Banner
                            </a>
                            <!--                                                    <a href="admin-console">
                                            <i class="fas fa-users-cog"></i>
                                            Quáº£n lÃ½ ngÆ°á»i dÃ¹ng
                                        </a>-->
                        </nav>
                    </div>

                    <!-- Main Content -->
                    <div class="main-content" id="main-content">
                        <!-- Page Header -->
                        <div class="page-header fade-in">
                            <h2>
                                <div class="header-icon">
                                    <i class="fas fa-percentage"></i>
                                </div>
                                Quản lí khuyến mại
                            </h2>
                            <!--<p class="text-muted mt-2 mb-0">Quáº£n lÃ½ cÃ¡c chÆ°Æ¡ng trÃ¬nh giáº£m giÃ¡ vÃ  khuyáº¿n mÃ£i</p>-->
                        </div>

                        <!-- Alert Messages -->
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="fas fa-check-circle me-2"></i>
                                ${successMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <!-- Content Container -->
                        <div class="content-container">
                            <div class="content-header">
                                <h3>
                                    <i class="fas fa-list me-2"></i>
                                    Danh sách discount
                                </h3>
                                <a href="add-discount" class="btn btn-primary">
                                    <i class="fas fa-plus"></i>
                                    Thêm Discount
                                </a>
                            </div>

                            <div class="table-container">
                                <c:choose>
                                    <c:when test="${fn:length(discounts) == 0}">
                                        <div class="empty-state">
                                            <i class="fas fa-percentage"></i>
                                            <h4>Chưa có discount nào</h4>
                                            <p>Bắt đầu tạo discount đầu tiên để thu hút khách hàng</p>
                                            <a href="add-discount" class="btn btn-primary">
                                                <i class="fas fa-plus"></i>
                                                Thêm discount đầu tiên
                                            </a>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="table-responsive">
                                            <table class="table">
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Tên discount</th>
                                                        <th>Loại</th>
                                                        <th>Giá trị</th>
                                                        <th>Thời gian</th>
                                                        <th>Trạng thái</th>
                                                        <th>Ngày tạo</th>
                                                        <th>Thao tác</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${discounts}" var="discount">
                                                        <tr>
                                                            <td>
                                                                <span
                                                                    class="badge badge-secondary">${discount.discount_id}</span>
                                                            </td>
                                                            <td>
                                                                <strong>${discount.name}</strong>
                                                            </td>
                                                            <td>
                                                                <span
                                                                    class="badge ${discount.discount_type == 'percentage' ? 'badge-success' : 'badge-warning'}">
                                                                    ${discount.discount_type == 'percentage' ? 'Phần
                                                                    trăm' :
                                                                    'Số tiền'}
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <span class="discount-value">
                                                                    <c:choose>
                                                                        <c:when
                                                                            test="${discount.discount_type == 'percentage'}">
                                                                            ${discount.discount_value}%
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <fmt:formatNumber
                                                                                value="${discount.discount_value}"
                                                                                type="currency" currencySymbol="₫" />
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <div>
                                                                    <div><strong>Từ ngày</strong>
                                                                        <fmt:formatDate value="${discount.start_date}"
                                                                            pattern="dd/MM/yyyy HH:mm" />
                                                                    </div>
                                                                    <div><strong>Đến ngày:</strong>
                                                                        <fmt:formatDate value="${discount.end_date}"
                                                                            pattern="dd/MM/yyyy HH:mm" />
                                                                    </div>
                                                                </div>
                                                            </td>
                                                            <td>
                                                                <span
                                                                    class="${discount.is_active ? 'status-active' : 'status-inactive'}">
                                                                    <i
                                                                        class="fas fa-${discount.is_active ? 'check-circle' : 'times-circle'} me-1"></i>
                                                                    ${discount.is_active ? 'Đang hoạt động' : 'Đã tạm
                                                                    ngừng'}
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <fmt:formatDate value="${discount.created_at}"
                                                                    pattern="dd/MM/yyyy HH:mm" />
                                                            </td>
                                                            <td>
                                                                <div class="btn-group" role="group">
                                                                    <a href="edit-discount?id=${discount.discount_id}"
                                                                        class="btn btn-warning btn-sm" title="Sá»­a">
                                                                        <i class="fas fa-edit"></i>
                                                                    </a>
                                                                    <button class="btn btn-danger btn-sm"
                                                                        onclick="deleteDiscount(${discount.discount_id}, '${discount.name}')"
                                                                        title="Xóa">
                                                                        <i class="fas fa-trash"></i>
                                                                    </button>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <a href="${pageContext.request.contextPath}/home" title="Quay lại trang chủ" id="back-to-home-btn"
                        style="position: fixed; bottom: 24px; left: 24px; z-index: 9999; background: #D10024; color: #fff; border-radius: 50%; width: 56px; height: 56px; display: flex; align-items: center; justify-content: center; box-shadow: 0 4px 12px rgba(0,0,0,0.15); font-size: 26px; text-decoration: none; transition: background 0.2s;">
                        <i class="fas fa-home"></i>
                    </a>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                    <script>
                        function deleteDiscount(id, name) {
                            if (confirm(`Bạn có chắc chắn muốn xóa khuyến mãi không?"${name}"?`)) {
                                window.location.href = 'delete-discount?id=' + id;
                            }
                        }

                        // Auto-hide alerts after 5 seconds
                        setTimeout(function () {
                            const alerts = document.querySelectorAll('.alert');
                            alerts.forEach(function (alert) {
                                const bsAlert = new bootstrap.Alert(alert);
                                bsAlert.close();
                            });
                        }, 5000);
                    </script>
                </body>

                </html>