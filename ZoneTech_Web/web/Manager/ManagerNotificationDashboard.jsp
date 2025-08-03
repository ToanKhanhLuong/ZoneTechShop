<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manager Notification Dashboard - ZoneTech</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 280px;
            background: #000;
            color: white;
            padding: 0;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }

        .sidebar-header {
            padding: 20px;
            background: rgba(220, 53, 69, 0.9);
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .sidebar-header h2 {
            font-size: 1.4rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sidebar-header i {
            font-size: 1.6rem;
        }

        .sidebar-menu {
            list-style: none;
            padding: 20px 0;
        }

        .sidebar-menu li {
            margin: 5px 0;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            color: white;
            text-decoration: none;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .sidebar-menu a:hover {
            background: rgba(255,255,255,0.1);
            border-left-color: #dc3545;
            padding-left: 24px;
        }

        .sidebar-menu a.active {
            background: rgba(220, 53, 69, 0.8);
            border-left-color: #fff;
        }

        .sidebar-menu i {
            width: 20px;
            margin-right: 12px;
            font-size: 1.1rem;
        }

        .badge {
            display: inline-block;
            padding: 0.25em 0.6em;
            font-size: 0.75em;
            font-weight: 700;
            line-height: 1;
            text-align: center;
            white-space: nowrap;
            vertical-align: baseline;
            border-radius: 0.375rem;
        }

        .bg-danger {
            background-color: #dc3545 !important;
            color: white;
        }

        .ms-1 {
            margin-left: 0.25rem !important;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
        }

        .header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }

        .header h1 {
            color: #333;
            font-size: 1.8rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header i {
            color: #dc3545;
        }

        /* Dashboard Content */
        .dashboard-content {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        /* Statistics Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(0,0,0,0.2);
        }

        .stats-number {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 8px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
        }

        .stats-label {
            font-size: 1rem;
            font-weight: 500;
            opacity: 0.95;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Notification Cards */
        .notification-card {
            background: white;
            border: 1px solid #e9ecef;
            border-radius: 15px;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            overflow: hidden;
        }

        .notification-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            border-color: #dc3545;
        }

        .notification-header {
            padding: 20px 25px;
            border-bottom: 1px solid #e9ecef;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
        }

        .notification-content {
            padding: 25px;
        }

        .notification-actions {
            padding: 15px 20px;
            border-top: 1px solid #e9ecef;
            display: flex;
            gap: 10px;
        }

        .status-badge {
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .status-pending {
            background: linear-gradient(135deg, #ffc107 0%, #ff8f00 100%);
            color: #fff;
            text-shadow: 0 1px 2px rgba(0,0,0,0.3);
        }

        .status-acknowledged {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            color: #fff;
            text-shadow: 0 1px 2px rgba(0,0,0,0.3);
        }

        .status-resolved {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: #fff;
            text-shadow: 0 1px 2px rgba(0,0,0,0.3);
        }

        .status-cancelled {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: #fff;
            text-shadow: 0 1px 2px rgba(0,0,0,0.3);
        }

        .notification-type {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 500;
        }

        .type-out_of_stock {
            background-color: #f8d7da;
            color: #721c24;
        }

        .type-low_stock {
            background-color: #fff3cd;
            color: #856404;
        }

        /* Buttons */
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 0.85rem;
        }

        .btn-outline-primary {
            background: transparent;
            color: #dc3545;
            border: 1px solid #dc3545;
        }

        .btn-outline-primary:hover {
            background: #dc3545;
            color: white;
        }

        .btn-success {
            background: #28a745;
            color: white;
        }

        .btn-success:hover {
            background: #218838;
        }

        .btn-danger {
            background: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background: #c82333;
        }

        .btn-light {
            background: #f8f9fa;
            color: #333;
            border: 1px solid #dee2e6;
        }

        .btn-light:hover {
            background: #e2e6ea;
        }

        /* Section Headers */
        .section-header {
            margin: 30px 0 20px 0;
            padding-bottom: 15px;
            border-bottom: 2px solid #e9ecef;
        }

        .section-header h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-header h3 i {
            color: #dc3545;
        }

        /* Product Name Styling */
        .notification-content h6 {
            font-size: 1.1rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 15px;
        }

        .notification-content .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .notification-content p {
            margin-bottom: 8px;
            font-size: 0.95rem;
            color: #555;
        }

        .notification-content strong {
            color: #333;
            font-weight: 600;
        }

        .notification-note {
            padding: 15px 25px;
            background: #f8f9fa;
            border-top: 1px solid #e9ecef;
            margin-top: 10px;
        }

        .notification-note strong {
            color: #495057;
            font-size: 0.9rem;
        }

        .notification-note p {
            margin: 8px 0 0 0;
            color: #6c757d;
            font-style: italic;
            line-height: 1.4;
        }

        /* Empty State */
        .alert {
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid transparent;
        }

        .alert-info {
            background-color: #d1ecf1;
            border-color: #bee5eb;
            color: #0c5460;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                position: sticky;
                top: 0;
                z-index: 1000;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .notification-content .row {
                grid-template-columns: 1fr;
                gap: 15px;
            }
        }

        /* Alerts */
        .alert {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .alert-info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        /* Section Headers */
        .section-header {
            margin: 30px 0 20px 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #e9ecef;
        }

        .section-header h3 {
            color: #333;
            font-size: 1.4rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-header i {
            color: #dc3545;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                height: auto;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .notification-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header">
                <h2><i class="fas fa-cogs"></i> Manager Dashboard</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="manager" class="sidebar-home"><i class="fas fa-home"></i> Home</a></li>
                <li><a href="manager?service=ordermanage"><i class="fas fa-box"></i> Đơn hàng</a></li>
                <li><a href="manager?service=shippingmanage"><i class="fas fa-shipping-fast"></i> Vận chuyển</a></li>
                <li><a href="#warehouse"><i class="fas fa-warehouse"></i> Kho hàng</a></li>
                <li><a href="#promotion"><i class="fas fa-gift"></i> Khuyến mãi</a></li>
                <li><a href="#staff"><i class="fas fa-users"></i> Nhân viên & Thống kê</a></li>
                                        <li><a href="<%= request.getContextPath() %>/manager-notification?action=dashboard" class="active"><i class="fas fa-bell"></i> Thông báo hết hàng <span id="notificationCount" class="badge bg-danger ms-1" style="display: none;">0</span></a></li>
                <li><a href="LoginControl?service=logout"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="header">
                <h1><i class="fas fa-bell"></i> Thông báo đơn hàng</h1>
                <p class="mb-0">Quản lý thông báo về sản phẩm hết hàng</p>
            </div>

            <div class="dashboard-content">
                <!-- Statistics Cards -->
                <div class="stats-grid">
                    <div class="stats-card">
                        <div class="stats-number">${pendingNotifications.size()}</div>
                        <div class="stats-label">Chờ xử lý</div>
                    </div>
                    <div class="stats-card">
                        <div class="stats-number">${acknowledgedNotifications.size()}</div>
                        <div class="stats-label">Đã xem</div>
                    </div>
                    <div class="stats-card">
                        <div class="stats-number">${resolvedNotifications.size()}</div>
                        <div class="stats-label">Đã xử lý</div>
                    </div>
                    <div class="stats-card">
                        <div class="stats-number">${cancelledNotifications.size()}</div>
                        <div class="stats-label">Đã hủy</div>
                    </div>
                </div>

                <!-- Pending Notifications -->
                <div class="section-header">
                    <h3><i class="fas fa-exclamation-triangle"></i> Thông báo chờ xử lý</h3>
                </div>
                
                <c:if test="${empty pendingNotifications}">
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle me-2"></i>
                        Không có thông báo nào chờ xử lý.
                    </div>
                </c:if>
                
                <c:forEach var="notification" items="${pendingNotifications}">
                    <div class="notification-card">
                        <div class="notification-header">
                            <div>
                                <span class="status-badge status-pending">Chờ xử lý</span>
                                <span class="notification-type type-${notification.notificationType} ms-2">
                                    ${notification.notificationType == 'out_of_stock' ? 'Hết hàng' : 'Sắp hết'}
                                </span>
                            </div>
                            <small class="text-muted">
                                <fmt:formatDate value="${notification.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                            </small>
                        </div>
                        <div class="notification-content">
                            <h6 class="mb-2">
                                <i class="fas fa-box me-2"></i>
                                ${notification.productName}
                            </h6>
                            <div class="row">
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Đơn hàng:</strong> #${notification.orderId}</p>
                                    <p class="mb-1"><strong>Cần:</strong> ${notification.requiredQuantity}</p>
                                    <c:if test="${not empty notification.userPhone}">
                                        <p class="mb-1"><strong>SĐT khách hàng:</strong> ${notification.userPhone}</p>
                                    </c:if>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>Có trong kho:</strong> ${notification.currentStock}</p>
                                    <p class="mb-1"><strong>Thiếu:</strong> ${notification.requiredQuantity - notification.currentStock}</p>
                                </div>
                            </div>
                        </div>
                                                 <div class="notification-actions">
                             <button class="btn btn-sm btn-outline-primary" onclick="acknowledgeNotification(${notification.id})">
                                 <i class="fas fa-eye"></i>Đã xem
                             </button>
                             <button class="btn btn-sm btn-success" onclick="resolveNotification(${notification.id})">
                                 <i class="fas fa-check"></i>Xác nhận đơn hàng
                             </button>
                             <button class="btn btn-sm btn-danger" onclick="cancelOrder(${notification.orderId}, ${notification.id})">
                                 <i class="fas fa-times"></i>Huỷ đơn
                             </button>
                         </div>
                    </div>
                </c:forEach>

                <!-- Acknowledged Notifications -->
                <c:if test="${not empty acknowledgedNotifications}">
                    <div class="section-header">
                        <h3><i class="fas fa-eye"></i> Thông báo đã xem</h3>
                    </div>
                    
                    <c:forEach var="notification" items="${acknowledgedNotifications}">
                        <div class="notification-card">
                            <div class="notification-header">
                                <div>
                                    <span class="status-badge status-acknowledged">Đã xem</span>
                                    <span class="notification-type type-${notification.notificationType} ms-2">
                                        ${notification.notificationType == 'out_of_stock' ? 'Hết hàng' : 'Sắp hết'}
                                    </span>
                                </div>
                                <small class="text-muted">
                                    Đã xem: <fmt:formatDate value="${notification.acknowledgedAt}" pattern="dd/MM/yyyy HH:mm"/>
                                </small>
                            </div>
                            <div class="notification-content">
                                <h6 class="mb-2">
                                    <i class="fas fa-box me-2"></i>
                                    ${notification.productName}
                                </h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Đơn hàng:</strong> #${notification.orderId}</p>
                                        <p class="mb-1"><strong>Cần:</strong> ${notification.requiredQuantity}</p>
                                        <c:if test="${not empty notification.userPhone}">
                                            <p class="mb-1"><strong>SĐT khách hàng:</strong> ${notification.userPhone}</p>
                                        </c:if>
                                    </div>
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Có trong kho:</strong> ${notification.currentStock}</p>
                                        <p class="mb-1"><strong>Thiếu:</strong> ${notification.requiredQuantity - notification.currentStock}</p>
                                    </div>
                                </div>
                            </div>
                                                         <div class="notification-actions">
                                 <button class="btn btn-sm btn-success" onclick="resolveNotification(${notification.id})">
                                     <i class="fas fa-check"></i>Xác nhận đơn hàng
                                 </button>
                                 <button class="btn btn-sm btn-danger" onclick="cancelOrder(${notification.orderId}, ${notification.id})">
                                     <i class="fas fa-times"></i>Huỷ đơn
                                 </button>
                             </div>
                        </div>
                    </c:forEach>
                </c:if>

                <!-- Resolved Notifications -->
                <c:if test="${not empty resolvedNotifications}">
                    <div class="section-header">
                        <h3><i class="fas fa-check-circle"></i> Thông báo đã xử lý</h3>
                    </div>
                    
                    <c:forEach var="notification" items="${resolvedNotifications}">
                        <div class="notification-card">
                            <div class="notification-header">
                                <div>
                                    <span class="status-badge status-resolved">Đã xử lý</span>
                                    <span class="notification-type type-${notification.notificationType} ms-2">
                                        ${notification.notificationType == 'out_of_stock' ? 'Hết hàng' : 'Sắp hết'}
                                    </span>
                                </div>
                                <small class="text-muted">
                                    Đã xử lý: <fmt:formatDate value="${notification.resolvedAt}" pattern="dd/MM/yyyy HH:mm"/>
                                </small>
                            </div>
                            <div class="notification-content">
                                <h6 class="mb-2">
                                    <i class="fas fa-box me-2"></i>
                                    ${notification.productName}
                                </h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Đơn hàng:</strong> #${notification.orderId}</p>
                                        <p class="mb-1"><strong>Cần:</strong> ${notification.requiredQuantity}</p>
                                        <c:if test="${not empty notification.userPhone}">
                                            <p class="mb-1"><strong>SĐT khách hàng:</strong> ${notification.userPhone}</p>
                                        </c:if>
                                    </div>
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Có trong kho:</strong> ${notification.currentStock}</p>
                                        <p class="mb-1"><strong>Thiếu:</strong> ${notification.requiredQuantity - notification.currentStock}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>

                <!-- Cancelled Notifications -->
                <c:if test="${not empty cancelledNotifications}">
                    <div class="section-header">
                        <h3><i class="fas fa-times-circle"></i> Thông báo đã hủy</h3>
                    </div>
                    
                    <c:forEach var="notification" items="${cancelledNotifications}">
                        <div class="notification-card">
                            <div class="notification-header">
                                <div>
                                    <span class="status-badge status-cancelled">Đã hủy</span>
                                    <span class="notification-type type-${notification.notificationType} ms-2">
                                        ${notification.notificationType == 'out_of_stock' ? 'Hết hàng' : 'Sắp hết'}
                                    </span>
                                </div>
                                <small class="text-muted">
                                    Đã hủy: <fmt:formatDate value="${notification.resolvedAt}" pattern="dd/MM/yyyy HH:mm"/>
                                </small>
                            </div>
                            <div class="notification-content">
                                <h6 class="mb-2">
                                    <i class="fas fa-box me-2"></i>
                                    ${notification.productName}
                                </h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Đơn hàng:</strong> #${notification.orderId}</p>
                                        <p class="mb-1"><strong>Cần:</strong> ${notification.requiredQuantity}</p>
                                        <c:if test="${not empty notification.userPhone}">
                                            <p class="mb-1"><strong>SĐT khách hàng:</strong> ${notification.userPhone}</p>
                                        </c:if>
                                    </div>
                                    <div class="col-md-6">
                                        <p class="mb-1"><strong>Có trong kho:</strong> ${notification.currentStock}</p>
                                        <p class="mb-1"><strong>Thiếu:</strong> ${notification.requiredQuantity - notification.currentStock}</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <script>
        // Cập nhật số lượng thông báo pending
        function updateNotificationCount() {
            fetch('<%= request.getContextPath() %>/manager-notification?action=get-count')
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        const countElement = document.getElementById('notificationCount');
                        if (data.count > 0) {
                            countElement.textContent = data.count;
                            countElement.style.display = 'inline';
                        } else {
                            countElement.style.display = 'none';
                        }
                    }
                })
                .catch(error => {
                    console.error('Error updating notification count:', error);
                });
        }

        // Đánh dấu thông báo đã xem
        function acknowledgeNotification(notificationId) {
            fetch('<%= request.getContextPath() %>/manager-notification?action=acknowledge', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'notificationId=' + notificationId
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Thành công!',
                        text: 'Đã đánh dấu thông báo là đã xem.',
                        timer: 1500,
                        showConfirmButton: false
                    }).then(() => {
                        location.reload();
                    });
                } else {
                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi!',
                        text: data.message || 'Có lỗi xảy ra khi cập nhật thông báo.'
                    });
                }
            })
            .catch(error => {
                console.error('Error:', error);
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi!',
                    text: 'Có lỗi xảy ra khi kết nối đến server.'
                });
            });
        }

                 // Xác nhận đơn hàng và đánh dấu thông báo đã xử lý
         function resolveNotification(notificationId) {
             Swal.fire({
                 title: 'Xác nhận đơn hàng',
                 input: 'textarea',
                 inputLabel: 'Nhập ghi chú cho Warehouse',
                 inputPlaceholder: 'Ví dụ: Đã xác nhận đơn hàng, chờ có hàng sẽ giao ngay...',
                 inputAttributes: {
                     'aria-label': 'Nhập ghi chú cho Warehouse',
                     'required': 'required'
                 },
                 showCancelButton: true,
                 confirmButtonText: 'Xác nhận đơn hàng',
                 cancelButtonText: 'Hủy',
                 inputValidator: (value) => {
                     if (!value || value.trim() === '') {
                         return 'Vui lòng nhập ghi chú!'
                     }
                 }
             }).then((result) => {
                 if (result.isConfirmed) {
                     fetch('<%= request.getContextPath() %>/manager-notification?action=resolve', {
                         method: 'POST',
                         headers: {
                             'Content-Type': 'application/x-www-form-urlencoded',
                         },
                         body: 'notificationId=' + notificationId + '&actionNote=' + encodeURIComponent(result.value)
                     })
                     .then(response => response.json())
                     .then(data => {
                         if (data.success) {
                             Swal.fire({
                                 icon: 'success',
                                 title: 'Thành công!',
                                 text: 'Đã xác nhận đơn hàng và đánh dấu thông báo đã xử lý.',
                                 timer: 1500,
                                 showConfirmButton: false
                             }).then(() => {
                                 location.reload();
                             });
                         } else {
                             Swal.fire({
                                 icon: 'error',
                                 title: 'Lỗi!',
                                 text: data.message || 'Có lỗi xảy ra khi xác nhận đơn hàng.'
                             });
                         }
                     })
                     .catch(error => {
                         console.error('Error:', error);
                         Swal.fire({
                             icon: 'error',
                             title: 'Lỗi!',
                             text: 'Có lỗi xảy ra khi kết nối đến server.'
                         });
                     });
                 }
             });
         }

        // Huỷ đơn hàng
        function cancelOrder(orderId, notificationId) {
            Swal.fire({
                title: 'Xác nhận huỷ đơn hàng',
                text: `Bạn có chắc chắn muốn huỷ đơn hàng #${orderId}?`,
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#dc3545',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Tiếp tục',
                cancelButtonText: 'Không'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Hiển thị dialog nhập ghi chú
                    Swal.fire({
                        title: 'Ghi chú hủy đơn',
                        input: 'textarea',
                        inputLabel: 'Nhập lý do hủy đơn cho Warehouse',
                        inputPlaceholder: 'Ví dụ: Khách hàng yêu cầu hủy đơn, sản phẩm không còn phù hợp...',
                        inputAttributes: {
                            'aria-label': 'Nhập lý do hủy đơn cho Warehouse',
                            'required': 'required'
                        },
                        showCancelButton: true,
                        confirmButtonText: 'Huỷ đơn',
                        cancelButtonText: 'Hủy',
                        inputValidator: (value) => {
                            if (!value || value.trim() === '') {
                                return 'Vui lòng nhập lý do hủy đơn!'
                            }
                        }
                    }).then((noteResult) => {
                        if (noteResult.isConfirmed) {
                            fetch('<%= request.getContextPath() %>/manager-notification?action=cancel-order', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/x-www-form-urlencoded',
                                },
                                body: 'orderId=' + orderId + '&notificationId=' + notificationId + '&actionNote=' + encodeURIComponent(noteResult.value)
                            })
                            .then(response => response.json())
                            .then(data => {
                                if (data.success) {
                                    Swal.fire({
                                        icon: 'success',
                                        title: 'Thành công!',
                                        text: 'Đã huỷ đơn hàng thành công.',
                                        timer: 1500,
                                        showConfirmButton: false
                                    }).then(() => {
                                        location.reload();
                                    });
                                } else {
                                    Swal.fire({
                                        icon: 'error',
                                        title: 'Lỗi!',
                                        text: data.message || 'Có lỗi xảy ra khi huỷ đơn hàng.'
                                    });
                                }
                            })
                            .catch(error => {
                                console.error('Error:', error);
                                Swal.fire({
                                    icon: 'error',
                                    title: 'Lỗi!',
                                    text: 'Có lỗi xảy ra khi kết nối đến server.'
                                });
                            });
                        }
                    });
                }
            });
        }

        // Auto-refresh every 30 seconds
        setInterval(() => {
            updateNotificationCount();
        }, 30000);

        // Initial load
        document.addEventListener('DOMContentLoaded', function() {
            updateNotificationCount();
        });
    </script>
</body>
</html> 