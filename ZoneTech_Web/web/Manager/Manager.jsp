<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manager Dashboard - ZoneTech</title>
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
            padding: 0;
        }

        .header {
            background: white;
            padding: 20px 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-bottom: 3px solid #dc3545;
        }

        .header h1 {
            color: #2c3e50;
            font-size: 1.8rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header .btn-primary {
            background: #dc3545;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .header .btn-primary:hover {
            background: #c82333;
            transform: translateY(-1px);
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            padding: 30px;
        }

        .dashboard-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            border: 1px solid #e9ecef;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .dashboard-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #dc3545, #fd7e14);
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 30px rgba(220, 53, 69, 0.2);
        }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 600;
            color: #2c3e50;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .card-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
        }

        .card-icon.orders { background: linear-gradient(45deg, #dc3545, #fd7e14); }
        .card-icon.shipping { background: linear-gradient(45deg, #28a745, #20c997); }
        .card-icon.warehouse { background: linear-gradient(45deg, #ffc107, #fd7e14); }
        .card-icon.promotion { background: linear-gradient(45deg, #e83e8c, #fd7e14); }
        .card-icon.staff { background: linear-gradient(45deg, #6f42c1, #e83e8c); }

        .card-content {
            color: #6c757d;
            line-height: 1.6;
        }

        .card-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.9rem;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .btn-outline-primary {
            background: transparent;
            color: #dc3545;
            border: 2px solid #dc3545;
        }

        .btn-outline-primary:hover {
            background: #dc3545;
            color: white;
        }

        .btn-outline-secondary {
            background: transparent;
            color: #6c757d;
            border: 2px solid #6c757d;
        }

        .btn-outline-secondary:hover {
            background: #6c757d;
            color: white;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-top: 15px;
        }

        .stat-item {
            text-align: center;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
            border: 1px solid #e9ecef;
        }

        .stat-number {
            font-size: 1.5rem;
            font-weight: 700;
            color: #dc3545;
        }

        .stat-label {
            font-size: 0.9rem;
            color: #6c757d;
            margin-top: 5px;
        }

        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                position: fixed;
                top: 0;
                left: -100%;
                height: 100vh;
                z-index: 1000;
                transition: left 0.3s ease;
            }
            
            .sidebar.active {
                left: 0;
            }
            
            .main-content {
                margin-top: 0;
            }
            
            .dashboard-grid {
                grid-template-columns: 1fr;
                padding: 20px;
            }
        }

        /* Status colors */
        .status-pending {
            background-color: #ffc107;
            color: #000;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .status-confirmed {
            background-color: #007bff;
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .status-cancelled {
            background-color: #dc3545;
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .status-delivered {
            background-color: #28a745;
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .status-default {
            background-color: #6c757d;
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-weight: 500;
            font-size: 0.9rem;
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
                <li><a href="manager?service=ordermanage" class="active"><i class="fas fa-box"></i> Đơn hàng</a></li>
                <li><a href="manager?service=shippingmanage"><i class="fas fa-shipping-fast"></i> Vận chuyển</a></li>
                <li><a href="#warehouse"><i class="fas fa-warehouse"></i> Kho hàng</a></li>
                <li><a href="#promotion"><i class="fas fa-gift"></i> Khuyến mãi</a></li>
                <li><a href="#staff"><i class="fas fa-users"></i> Nhân viên & Thống kê</a></li>
                <li><a href="<%= request.getContextPath() %>/manager-notification?action=dashboard"><i class="fas fa-bell"></i> Thông báo hết hàng <span id="notificationCount" class="badge bg-danger ms-1" style="display: none;">0</span></a></li>
                <li><a href="LoginControl?service=logout"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <div class="header">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <h1><i class="fas fa-tachometer-alt"></i> Bảng điều khiển quản lý</h1>
                    <button class="btn-primary">
                        <i class="fas fa-plus"></i> Thêm mới
                    </button>
                </div>
            </div>

            <div class="dashboard-grid">
                <!-- Orders Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon orders">
                                <i class="fas fa-box"></i>
                            </div>
                            Quản lý đơn hàng
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Duyệt đơn hàng, lọc theo trạng thái, xem chi tiết và quản lý toàn bộ quy trình đơn hàng.</p>
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">${pendingCount}</div>
                                <div class="stat-label">Chờ duyệt</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${confirmedCount}</div>
                                <div class="stat-label">Đã xác nhận</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${deliveredCount}</div>
                                <div class="stat-label">Đã giao</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${canceledCount}</div>
                                <div class="stat-label">Đã huỷ</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <a href="javascript:void(0)" class="btn btn-outline-primary" onclick="openOrderListModal()" title="Xem tất cả">
                            <i class="fas fa-list"></i> Xem tất cả
                        </a>
                        <a href="#" class="btn btn-outline-secondary">
                            <i class="fas fa-filter"></i> Lọc đơn
                        </a>
                    </div>
                </div>

                <!-- Shipping Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon shipping">
                                <i class="fas fa-shipping-fast"></i>
                            </div>
                            Quản lý vận chuyển
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Gán shipper cho đơn hàng, cập nhật trạng thái delivery và theo dõi quá trình vận chuyển.</p>
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">${unassignedConfirmedCount}</div>
                                <div class="stat-label">Chờ gán</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${shippingCount}</div>
                                <div class="stat-label">Đang giao</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${deliveredShippingCount}</div>
                                <div class="stat-label">Đã giao</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <a href="#" class="btn btn-outline-primary">
                            <i class="fas fa-truck"></i> Gán shipper
                        </a>
                        <a href="#" class="btn btn-outline-secondary">
                            <i class="fas fa-map-marked-alt"></i> Theo dõi
                        </a>
                    </div>
                </div>

                <!-- Warehouse Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon warehouse">
                                <i class="fas fa-warehouse"></i>
                            </div>
                            Quản lý kho hàng
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Quản lý tồn kho, điều chuyển hàng hóa, cảnh báo hết hàng và tối ưu hóa inventory.</p>
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">456</div>
                                <div class="stat-label">Sản phẩm</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">23</div>
                                <div class="stat-label">Sắp hết</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">5</div>
                                <div class="stat-label">Hết hàng</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <a href="#" class="btn btn-outline-primary">
                            <i class="fas fa-boxes"></i> Xem kho
                        </a>
                        <a href="#" class="btn btn-outline-secondary">
                            <i class="fas fa-exclamation-triangle"></i> Cảnh báo
                        </a>
                    </div>
                </div>

                <!-- Promotion Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon promotion">
                                <i class="fas fa-gift"></i>
                            </div>
                            Quản lý khuyến mãi
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Tạo, chỉnh sửa và duyệt các chương trình khuyến mãi, discount và promotion campaigns.</p>
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">6</div>
                                <div class="stat-label">Đang chạy</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">3</div>
                                <div class="stat-label">Chờ duyệt</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">15</div>
                                <div class="stat-label">Đã kết thúc</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <a href="#" class="btn btn-outline-primary">
                            <i class="fas fa-plus"></i> Tạo mới
                        </a>
                        <a href="#" class="btn btn-outline-secondary">
                            <i class="fas fa-chart-line"></i> Báo cáo
                        </a>
                    </div>
                </div>

                <!-- Staff & Statistics Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon staff">
                                <i class="fas fa-users"></i>
                            </div>
                            Nhân viên & Thống kê
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Quản lý người dùng, theo dõi hiệu suất làm việc và phân tích các chỉ số kinh doanh.</p>
                        <div class="stats-grid">
                            <div class="stat-item">
                                <div class="stat-number">28</div>
                                <div class="stat-label">Nhân viên</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">12</div>
                                <div class="stat-label">Online</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">92%</div>
                                <div class="stat-label">Hiệu suất</div>
                            </div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <a href="#" class="btn btn-outline-primary">
                            <i class="fas fa-user-plus"></i> Thêm NV
                        </a>
                        <a href="#" class="btn btn-outline-secondary">
                            <i class="fas fa-chart-bar"></i> Thống kê
                        </a>
                    </div>
                </div>

                <!-- Quick Actions Card -->
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">
                            <div class="card-icon" style="background: linear-gradient(45deg, #17a2b8, #20c997);">
                                <i class="fas fa-bolt"></i>
                            </div>
                            Thao tác nhanh
                        </div>
                    </div>
                    <div class="card-content">
                        <p>Các thao tác thường dùng để quản lý nhanh chóng và hiệu quả.</p>
                        <div class="card-actions" style="margin-top: 20px;">
                            <a href="#" class="btn btn-outline-primary">
                                <i class="fas fa-plus"></i> Thêm sản phẩm
                            </a>
                            <a href="#" class="btn btn-outline-secondary">
                                <i class="fas fa-download"></i> Xuất báo cáo
                            </a>
                            <a href="#" class="btn btn-outline-primary">
                                <i class="fas fa-bell"></i> Thông báo
                            </a>
                            <a href="#" class="btn btn-outline-secondary">
                                <i class="fas fa-cog"></i> Cài đặt
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal hiển thị danh sách đơn hàng -->
    <div id="orderListModal" style="display:none; position:fixed; z-index:9999; left:0; top:0; width:100vw; height:100vh; background:rgba(0,0,0,0.4);">
        <div style="background:#fff; width:90%; max-width:900px; margin:60px auto; border-radius:10px; padding:30px; position:relative;">
            <h2 style="margin-bottom:20px;">Danh sách đơn hàng</h2>
            <button onclick="closeOrderListModal()" style="position:absolute; top:15px; right:20px; background:none; border:none; font-size:1.5rem; cursor:pointer;">&times;</button>
            <div style="overflow-x:auto; max-height:60vh; overflow-y:auto;">
                <table style="width:100%; border-collapse:collapse;">
                    <thead>
                        <tr style="background:#f5f5f5;">
                            <th style="padding:8px; border:1px solid #ddd;">Mã ĐH</th>
                            <th style="padding:8px; border:1px solid #ddd;">User</th>
                            <th style="padding:8px; border:1px solid #ddd;">Tên người dùng</th>
                            <th style="padding:8px; border:1px solid #ddd;">Địa chỉ</th>
                            <th style="padding:8px; border:1px solid #ddd;">SĐT</th>
                            <th style="padding:8px; border:1px solid #ddd;">Tổng tiền</th>
                            <th style="padding:8px; border:1px solid #ddd;">Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty allOrders}">
                                <c:forEach var="order" items="${allOrders}">
                                    <tr>
                                        <td style="padding:8px; border:1px solid #ddd;">${order.orderId}</td>
                                        <td style="padding:8px; border:1px solid #ddd;">${order.userId}</td>
                                        <td style="padding:8px; border:1px solid #ddd;">${order.userName != null ? order.userName : 'N/A'}</td>
                                        <td style="padding:8px; border:1px solid #ddd;">${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                        <td style="padding:8px; border:1px solid #ddd;">${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                        <td style="padding:8px; border:1px solid #ddd;">
                                            <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                                        </td>
                                        <td style="padding:8px; border:1px solid #ddd;">
                                            <span class="
                                                <c:choose>
                                                    <c:when test="${order.status == 'Pending'}">status-pending</c:when>
                                                    <c:when test="${order.status == 'Confirmed'}">status-confirmed</c:when>
                                                    <c:when test="${order.status == 'Cancelled'}">status-cancelled</c:when>
                                                    <c:when test="${order.status == 'Delivered'}">status-delivered</c:when>
                                                    <c:otherwise>status-default</c:otherwise>
                                                </c:choose>
                                            ">${order.status}</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="7" style="text-align:center; padding:16px;">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        // Menu navigation
        document.querySelectorAll('.sidebar-menu a').forEach(link => {
            link.addEventListener('click', function(e) {
                // Chỉ preventDefault với các link có href="#" hoặc href="#..."
                if (this.getAttribute('href') === '#' || this.getAttribute('href').startsWith('#')) {
                    e.preventDefault();
                    
                    // Remove active class from all links
                    document.querySelectorAll('.sidebar-menu a').forEach(l => l.classList.remove('active'));
                    
                    // Add active class to clicked link
                    this.classList.add('active');
                    
                    // Update header title based on selected menu
                    const headerTitle = document.querySelector('.header h1');
                    const menuText = this.textContent.trim();
                    headerTitle.innerHTML = `<i class="fas fa-tachometer-alt"></i> ${menuText}`;
                }
                // Nếu href có URL thật thì cho phép chuyển trang bình thường
            });
        });

        // Mobile menu toggle (if needed)
        function toggleMobileMenu() {
            const sidebar = document.querySelector('.sidebar');
            sidebar.classList.toggle('active');
        }

        // Add some interactive effects
        document.querySelectorAll('.dashboard-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.borderColor = '#dc3545';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.borderColor = '#e9ecef';
            });
        });

        // Thêm script mở modal khi click nút Xem tất cả
        function openOrderListModal() {
            document.getElementById('orderListModal').style.display = 'block';
            document.body.style.overflow = 'hidden';
        }
        function closeOrderListModal() {
            document.getElementById('orderListModal').style.display = 'none';
            document.body.style.overflow = '';
        }
        function confirmOrder(btn) {
            var tr = btn.closest('tr');
            var orderId = tr ? tr.children[0].innerText : null;
            if(orderId) {
                fetch('manager', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'orderId=' + encodeURIComponent(orderId) + '&status=Confirmed'
                })
                .then(res => res.json())
                .then(data => {
                    if(data.success) {
                        btn.innerHTML = '<i class="fas fa-check"></i>';
                        btn.title = 'Đã xác nhận';
                        btn.disabled = true;
                        btn.classList.remove('btn-outline-primary');
                        btn.classList.add('btn-outline-secondary');
                        tr.querySelector('td:nth-child(7)').innerText = 'Confirmed';
                    } else {
                        alert(data.message || 'Cập nhật thất bại!');
                    }
                });
            }
        }
        function cancelOrder(btn) {
            var tr = btn.closest('tr');
            var orderId = tr ? tr.children[0].innerText : null;
            if(orderId) {
                fetch('manager', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'orderId=' + encodeURIComponent(orderId) + '&status=Cancelled'
                })
                .then(res => res.json())
                .then(data => {
                    if(data.success) {
                        btn.innerHTML = '<i class="fas fa-times"></i>';
                        btn.title = 'Đã huỷ';
                        btn.disabled = true;
                        btn.classList.remove('btn-outline-danger');
                        btn.classList.add('btn-outline-secondary');
                        tr.querySelector('td:nth-child(7)').innerText = 'Cancelled';
                    } else {
                        alert(data.message || 'Cập nhật thất bại!');
                    }
                });
            }
        }
        function viewOrderDetail(orderId) {
            alert('Chi tiết đơn hàng: ' + orderId + '\n(Tạm thời chỉ là demo, sau này sẽ show modal chi tiết!)');
        }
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

        // Gán sự kiện cho nút Xem tất cả
        window.addEventListener('DOMContentLoaded', function() {
            // Cập nhật số lượng thông báo khi trang load
            updateNotificationCount();
            // Cập nhật mỗi 30 giây
            setInterval(updateNotificationCount, 30000);

            var btns = document.querySelectorAll('.dashboard-card .card-actions .btn-outline-primary');
            btns.forEach(function(btn) {
                if(btn.innerText.includes('Xem tất cả')) {
                    btn.onclick = openOrderListModal;
                }
            });

            // Sidebar active state theo URL
            var path = window.location.search;
            var sidebarLinks = document.querySelectorAll('.sidebar-menu a');
            sidebarLinks.forEach(function(link) {
                link.classList.remove('active');
            });
            if (path.includes('service=ordermanage')) {
                document.querySelector('.sidebar-menu a[href*="service=ordermanage"]').classList.add('active');
            } else {
                document.querySelector('.sidebar-menu a.sidebar-home').classList.add('active');
            }
        });
    </script>
</body>
</html>