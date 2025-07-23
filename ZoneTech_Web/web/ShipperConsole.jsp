<!DOCTYPE html>
<html lang="vi">
    <%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shipper Console - Quản lý đơn hàng</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-hover: #1d4ed8;
            --success-color: #10b981;
            --success-hover: #059669;
            --danger-color: #ef4444;
            --danger-hover: #dc2626;
            --warning-color: #f59e0b;
            --info-color: #06b6d4;
            --gray-50: #f9fafb;
            --gray-100: #f3f4f6;
            --gray-200: #e5e7eb;
            --gray-300: #d1d5db;
            --gray-400: #9ca3af;
            --gray-500: #6b7280;
            --gray-600: #4b5563;
            --gray-700: #374151;
            --gray-800: #1f2937;
            --gray-900: #111827;
            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow: 0 1px 3px 0 rgb(0 0 0 / 0.1), 0 1px 2px -1px rgb(0 0 0 / 0.1);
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
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            color: var(--gray-800);
            line-height: 1.6;
            min-height: 100vh;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 1.5rem;
        }

        /* Header */
        .header {
            background: white;
            box-shadow: var(--shadow);
            position: sticky;
            top: 0;
            z-index: 100;
            border-bottom: 1px solid var(--gray-200);
        }

        .header-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem 0;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .user-menu {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
        }

        /* Main Layout */
        .main-layout {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 2rem;
            padding: 2rem 0;
            min-height: calc(100vh - 80px);
        }

        /* Sidebar */
        .sidebar {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            box-shadow: var(--shadow-md);
            height: fit-content;
            position: sticky;
            top: 120px;
        }

        .sidebar-header {
            text-align: center;
            margin-bottom: 2rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--gray-200);
        }

        .sidebar-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--gray-800);
            margin-bottom: 0.5rem;
        }

        .sidebar-subtitle {
            color: var(--primary-color);
            font-weight: 500;
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .sidebar-nav {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .nav-item {
            display: flex;
            align-items: center;
            padding: 0.875rem 1rem;
            border-radius: 12px;
            text-decoration: none;
            color: var(--gray-600);
            font-weight: 500;
            transition: all 0.2s ease;
            border: 2px solid transparent;
        }

        .nav-item:hover,
        .nav-item.active {
            background: var(--primary-color);
            color: white;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: var(--shadow-md);
        }

        .nav-item i {
            width: 20px;
            margin-right: 0.75rem;
            font-size: 1.1rem;
        }

        /* Main Content */
        .main-content {
            background: white;
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            overflow: hidden;
        }

        .content-header {
            padding: 2rem 2rem 1rem;
            border-bottom: 1px solid var(--gray-200);
        }

        .page-title {
            font-size: 1.875rem;
            font-weight: 700;
            color: var(--gray-900);
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            color: var(--gray-600);
            font-size: 1rem;
        }

        /* Filters */
        .filters-section {
            padding: 1.5rem 2rem;
            background: var(--gray-50);
            border-bottom: 1px solid var(--gray-200);
        }

        .filters-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
        }

        .filter-label {
            font-weight: 600;
            color: var(--gray-700);
            margin-bottom: 0.5rem;
            font-size: 0.875rem;
        }

        .filter-input,
        .filter-select {
            padding: 0.75rem 1rem;
            border: 2px solid var(--gray-200);
            border-radius: 8px;
            font-size: 0.875rem;
            background: white;
            transition: all 0.2s ease;
        }

        .filter-input:focus,
        .filter-select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgb(37 99 235 / 0.1);
        }

        .filter-actions {
            display: flex;
            gap: 0.75rem;
            justify-content: flex-end;
            margin-top: 1rem;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.875rem;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s ease;
            line-height: 1;
        }

        .btn-primary {
            background: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background: var(--primary-hover);
            transform: translateY(-1px);
            box-shadow: var(--shadow-md);
        }

        .btn-secondary {
            background: var(--gray-100);
            color: var(--gray-700);
            border: 2px solid var(--gray-200);
        }

        .btn-secondary:hover {
            background: var(--gray-200);
            transform: translateY(-1px);
        }

        .btn-success {
            background: var(--success-color);
            color: white;
        }

        .btn-success:hover {
            background: var(--success-hover);
        }

        .btn-danger {
            background: var(--danger-color);
            color: white;
        }

        .btn-danger:hover {
            background: var(--danger-hover);
        }

        .btn-info {
            background: var(--info-color);
            color: white;
        }

        .btn-sm {
            padding: 0.5rem 1rem;
            font-size: 0.8rem;
        }

        /* Table */
        .table-container {
            padding: 2rem;
        }

        .table-wrapper {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid var(--gray-200);
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        .table thead {
            background: var(--gray-50);
        }

        .table th {
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            color: var(--gray-700);
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 2px solid var(--gray-200);
        }

        .table td {
            padding: 1rem;
            border-bottom: 1px solid var(--gray-200);
            vertical-align: middle;
        }

        .table tbody tr {
            transition: all 0.2s ease;
        }

        .table tbody tr:hover {
            background: var(--gray-50);
        }

        /* Status Badges */
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            border-radius: 100px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .status-shipping {
            background: rgb(59 130 246 / 0.1);
            color: var(--primary-color);
        }

        .status-completed {
            background: rgb(16 185 129 / 0.1);
            color: var(--success-color);
        }

        .status-cancelled {
            background: rgb(239 68 68 / 0.1);
            color: var(--danger-color);
        }

        .status-indicator {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: currentColor;
        }

        /* Actions */
        .actions {
            display: flex;
            gap: 0.5rem;
            align-items: center;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: var(--gray-500);
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-state h3 {
            font-size: 1.25rem;
            margin-bottom: 0.5rem;
            color: var(--gray-700);
        }

        /* Alerts */
        .alert {
            padding: 1rem 1.5rem;
            border-radius: 8px;
            margin: 1rem 2rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .alert-success {
            background: rgb(16 185 129 / 0.1);
            color: var(--success-color);
            border: 1px solid rgb(16 185 129 / 0.2);
        }

        .alert-danger {
            background: rgb(239 68 68 / 0.1);
            color: var(--danger-color);
            border: 1px solid rgb(239 68 68 / 0.2);
        }

        .alert-info {
            background: rgb(6 182 212 / 0.1);
            color: var(--info-color);
            border: 1px solid rgb(6 182 212 / 0.2);
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .main-layout {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .sidebar {
                position: static;
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 0 1rem;
            }

            .filters-grid {
                grid-template-columns: 1fr;
                gap: 0.75rem;
            }

            .filter-actions {
                flex-direction: column;
            }

            .btn {
                justify-content: center;
            }

            .table-wrapper {
                font-size: 0.875rem;
            }

            .table th,
            .table td {
                padding: 0.75rem 0.5rem;
            }

            .actions {
                flex-direction: column;
                gap: 0.25rem;
            }

            .btn-sm {
                padding: 0.4rem 0.8rem;
                font-size: 0.75rem;
            }
        }

        /* Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in {
            animation: fadeIn 0.3s ease;
        }

        /* Loading State */
        .loading {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 2rem;
        }

        .spinner {
            width: 24px;
            height: 24px;
            border: 2px solid var(--gray-200);
            border-top: 2px solid var(--primary-color);
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-shipping-fast"></i>
                    ShipperHub
                </div>
                <div class="user-menu">
                    <span>Xin chào, <strong>Nguyễn Văn Nam</strong></span>
                    <div class="user-avatar">N</div>
                </div>
            </div>
        </div>
    </header>

    <!-- Main Layout -->
    <div class="container">
        <div class="main-layout">
            <!-- Sidebar -->
            <aside class="sidebar fade-in">
                <div class="sidebar-header">
                    <h3 class="sidebar-title">Nguyễn Văn Nam</h3>
                    <p class="sidebar-subtitle">Shipper</p>
                </div>
 
                <nav class="sidebar-nav">
                    <a href="Profile.jsp" class="btn btn-outline-primary btn-lg w-100 mb-3 d-flex align-items-center justify-content-center sidebar-link-bright" style="font-size:1.1em; border-radius: 12px; transition: background 0.2s;">
                        <i class="fa fa-user me-3" style="font-size:1.3em;"></i> Thông tin shipper
                    </a>
                    <a href="EditProfile.jsp" class="btn btn-outline-primary btn-lg w-100 mb-3 d-flex align-items-center justify-content-center sidebar-link-bright" style="font-size:1.1em; border-radius: 12px; transition: background 0.2s;">
                        <i class="fa fa-edit me-3" style="font-size:1.3em;"></i> Chỉnh sửa thông tin
                    </a>
                    <a href="shipper-console" class="btn btn-outline-primary btn-lg w-100 d-flex align-items-center justify-content-center sidebar-link-bright" style="font-size:1.1em; border-radius: 12px; transition: background 0.2s;">
                        <i class="fa fa-list me-3" style="font-size:1.3em;"></i> Danh mục đơn hàng
                    </a>
                    <a href="#" class="nav-item">
                        <i class="fas fa-chart-line"></i>
                        Thống kê
                    </a>
                    <a href="LoginControl?service=logout" class="nav-item">
                        <i class="fas fa-sign-out-alt"></i>
                        Đăng xuất
                    </a>
                </nav>
            </aside>

            <!-- Main Content -->
            <main class="main-content fade-in">
                <!-- Content Header -->
                <div class="content-header">
                    <h1 class="page-title">Quản lý đơn hàng</h1>
                    <p class="page-subtitle">Theo dõi và cập nhật trạng thái các đơn hàng được giao</p>
                </div>

                <!-- Filters -->
                <div class="filters-section">
                    <form id="filterForm" class="filters-grid" method="get" action="delivery-order">
                        <input type="hidden" name="service" value="view"/>
                        <div class="filter-group">
                            <label class="filter-label">Trạng thái</label>
                            <select class="filter-select" name="status">
                                <option value="">Tất cả trạng thái</option>
                                <option value="shipping" ${param.status == 'shipping' ? 'selected' : ''}>Đang giao</option>
                                <option value="completed" ${param.status == 'completed' ? 'selected' : ''}>Hoàn thành</option>
                                <option value="cancelled" ${param.status == 'cancelled' ? 'selected' : ''}>Đã hủy</option>
                            </select>
                        </div>
                        <div class="filter-group">
                            <label class="filter-label">Ngày giao hàng</label>
                            <input type="date" class="filter-input" name="shippingDate" value="${param.shippingDate != null ? param.shippingDate : ''}">
                        </div>
                        <div class="filter-group">
                            <label class="filter-label">Tên khách hàng</label>
                            <input type="text" class="filter-input" name="customerName" placeholder="Nhập tên khách hàng..." value="${param.customerName != null ? param.customerName : ''}">
                        </div>
                        <div class="filter-group">
                            <label class="filter-label">Số điện thoại</label>
                            <input type="text" class="filter-input" name="customerPhone" placeholder="Nhập số điện thoại..." value="${param.customerPhone != null ? param.customerPhone : ''}">
                        </div>
                        <div class="filter-actions" style="grid-column: 1/-1; display: flex; gap: 0.75rem; justify-content: flex-end; margin-top: 1rem;">
                            <a href="delivery-order?service=view" class="btn btn-secondary">
                                <i class="fas fa-undo"></i>
                                Xóa bộ lọc
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-search"></i>
                                Tìm kiếm
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Success Alert (hidden by default) -->
                <div id="successAlert" class="alert alert-success" style="display: none;">
                    <i class="fas fa-check-circle"></i>
                    <span id="successMessage">Cập nhật trạng thái thành công!</span>
                </div>

                <!-- Table Container -->
                <div class="table-container">
                    <div class="table-wrapper">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Mã đơn giao</th>
                                    <th>Mã đơn hàng</th>
                                    <th>Khách hàng</th>
                                    <th>Số điện thoại</th>
                                    <th>Địa chỉ (DeliveryOrder)</th>
                                    <th>Phường/Xã</th>
                                    <th>Quận/Huyện</th>
                                    <th>Tỉnh/Thành phố</th>
                                    <th>Ngày dự kiến</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="ordersTableBody">
                                <c:choose>
                                    <c:when test="${not empty deliveryOrders}">
                                        <c:forEach var="order" items="${deliveryOrders}">
                                            <tr>
                                                <td><strong>${order.deliveryOrderId}</strong></td>
                                                <td>${order.orderId}</td>
                                                <td>${order.customerName}</td>
                                                <td>${order.customerPhone}</td>
                                                <td>${order.address}</td>
                                                <td>${order.ward}</td>
                                                <td>${order.district}</td>
                                                <td>${order.province}</td>
                                                <td>${order.estimatedDeliveryDate}</td>
                                                <td>
                                                    <span class="status-badge ">
                                                        <c:choose>
                                                            <c:when test="${order.shippingStatus eq 'shipping' || order.shippingStatus eq 'Đang giao'}">
                                                                <span class="status-indicator status-shipping"></span>Đang giao
                                                            </c:when>
                                                            <c:when test="${order.shippingStatus eq 'completed' || order.shippingStatus eq 'Hoàn thành'}">
                                                                <span class="status-indicator status-completed"></span>Hoàn thành
                                                            </c:when>
                                                            <c:when test="${order.shippingStatus eq 'cancelled' || order.shippingStatus eq 'Đã hủy'}">
                                                                <span class="status-indicator status-cancelled"></span>Đã hủy
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="status-indicator"></span>${order.shippingStatus}
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </td>
                                                <td>
                                                    <div class="actions">
                                                        <c:if test="${order.shippingStatus eq 'READYTOSHIP' || order.shippingStatus eq 'ReadyToShip'}">
                                                            <form action="delivery-order" method="post" style="display:inline;">
                                                                <input type="hidden" name="service" value="update-status" />
                                                                <input type="hidden" name="id" value="${order.deliveryOrderId}" />
                                                                <input type="hidden" name="status" value="shipping" />
                                                                <button type="submit" class="btn btn-primary btn-sm" title="Chuyển sang Shipping">
                                                                    <i class="fas fa-shipping-fast"></i> Shipping
                                                                </button>
                                                            </form>
                                                            <a href="delivery-order?service=view-detail&id=${order.deliveryOrderId}" class="btn btn-info btn-sm" title="Chi tiết">
                                                                <i class="fas fa-info-circle"></i> Chi tiết
                                                            </a>
                                                        </c:if>
                                                        <c:if test="${order.shippingStatus eq 'shipping'}">
                                                            <form action="delivery-order" method="post" style="display:inline;">
                                                                <input type="hidden" name="service" value="update-status" />
                                                                <input type="hidden" name="id" value="${order.deliveryOrderId}" />
                                                                <input type="hidden" name="status" value="UserConfirmed" />
                                                                <button type="submit" class="btn btn-success btn-sm" title="Hoàn thành">
                                                                    <i class="fas fa-check"></i> Hoàn thành
                                                                </button>
                                                            </form>
                                                            <form action="delivery-order" method="post" style="display:inline;">
                                                                <input type="hidden" name="service" value="update-status" />
                                                                <input type="hidden" name="id" value="${order.deliveryOrderId}" />
                                                                <input type="hidden" name="status" value="cancelled" />
                                                                <button type="submit" class="btn btn-danger btn-sm" title="Hủy đơn">
                                                                    <i class="fas fa-times"></i> Hủy
                                                                </button>
                                                            </form>
                                                            <a href="delivery-order?service=view-detail&id=${order.deliveryOrderId}" class="btn btn-info btn-sm" title="Chi tiết">
                                                                <i class="fas fa-info-circle"></i> Chi tiết
                                                            </a>
                                                        </c:if>
                                                        <c:if test="${order.shippingStatus eq 'delivered' || order.shippingStatus eq 'cancelled' || order.shippingStatus eq 'UserConfirmed'}">
                                                            <a href="delivery-order?service=view-detail&id=${order.deliveryOrderId}" class="btn btn-info btn-sm" title="Chi tiết">
                                                                <i class="fas fa-info-circle"></i> Chi tiết
                                                            </a>
                                                        </c:if>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="11" class="empty-state">
                                                <i class="fas fa-box-open"></i>
                                                <h3>Không có đơn hàng nào</h3>
                                                <p>Không tìm thấy đơn hàng phù hợp với bộ lọc hiện tại</p>
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </main>
        </div>
    </div>
</body>
</html>