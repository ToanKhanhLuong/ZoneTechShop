<%-- 
    Document   : OrderPacking
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Order Packing Management</title>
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

            .sidebar.collapsed {
                transform: translateX(-280px);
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

            /* Toggle Button */
            .toggle-btn {
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 1001;
                background: var(--bg-primary);
                color: var(--primary-color);
                border: 1px solid var(--border-color);
                padding: 12px 16px;
                border-radius: 12px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: var(--shadow-md);
                font-size: 18px;
            }

            .toggle-btn:hover {
                background: var(--primary-color);
                color: var(--bg-primary);
                transform: translateY(-2px);
                box-shadow: var(--shadow-lg);
            }

            /* Main Content */
            .main-content {
                margin-left: 280px;
                padding: 24px;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                min-height: 100vh;
            }

            .main-content.expanded {
                margin-left: 0;
            }

            .page-header {
                background: var(--bg-primary);
                padding: 24px 32px;
                border-radius: 12px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .page-header h2 {
                font-size: 1.75rem;
                font-weight: 700;
                color: var(--text-primary);
                margin: 0;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .page-header .header-icon {
                width: 36px;
                height: 36px;
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-size: 16px;
            }

            .page-header .btn {
                padding: 10px 20px;
                font-weight: 600;
                border-radius: 8px;
                transition: all 0.3s ease;
            }

            .page-header .btn:hover {
                transform: translateY(-2px);
                box-shadow: var(--shadow-md);
            }

            /* Filter Section */
            .filter-section {
                background: var(--bg-primary);
                padding: 20px;
                border-radius: 12px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
            }

            .filter-section .form-label {
                font-weight: 600;
                color: var(--text-primary);
                margin-bottom: 6px;
                font-size: 0.85rem;
            }

            .filter-section .form-select {
                padding: 10px 14px;
                border: 1px solid var(--border-color);
                border-radius: 8px;
                transition: all 0.2s ease;
                font-weight: 500;
                background-color: var(--bg-secondary);
            }

            .filter-section .form-select:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 2px rgba(209, 0, 36, 0.1);
                outline: none;
                background-color: var(--bg-primary);
            }

            .btn-reset {
                background: var(--text-muted);
                color: var(--bg-primary);
                border: none;
                padding: 10px 20px;
                border-radius: 8px;
                font-weight: 600;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .btn-reset:hover {
                background: var(--text-secondary);
                transform: translateY(-1px);
                box-shadow: var(--shadow-sm);
            }

            /* Search Box */
            .search-container {
                background: var(--bg-primary);
                padding: 16px 20px;
                border-radius: 12px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
            }

            .search-box {
                position: relative;
                max-width: 400px;
            }

            .search-box input {
                width: 100%;
                padding: 12px 16px 12px 40px;
                border: 1px solid var(--border-color);
                border-radius: 8px;
                font-size: 0.9rem;
                transition: all 0.2s ease;
                background-color: var(--bg-secondary);
                font-weight: 500;
            }

            .search-box input:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 2px rgba(209, 0, 36, 0.1);
                outline: none;
                background-color: var(--bg-primary);
            }

            .search-box .search-icon {
                position: absolute;
                left: 12px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--text-muted);
                font-size: 14px;
            }

            /* Order Grid */
            .orders-container {
                background: var(--bg-primary);
                padding: 20px;
                border-radius: 12px;
                box-shadow: var(--shadow-md);
                border: 1px solid var(--border-light);
            }

            .orders-container h3 {
                font-size: 1.25rem;
                font-weight: 700;
                color: var(--text-primary);
                margin: 24px 0 16px;
                padding-left: 8px;
                border-left: 4px solid var(--primary-color);
            }

            .order-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
                gap: 20px;
                padding: 8px 0;
            }

            .order-card {
                background: var(--bg-primary);
                border: 1px solid var(--border-light);
                border-radius: 12px;
                overflow: hidden;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                box-shadow: var(--shadow-sm);
                position: relative;
            }

            .order-card:hover {
                transform: translateY(-4px);
                box-shadow: var(--shadow-lg);
                border-color: var(--primary-color);
            }

            .order-header {
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                color: white;
                padding: 16px 20px;
                display: flex;
                align-items: center;
                justify-content: space-between;
                position: relative;
            }

            .order-number {
                font-size: 1.1rem;
                font-weight: 700;
                margin: 0;
            }

            .order-date {
                font-size: 0.8rem;
                opacity: 0.85;
                margin-top: 4px;
            }

            .order-status {
                padding: 5px 12px;
                border-radius: 16px;
                font-size: 0.75rem;
                font-weight: 600;
                background: rgba(255, 255, 255, 0.25);
                backdrop-filter: blur(8px);
                text-transform: uppercase;
            }

            .status-confirmed {
                background: rgba(255, 193, 7, 0.3);
                color: #ffc107;
            }

            .status-packed {
                background: rgba(16, 185, 129, 0.3);
                color: var(--success);
            }

            .status-shipping {
                background: rgba(59, 130, 246, 0.3);
                color: #3b82f6;
            }

            .order-content {
                padding: 16px;
            }

            .customer-info {
                margin-bottom: 12px;
                padding: 12px;
                background: var(--bg-tertiary);
                border-radius: 8px;
                border: 1px solid var(--border-light);
            }

            .customer-name {
                font-size: 1rem;
                font-weight: 600;
                color: var(--text-primary);
                margin-bottom: 6px;
            }

            .customer-details {
                font-size: 0.8rem;
                color: var(--text-secondary);
                line-height: 1.4;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .order-total {
                font-size: 1.1rem;
                font-weight: 700;
                color: var(--primary-color);
                text-align: right;
                margin-bottom: 12px;
            }

            .order-actions {
                display: flex;
                gap: 8px;
                padding-top: 12px;
                border-top: 1px solid var(--border-light);
            }

            .order-actions .btn {
                flex: 1;
                padding: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                font-size: 0.85rem;
                font-weight: 600;
                border-radius: 8px;
                transition: all 0.2s ease;
                border: none;
                text-decoration: none;
            }

            .order-actions .btn:hover {
                transform: translateY(-1px);
                box-shadow: var(--shadow-sm);
            }

            .btn-pack {
                background: var(--success);
                color: white;
            }

            .btn-pack:hover {
                background: #059669;
            }

            .btn-ship {
                background: var(--primary-color);
                color: white;
            }

            .btn-ship:hover {
                background: var(--primary-hover);
            }

            .btn-view {
                background: var(--text-secondary);
                color: white;
            }

            .btn-view:hover {
                background: var(--text-primary);
            }

            /* Animation */
            .fade-in {
                animation: fadeIn 0.5s ease-out;
            }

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

            /* Responsive */
            @media (max-width: 768px) {
                .sidebar {
                    transform: translateX(-280px);
                }
                
                .sidebar.show {
                    transform: translateX(0);
                }
                
                .main-content {
                    margin-left: 0;
                }
                
                .order-grid {
                    grid-template-columns: 1fr;
                }
                
                .page-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 16px;
                }
                
                .page-header .d-flex {
                    width: 100%;
                    justify-content: space-between;
                }
            }
        </style>
    </head>
    <body>
        <!-- Toggle Button -->
        <button class="toggle-btn" onclick="toggleSidebar()">
            <i class="fas fa-bars" id="toggleIcon"></i>
        </button>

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
                <a href="order-packing?service=order-control" class="active"><i class="fas fa-box"></i> Đơn hàng</a>
                <a href="add-product"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
                <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
                <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
                <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
                <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
                <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
                <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content" id="main-content">
            <div class="page-header fade-in">
                <h2>
                    <div class="header-icon">
                        <i class="fas fa-box"></i>
                    </div>
                    Quản lý đóng gói đơn hàng
                </h2>
                <div class="d-flex gap-2">
                    <button class="btn btn-success" onclick="packAllOrders()">
                        <i class="fas fa-boxes"></i> Đóng gói tất cả
                    </button>
                    <button class="btn btn-primary" onclick="shipAllOrders()">
                        <i class="fas fa-shipping-fast"></i> Gửi cho shipper
                    </button>
                </div>
            </div>

            <!-- Filter Section -->
            <div class="filter-section fade-in">
                <form action="order-packing?service=order-control" method="GET" id="filterForm">
                    <div class="row">
                        <div class="col-lg-3 col-md-6">
                            <label for="statusFilter" class="form-label">
                                <i class="fas fa-filter me-1"></i>Trạng thái
                            </label>
                            <select class="form-select" id="statusFilter" name="status" onchange="filterOrders()">
                                <option value="">Tất cả trạng thái</option>
                                <option value="confirmed">Chờ đóng gói</option>
                                <option value="packed">Đã đóng gói</option>
                                <option value="shipping">Đã gửi shipper</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="dateFilter" class="form-label">
                                <i class="fas fa-calendar me-1"></i>Ngày đặt hàng
                            </label>
                            <select class="form-select" id="dateFilter" name="dateRange" onchange="filterOrders()">
                                <option value="">Tất cả ngày</option>
                                <option value="today">Hôm nay</option>
                                <option value="week">Tuần này</option>
                                <option value="month">Tháng này</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="priorityFilter" class="form-label">
                                <i class="fas fa-exclamation-triangle me-1"></i>Độ ưu tiên
                            </label>
                            <select class="form-select" id="priorityFilter" name="priority" onchange="submitForm()">
                                <option value="">Tất cả</option>
                                <option value="high">Cao</option>
                                <option value="normal">Bình thường</option>
                                <option value="low">Thấp</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6 d-flex align-items-end">
                            <button type="button" class="btn btn-reset w-100" onclick="resetFilters()">
                                <i class="fas fa-refresh"></i> Đặt lại bộ lọc
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("successMessage"); %>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("errorMessage"); %>
            </c:if>

            <!-- Search Container -->
            <div class="search-container fade-in">
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" id="searchInput" placeholder="Tìm kiếm đơn hàng..." onkeyup="searchOrders()">
                </div>
            </div>

            <!-- Order List -->
            <div class="orders-container fade-in">
                <div class="order-grid">
                    <!-- Đơn hàng Chờ đóng gói (Confirmed) -->
                    
                    <c:forEach var="order" items="${confirmedOrders}">
                      <div class="order-card status-confirmed" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-confirmed">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-pack" onclick="packOrder('${order.orderId}')">
                              <i class="fas fa-box"></i> Đóng gói
                            </button>
                            <button class="btn btn-view" onclick="viewOrder('${order.orderId}')">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>

                    <!-- Đơn hàng Đã đóng gói (Packed) -->
                    
                    <c:forEach var="order" items="${packedOrders}">
                      <div class="order-card status-packed" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-packed">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-ship" onclick="shipOrder('${order.orderId}')">
                              <i class="fas fa-shipping-fast"></i> Gửi shipper
                            </button>
                            <button class="btn btn-view" onclick="viewOrder('${order.orderId}')">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>

                    <!-- Đơn hàng Đã gửi shipper (Shipping) -->
                    
                    <c:forEach var="order" items="${shippingOrders}">
                      <div class="order-card status-shipping" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-shipping">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-view" onclick="viewOrder('${order.orderId}')">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            let sidebarCollapsed = false;

            function toggleSidebar() {
                const sidebar = document.getElementById('sidebar');
                const mainContent = document.getElementById('main-content');
                const toggleIcon = document.getElementById('toggleIcon');

                sidebarCollapsed = !sidebarCollapsed;

                if (sidebarCollapsed) {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.add('expanded');
                    toggleIcon.classList.remove('fa-bars');
                    toggleIcon.classList.add('fa-times');
                } else {
                    sidebar.classList.remove('collapsed');
                    mainContent.classList.remove('expanded');
                    toggleIcon.classList.remove('fa-times');
                    toggleIcon.classList.add('fa-bars');
                }
            }

            function submitForm() {
                const form = document.getElementById('filterForm');
                const submitButton = form.querySelector('button[type="submit"]');
                if (submitButton) {
                    submitButton.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>Loading...';
                    submitButton.disabled = true;
                }
                form.submit();
            }

            function resetFilters() {
                document.getElementById('statusFilter').value = '';
                document.getElementById('dateFilter').value = '';
                document.getElementById('priorityFilter').value = '';
                document.getElementById('searchInput').value = '';

                const orderCards = document.querySelectorAll('.order-card');
                orderCards.forEach(card => {
                    card.style.display = '';
                });

                submitForm();
            }

            function searchOrders() {
                const searchInput = document.getElementById('searchInput');
                const filter = searchInput.value.trim().toUpperCase();
                const orderCards = document.querySelectorAll('.order-card');

                orderCards.forEach(card => {
                    const orderNumber = card.querySelector('.order-number').textContent.trim().toUpperCase();
                    const customerName = card.querySelector('.customer-name').textContent.trim().toUpperCase();
                    const customerPhone = card.querySelector('.customer-details').textContent.trim().toUpperCase();

                    if (orderNumber.indexOf(filter) > -1 ||
                        customerName.indexOf(filter) > -1 ||
                        customerPhone.indexOf(filter) > -1) {
                        card.style.display = '';
                    } else {
                        card.style.display = 'none';
                    }
                });
            }

            function filterOrders() {
                const status = document.getElementById('statusFilter').value;
                const dateRange = document.getElementById('dateFilter').value;
                const cards = document.querySelectorAll('.order-card');
                const today = new Date();
                cards.forEach(card => {
                    let show = true;
                    // Lọc trạng thái
                    if (status) {
                        show = card.classList.contains('status-' + status);
                    }
                    // Lọc ngày
                    if (show && dateRange) {
                        let dateStr = card.getAttribute('data-date');
                        // Chuyển yyyy-MM-dd thành yyyy/MM/dd để JS parse chuẩn
                        if (dateStr && dateStr.length === 10) {
                            dateStr = dateStr.replace(/-/g, '/');
                        }
                        const orderDate = new Date(dateStr);
                        // Nếu cần debug:
                        // console.log('orderDate:', orderDate, 'data-date:', dateStr);
                        if (dateRange === 'today') {
                            show = orderDate.toDateString() === today.toDateString();
                        } else if (dateRange === 'week') {
                            const weekAgo = new Date(today);
                            weekAgo.setDate(today.getDate() - 7);
                            show = orderDate >= weekAgo && orderDate <= today;
                        } else if (dateRange === 'month') {
                            show = orderDate.getMonth() === today.getMonth() && orderDate.getFullYear() === today.getFullYear();
                        }
                    }
                    card.style.display = show ? '' : 'none';
                });
            }

            function packOrder(orderId) {
                if (confirm(`Bạn có chắc chắn muốn đóng gói đơn hàng ${orderId}?`)) {
                    console.log(`Packing order: ${orderId}`);
                    location.reload();
                }
            }

            function shipOrder(orderId) {
                if (confirm(`Bạn có chắc chắn muốn gửi đơn hàng ${orderId} cho shipper?`)) {
                    console.log(`Shipping order: ${orderId}`);
                    location.reload();
                }
            }

            function viewOrder(orderId) {
                window.location.href = `order-detail?id=${orderId}`;
            }

            function packAllOrders() {
                if (confirm('Bạn có chắc chắn muốn đóng gói tất cả đơn hàng chờ xử lý?')) {
                    console.log('Packing all orders');
                    location.reload();
                }
            }

            function shipAllOrders() {
                if (confirm('Bạn có chắc chắn muốn gửi tất cả đơn hàng đã đóng gói cho shipper?')) {
                    console.log('Shipping all orders');
                    location.reload();
                }
            }
        </script>
    </body>
</html>