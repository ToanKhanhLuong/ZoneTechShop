<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý đơn hàng - ZoneTech</title>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <!--        css của trang này -->
        <link rel="stylesheet" href="css/order-management.css"/>
        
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
                    <h1><i class="fas fa-box"></i> Quản lý đơn hàng</h1>
                    <a href="manager" class="btn-back">
                        <i class="fas fa-arrow-left"></i> Quay lại Dashboard
                    </a>
                </div>
                <div class="content">
                    <div class="filter-bar">
                        <button class="btn-filter status-all active" onclick="filterStatus('all', this)">Tất cả</button>
                        <button class="btn-filter status-pending" onclick="filterStatus('Pending', this)">Chờ duyệt</button>
                        <button class="btn-filter status-confirmed" onclick="filterStatus('Confirmed', this)">Đã xác nhận</button>
                        <button class="btn-filter status-delivered" onclick="filterStatus('Delivered', this)">Đã giao</button>
                        <button class="btn-filter status-cancelled" onclick="filterStatus('Cancelled', this)">Đã huỷ</button>
                    </div>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>Mã ĐH</th>
                                    <th>User ID</th>
                                    <th>Tên người dùng</th>
                                    <th>Địa chỉ</th>
                                    <th>SĐT</th>
                                    <th>Tổng tiền</th>
                                    <th>Trạng thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="order-table-body">
                                <c:choose>
                                    <c:when test="${not empty allOrders}">
                                        <c:forEach var="order" items="${allOrders}">
                                            <tr data-status="${order.status}">
                                                <td>${order.orderId}</td>
                                                <td>${order.userId}</td>
                                                <td>${order.userName != null ? order.userName : 'N/A'}</td>
                                                <td>${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                                <td>${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                                <td>
                                                    <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                                                </td>
                                                <td>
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
                                                <td>
                                                    <button class="btn-view-detail" title="Xem chi tiết" onclick="viewOrderDetail(${order.orderId})"><i class="fas fa-eye"></i></button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="8" class="no-orders">
                                                <i class="fas fa-inbox" style="font-size: 2rem; margin-bottom: 10px; display: block;"></i>
                                                Không có đơn hàng nào.
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <script>
            function filterStatus(status, btn) {
                document.querySelectorAll('.btn-filter').forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                var rows = document.querySelectorAll('#order-table-body tr');
                rows.forEach(row => {
                    if (status === 'all' || row.getAttribute('data-status') === status) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            }
            function viewOrderDetail(orderId) {
                fetch('manager?service=orderdetail&orderId=' + orderId)
                        .then(res => {
                            if (!res.ok) throw new Error('Lỗi server hoặc không tìm thấy đơn hàng');
                            return res.json();
                        })
                        .then(data => {
                            // Debug: kiểm tra dữ liệu nhận được
                            console.log('Dữ liệu đơn hàng:', data);
                            console.log('Products:', data.products);
                            
                            let html = `<div style='text-align:left;'>`;
                            // Thêm mã đơn hàng vào HTML (nếu có)
                            html += `<b>Mã đơn hàng:</b> \${data.orderId !== null && data.orderId !== undefined ? data.orderId : ''}<br/>`;
                            // Thêm tên khách hàng vào HTML (nếu có)
                            html += `<b>Khách hàng:</b> \${data.userName !== null && data.userName !== undefined ? data.userName : ''}<br/>`;
                            // Thêm trạng thái đơn hàng với class động, nếu không có thì để unknown
                            html += `<b>Trạng thái:</b> <span class='status-\${data.status ? data.status.toLowerCase() : 'unknown'}' style='padding:2px 8px; border-radius:4px;'>\${data.status !== null && data.status !== undefined ? data.status : ''}</span><br/>`;
                            let tongTien = Number(data.totalPrice);
                            if (isNaN(tongTien)) tongTien = 0;
                            html += `<b>Tổng tiền:</b> <span style='color:#dc3545;font-weight:600;'>\${tongTien.toLocaleString()}₫</span><br/><br/>`;
                            html += `<b>Sản phẩm:</b><br/><ul style='padding-left:18px;'>`;
                            
                            // Cải thiện logic kiểm tra sản phẩm
                            const products = data.products || data.orderItems || data.items || [];
                            console.log('Products sau khi xử lý:', products);
                            
                            if (Array.isArray(products) && products.length > 0) {
                                // Lọc bỏ các phần tử null/undefined
                                const validProducts = products.filter(p => p && (p.name || p.productName || p.productId));
                                console.log('Valid products:', validProducts);
                                
                                if (validProducts.length > 0) {
                                    validProducts.forEach(p => {
                                        const name = p.name || p.productName || p.productId || 'Sản phẩm không tên';
                                        const quantity = p.quantity != null ? p.quantity : (p.amount || 1);
                                        const price = p.price != null ? Number(p.price).toLocaleString() + '₫' : 'N/A';
                                        const image = p.image || p.productImage || '';
                                        
                                        html += `<li style='margin-bottom:10px;'>`;
                                        html += `<b>\${name}</b> - SL: \${quantity} - Giá: \${price}`;
                                        if (image) html += `<br/><img src='\${image}' style='max-width:60px;max-height:60px;border-radius:6px;margin-top:4px;'>`;
                                        html += `</li>`;
                                    });
                                } else {
                                    html += `<li>Không có thông tin sản phẩm hợp lệ.</li>`;
                                }
                            } else {
                                html += `<li>Không có sản phẩm nào trong đơn hàng này.</li>`;
                            }
                            html += `</ul></div>`;
                            Swal.fire({
                                title: 'Chi tiết đơn hàng',
                                html: html,
                                width: 600
                            });
                        })
                        .catch(err => {
                            Swal.fire('Lỗi', 'Không thể lấy chi tiết đơn hàng! ' + err.message, 'error');
                        });
            }
        </script>
        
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

            // Gán sự kiện cho nút Xem tất cả
            window.addEventListener('DOMContentLoaded', function() {
                // Cập nhật số lượng thông báo khi trang load
                updateNotificationCount();
                // Cập nhật mỗi 30 giây
                setInterval(updateNotificationCount, 30000);
            });
        </script>
    </body>
</html> 