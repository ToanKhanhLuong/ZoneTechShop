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

            .main-content {
                flex: 1;
                padding: 0;
            }

            .header {
                background: white;
                padding: 20px 30px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                margin-bottom: 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .header h1 {
                color: #2c3e50;
                font-size: 1.8rem;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .btn-back {
                background: #dc3545;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-weight: 500;
                text-decoration: none;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .btn-back:hover {
                background: #c82333;
            }

            .content {
                background: white;
                border-radius: 10px;
                padding: 30px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.1);
                margin: 30px;
            }

            .table-container {
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            th, td {
                padding: 12px 8px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            th {
                background-color: #f8f9fa;
                font-weight: 600;
                color: #495057;
            }

            tr:hover {
                background-color: #f8f9fa;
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

            .no-orders {
                text-align: center;
                padding: 40px;
                color: #6c757d;
                font-size: 1.1rem;
            }

            .filter-bar {
                margin-bottom: 20px;
                display: flex;
                gap: 10px;
                align-items: center;
            }
            .btn-filter {
                border: none;
                outline: none;
                background: #f1f3f6;
                color: #dc3545;
                font-weight: 500;
                padding: 8px 18px;
                border-radius: 20px;
                box-shadow: 0 2px 8px rgba(220,53,69,0.06);
                cursor: pointer;
                transition: background 0.2s, color 0.2s, box-shadow 0.2s;
                font-size: 1rem;
                display: flex;
                align-items: center;
                gap: 6px;
            }
            .btn-filter.active, .btn-filter:hover {
                background: #dc3545;
                color: #fff;
                box-shadow: 0 4px 16px rgba(220,53,69,0.12);
            }
            .btn-edit-status, .btn-view-detail {
                border: none;
                outline: none;
                background: #f1f3f6;
                color: #007bff;
                border-radius: 50%;
                width: 36px;
                height: 36px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                font-size: 1.1rem;
                margin-right: 6px;
                box-shadow: 0 2px 8px rgba(0,123,255,0.06);
                cursor: pointer;
                transition: background 0.2s, color 0.2s, box-shadow 0.2s;
            }
            .btn-edit-status:hover {
                background: #007bff;
                color: #fff;
                box-shadow: 0 4px 16px rgba(0,123,255,0.12);
            }
            .btn-view-detail {
                color: #28a745;
                box-shadow: 0 2px 8px rgba(40,167,69,0.06);
            }
            .btn-view-detail:hover {
                background: #28a745;
                color: #fff;
                box-shadow: 0 4px 16px rgba(40,167,69,0.12);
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
                                                    <c:if test="${order.status == 'Pending'}">
                                                        <button class="btn-edit-status" title="Sửa trạng thái" onclick="editStatus(${order.orderId}, this)"><i class="fas fa-edit"></i></button>
                                                        </c:if>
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
            function editStatus(orderId, btn) {
                Swal.fire({
                    title: 'Sửa trạng thái đơn hàng',
                    input: 'select',
                    inputOptions: {
                        'Confirmed': 'Đã xác nhận',
                        'Cancelled': 'Đã huỷ'
                    },
                    inputPlaceholder: 'Chọn trạng thái mới',
                    showCancelButton: true,
                    confirmButtonText: 'Cập nhật',
                    cancelButtonText: 'Hủy',
                    inputValidator: (value) => {
                        if (!value) {
                            return 'Bạn phải chọn trạng thái!';
                        }
                    }
                }).then((result) => {
                    if (result.isConfirmed && result.value) {
                        fetch('manager', {
                            method: 'POST',
                            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                            body: 'orderId=' + encodeURIComponent(orderId) + '&status=' + encodeURIComponent(result.value)
                        })
                                .then(res => res.json())
                                .then(data => {
                                    if (data.success) {
                                        Swal.fire('Thành công!', 'Cập nhật trạng thái thành công!', 'success').then(() => location.reload());
                                    } else {
                                        Swal.fire('Lỗi!', data.message || 'Cập nhật thất bại!', 'error');
                                    }
                                });
                    }
                });
            }
            function viewOrderDetail(orderId) {
                fetch('manager?service=orderdetail&orderId=' + orderId)
                        .then(res => res.json())
                        .then(data => {
                            let html = `<div style='text-align:left;'>`;

                            html += `<b>Mã đơn hàng:</b> ${data.orderId || ''}<br/>`;
                            html += `<b>Khách hàng:</b> ${data.userName || ''}<br/>`;
                            html += `<b>Trạng thái:</b> <span class='status-${data.status ? data.status.toLowerCase() : 'unknown'}' style='padding:2px 8px; border-radius:4px;'>${data.status || ''}</span><br/>`;
                            html += `<b>Tổng tiền:</b> <span style='color:#dc3545;font-weight:600;'>${data.totalPrice != null ? Number(data.totalPrice).toLocaleString() : 0}₫</span><br/><br/>`;

                            html += `<b>Sản phẩm:</b><br/><ul style='padding-left:18px;'>`;

                            if (Array.isArray(data.products) && data.products.length > 0) {
                                data.products.forEach(p => {
                                    if (!p)
                                        return; // bỏ qua null
                                    const name = p.name || '';
                                    const quantity = p.quantity != null ? p.quantity : '';
                                    const price = p.price != null ? Number(p.price).toLocaleString() + '₫' : '';
                                    const image = p.image || '';

                                    html += `<li style='margin-bottom:10px;'>`;
                                    if (image) {
                                        html += `<img src='${image}' style='width:48px;height:48px;object-fit:cover;border-radius:6px;margin-right:8px;vertical-align:middle;'/>`;
                                    }
                                    html += `<span style='font-weight:500;'>${name}</span> x <b>${quantity}</b> <span style='color:#007bff;'>${price}</span>`;
                                    html += `</li>`;
                                });
                            } else {
                                html += `<li>Không có sản phẩm nào trong đơn hàng này.</li>`;
                            }

                            html += `</ul></div>`;

                            Swal.fire({
                                title: 'Chi tiết đơn hàng',
                                html: html,
                                width: 600,
                                showCloseButton: true,
                                confirmButtonText: 'Đóng',
                                customClass: {popup: 'swal2-order-detail'}
                            });
                        })
                        .catch(err => {
                            Swal.fire('Lỗi', 'Không thể lấy chi tiết đơn hàng!', 'error');
                            console.error('❌ Lỗi khi fetch order detail:', err);
                        });
            }
        </script>
    </body>
</html> 