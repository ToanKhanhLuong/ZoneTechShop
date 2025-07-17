<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý vận chuyển - ZoneTech</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); min-height: 100vh; }
        .container { display: flex; min-height: 100vh; }
        .sidebar { width: 280px; background: #000; color: white; padding: 0; box-shadow: 2px 0 10px rgba(0,0,0,0.1); }
        .sidebar-header { padding: 20px; background: rgba(220, 53, 69, 0.9); border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h2 { font-size: 1.4rem; font-weight: 600; display: flex; align-items: center; gap: 10px; }
        .sidebar-header i { font-size: 1.6rem; }
        .sidebar-menu { list-style: none; padding: 20px 0; }
        .sidebar-menu li { margin: 5px 0; }
        .sidebar-menu a { display: flex; align-items: center; padding: 15px 20px; color: white; text-decoration: none; transition: all 0.3s ease; border-left: 4px solid transparent; }
        .sidebar-menu a:hover { background: rgba(255,255,255,0.1); border-left-color: #dc3545; padding-left: 24px; }
        .sidebar-menu a.active { background: rgba(220, 53, 69, 0.8); border-left-color: #fff; }
        .sidebar-menu i { width: 20px; margin-right: 12px; font-size: 1.1rem; }
        .main-content { flex: 1; padding: 0; }
        .header { background: white; padding: 20px 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { color: #2c3e50; font-size: 1.8rem; font-weight: 600; display: flex; align-items: center; gap: 10px; }
        .btn-back { background: #dc3545; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-weight: 500; text-decoration: none; display: flex; align-items: center; gap: 8px; }
        .btn-back:hover { background: #c82333; }
        .content { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); margin: 30px; }
        .tabs { display: flex; gap: 10px; margin-bottom: 20px; }
        .tab-btn { border: none; outline: none; background: #f1f3f6; color: #dc3545; font-weight: 500; padding: 8px 18px; border-radius: 20px; cursor: pointer; font-size: 1rem; transition: background 0.2s, color 0.2s; }
        .tab-btn.active, .tab-btn:hover { background: #dc3545; color: #fff; }
        .table-container { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px 8px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f8f9fa; font-weight: 600; color: #495057; }
        tr:hover { background-color: #f8f9fa; }
        .status-confirmed { background-color: #007bff; color: white; padding: 4px 8px; border-radius: 4px; font-weight: 500; font-size: 0.9rem; }
        .status-shipping { background-color: #ffc107; color: #000; padding: 4px 8px; border-radius: 4px; font-weight: 500; font-size: 0.9rem; }
        .status-delivered { background-color: #28a745; color: white; padding: 4px 8px; border-radius: 4px; font-weight: 500; font-size: 0.9rem; }
        .no-orders { text-align: center; padding: 40px; color: #6c757d; font-size: 1.1rem; }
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
            <li><a href="manager?service=shippingmanage" class="active"><i class="fas fa-shipping-fast"></i> Vận chuyển</a></li>
            <li><a href="#warehouse"><i class="fas fa-warehouse"></i> Kho hàng</a></li>
            <li><a href="#promotion"><i class="fas fa-gift"></i> Khuyến mãi</a></li>
            <li><a href="#staff"><i class="fas fa-users"></i> Nhân viên & Thống kê</a></li>
        </ul>
    </div>
    <!-- Main Content -->
    <div class="main-content">
        <div class="header">
            <h1><i class="fas fa-shipping-fast"></i> Quản lý vận chuyển</h1>
            <a href="manager" class="btn-back"><i class="fas fa-arrow-left"></i> Quay lại Dashboard</a>
        </div>
        <div class="content">
            <div class="tabs">
                <button class="tab-btn active" onclick="showTab('Confirmed')">Chờ gán</button>
                <button class="tab-btn" onclick="showTab('Assigned')">Đã gán</button>
                <button class="tab-btn" onclick="showTab('Packed')">Packed</button>
                <button class="tab-btn" onclick="showTab('ReadyToShip')">ReadyToShip</button>
                <button class="tab-btn" onclick="showTab('Shipping')">Đang giao</button>
                <button class="tab-btn" onclick="showTab('Delivered')">Đã giao</button>
            </div>
            <div id="tab-confirmed" class="tab-content">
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
                                <th>Gán</th>
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty confirmedOrders}">
                                <c:forEach var="order" items="${confirmedOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>${order.userName != null ? order.userName : 'N/A'}</td>
                                        <td>${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                        <td>${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-confirmed">${order.status}</span></td>
                                        <td><button class="btn-assign" onclick="openAssignModal(${order.orderId})">Gán</button></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="8" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
            <div id="tab-assigned" class="tab-content" style="display:none;">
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
                                <th>Shipper ID</th>
                                <th>Shipper</th>
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty assignedConfirmedOrders}">
                                <c:forEach var="order" items="${assignedConfirmedOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>${order.userName != null ? order.userName : 'N/A'}</td>
                                        <td>${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                        <td>${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-confirmed">${order.status}</span></td>
                                        <td>${order.shipperId}</td>
                                        <td>
                                            <c:forEach var="shipper" items="${shippers}">
                                                <c:if test="${shipper.user_id == order.shipperId}">
                                                    ${shipper.name} (${shipper.phone})
                                                </c:if>
                                            </c:forEach>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="8" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
            <div id="tab-packed" class="tab-content" style="display:none;">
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
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty packedOrders}">
                                <c:forEach var="order" items="${packedOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userName}">${order.userName}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userAddress}">${order.userAddress}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userPhone}">${order.userPhone}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-confirmed">${order.status}</span></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="7" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
            <div id="tab-readytoship" class="tab-content" style="display:none;">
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
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty readyToShipOrders}">
                                <c:forEach var="order" items="${readyToShipOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userName}">${order.userName}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userAddress}">${order.userAddress}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty order.userPhone}">${order.userPhone}</c:when>
                                                <c:otherwise>N/A</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-confirmed">${order.status}</span></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="7" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
            <div id="tab-shipping" class="tab-content" style="display:none;">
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
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty shippingOrders}">
                                <c:forEach var="order" items="${shippingOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>${order.userName != null ? order.userName : 'N/A'}</td>
                                        <td>${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                        <td>${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-shipping">${order.status}</span></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="7" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
            <div id="tab-delivered" class="tab-content" style="display:none;">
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
                            </tr>
                        </thead>
                        <tbody>
                        <c:choose>
                            <c:when test="${not empty deliveredOrders}">
                                <c:forEach var="order" items="${deliveredOrders}">
                                    <tr>
                                        <td>${order.orderId}</td>
                                        <td>${order.userId}</td>
                                        <td>${order.userName != null ? order.userName : 'N/A'}</td>
                                        <td>${order.userAddress != null ? order.userAddress : 'N/A'}</td>
                                        <td>${order.userPhone != null ? order.userPhone : 'N/A'}</td>
                                        <td><fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/></td>
                                        <td><span class="status-delivered">${order.status}</span></td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="7" class="no-orders">Không có đơn hàng nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Modal chọn shipper -->
<div id="assignModal" style="display:none; position:fixed; top:0; left:0; width:100vw; height:100vh; background:rgba(0,0,0,0.3); z-index:9999; align-items:center; justify-content:center;">
    <div style="background:#fff; padding:30px; border-radius:10px; min-width:320px; max-width:90vw; margin:auto; position:relative;">
        <h3>Chọn shipper để gán</h3>
        <form id="assignForm" method="get" action="manager">
            <input type="hidden" name="service" value="assignShipper"/>
            <input type="hidden" name="orderId" id="assignOrderId"/>
            <div style="margin:20px 0;">
                <select name="shipperId" id="shipperSelect" required style="width:100%;padding:8px;">
                    <option value="">-- Chọn shipper --</option>
                    <c:forEach var="shipper" items="${shippers}">
                        <option value="${shipper.user_id}">${shipper.name} (${shipper.phone})</option>
                    </c:forEach>
                </select>
            </div>
            <div style="text-align:right;">
                <button type="button" onclick="closeAssignModal()" style="margin-right:10px;">Hủy</button>
                <button type="submit">Gán</button>
            </div>
        </form>
    </div>
</div>
<script>
    function showTab(tab) {
        document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
        if(tab === 'Confirmed') document.querySelectorAll('.tab-btn')[0].classList.add('active');
        if(tab === 'Assigned') document.querySelectorAll('.tab-btn')[1].classList.add('active');
        if(tab === 'Packed') document.querySelectorAll('.tab-btn')[2].classList.add('active');
        if(tab === 'ReadyToShip') document.querySelectorAll('.tab-btn')[3].classList.add('active');
        if(tab === 'Shipping') document.querySelectorAll('.tab-btn')[4].classList.add('active');
        if(tab === 'Delivered') document.querySelectorAll('.tab-btn')[5].classList.add('active');
        document.getElementById('tab-confirmed').style.display = (tab === 'Confirmed') ? '' : 'none';
        document.getElementById('tab-assigned').style.display = (tab === 'Assigned') ? '' : 'none';
        document.getElementById('tab-packed').style.display = (tab === 'Packed') ? '' : 'none';
        document.getElementById('tab-readytoship').style.display = (tab === 'ReadyToShip') ? '' : 'none';
        document.getElementById('tab-shipping').style.display = (tab === 'Shipping') ? '' : 'none';
        document.getElementById('tab-delivered').style.display = (tab === 'Delivered') ? '' : 'none';
    }
    function openAssignModal(orderId) {
        document.getElementById('assignOrderId').value = orderId;
        document.getElementById('assignModal').style.display = 'flex';
    }
    function closeAssignModal() {
        document.getElementById('assignModal').style.display = 'none';
    }
    // Đóng modal khi click ra ngoài
    window.onclick = function(event) {
        var modal = document.getElementById('assignModal');
        if (event.target === modal) {
            closeAssignModal();
        }
    }
</script>
</body>
</html> 