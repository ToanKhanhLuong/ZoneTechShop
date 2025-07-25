<%-- 
    Document   : ContactManagement
    Created on : Jun 3, 2025, 1:06:17 PM
    Author     : admin
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Liên Hệ - Admin</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Bootstrap -->
    <link rel="stylesheet" href="css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>

    <!-- Other Styles -->
    <link rel="stylesheet" href="css/slick.css"/>
    <link rel="stylesheet" href="css/slick-theme.css"/>
    <link rel="stylesheet" href="css/nouislider.min.css"/>
    <link rel="stylesheet" href="css/font-awesome.min.css"/>
    <link rel="stylesheet" href="css/style.css"/>
    
    <style>
        .admin-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
        }
        .stats-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            border-left: 4px solid;
        }
        .stats-card.pending {
            border-left-color: #ffc107;
        }
        .stats-card.in-progress {
            border-left-color: #17a2b8;
        }
        .stats-card.resolved {
            border-left-color: #28a745;
        }
        .stats-number {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 5px;
        }
        .contact-table {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }
        .contact-table .table {
            margin-bottom: 0;
        }
        .contact-table th {
            background: #f8f9fa;
            border: none;
            font-weight: 600;
            color: #495057;
        }
        .contact-table td {
            border: none;
            border-bottom: 1px solid #e9ecef;
            vertical-align: middle;
        }
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        .status-in-progress {
            background: #d1ecf1;
            color: #0c5460;
        }
        .status-resolved {
            background: #d4edda;
            color: #155724;
        }
        .btn-action {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.85rem;
            text-decoration: none;
            margin-right: 5px;
        }
        .btn-view {
            background: #007bff;
            color: white;
        }
        .btn-view:hover {
            background: #0056b3;
            color: white;
        }
        .btn-delete {
            background: #dc3545;
            color: white;
        }
        .btn-delete:hover {
            background: #c82333;
            color: white;
        }
        .filter-section {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }
        .alert {
            border-radius: 8px;
            border: none;
            padding: 16px 20px;
        }
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.5;
        }
        .pagination {
            justify-content: center;
            margin-top: 20px;
        }
        .page-link {
            border-radius: 6px;
            margin: 0 2px;
            border: 1px solid #dee2e6;
        }
        .page-link:hover {
            background-color: #D10024;
            border-color: #D10024;
            color: white;
        }
        .page-item.active .page-link {
            background-color: #D10024;
            border-color: #D10024;
        }
    </style>
</head>
<body>

<!-- HEADER -->
<jsp:include page="HomePage/Header.jsp"/>
<!-- /HEADER -->

<!-- Admin Header -->
<div class="admin-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1 class="mb-0"><i class="fa fa-envelope me-3"></i>Quản Lý Liên Hệ</h1>
                <p class="mb-0 mt-2">Quản lý và phản hồi các tin nhắn liên hệ từ khách hàng</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="HomePage.jsp" class="btn btn-light">
                    <i class="fa fa-home me-2"></i>Về Trang Chủ
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Alert Messages -->
<c:if test="${not empty success}">
    <div class="container">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fa fa-check-circle me-2"></i>
            ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<c:if test="${not empty error}">
    <div class="container">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fa fa-exclamation-circle me-2"></i>
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<div class="container">
    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="stats-card pending">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stats-number text-warning">${pendingCount}</div>
                        <div class="text-muted">Chờ Phản Hồi</div>
                    </div>
                    <i class="fa fa-clock-o fa-2x text-warning"></i>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stats-card resolved">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="stats-number text-success">${resolvedCount}</div>
                        <div class="text-muted">Đã Hoàn Thành</div>
                    </div>
                    <i class="fa fa-check-circle fa-2x text-success"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h5 class="mb-0"><i class="fa fa-filter me-2"></i>Lọc Theo Trạng Thái & Tiêu Đề</h5>
            </div>
            <div class="col-md-6">
                <form id="filterForm" class="d-flex gap-2" method="get" action="ContactManagementServlet">
                    <input type="hidden" name="service" value="filter" />
                    <select class="form-select" name="status" onchange="document.getElementById('filterForm').submit()">
                        <option value="all" ${selectedStatus == 'all' || empty selectedStatus ? 'selected' : ''}>Tất cả trạng thái</option>
                        <option value="Pending" ${selectedStatus == 'Pending' ? 'selected' : ''}>Chờ phản hồi</option>
                        <option value="Resolved" ${selectedStatus == 'Resolved' ? 'selected' : ''}>Đã hoàn thành</option>
                    </select>
                    <select class="form-select" name="subject" onchange="document.getElementById('filterForm').submit()">
                        <option value="">Chọn chủ đề</option>
                        <option value="Hỗ trợ sản phẩm" ${selectedSubject == 'Hỗ trợ sản phẩm' ? 'selected' : ''}>Hỗ trợ sản phẩm</option>
                        <option value="Đặt hàng" ${selectedSubject == 'Đặt hàng' ? 'selected' : ''}>Đặt hàng</option>
                        <option value="Bảo hành" ${selectedSubject == 'Bảo hành' ? 'selected' : ''}>Bảo hành</option>
                        <option value="Khiếu nại" ${selectedSubject == 'Khiếu nại' ? 'selected' : ''}>Khiếu nại</option>
                        <option value="Góp ý" ${selectedSubject == 'Góp ý' ? 'selected' : ''}>Góp ý</option>
                        <option value="Khác" ${selectedSubject == 'Khác' ? 'selected' : ''}>Khác</option>
                    </select>
                </form>
            </div>
        </div>
    </div>

    <!-- Contacts Table -->
    <div class="contact-table">
        <c:if test="${not empty contacts}">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Người Gửi</th>
                        <th>Email</th>
                        <th>Tiêu Đề</th>
                        <th>Trạng Thái</th>
                        <th>Ngày Gửi</th>
                        <th>Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="contact" items="${contacts}">
                        <tr>
                            <td><strong>#${contact.contact_id}</strong></td>
                            <td>
                                <div>
                                    <strong>${contact.name}</strong>
                                    <c:if test="${contact.user_id > 0}">
                                        <br><small class="text-muted">Thành viên</small>
                                    </c:if>
                                </div>
                            </td>
                            <td>${contact.email}</td>
                            <td>
                                <div class="text-truncate" style="max-width: 200px;" title="${contact.subject}">
                                    ${contact.subject}
                                </div>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${contact.status == 'Pending'}">
                                        <span class="status-badge status-pending">Chờ phản hồi</span>
                                    </c:when>
                                    <c:when test="${contact.status == 'Resolved'}">
                                        <span class="status-badge status-resolved">Đã hoàn thành</span>
                                    </c:when>
                                </c:choose>
                            </td>
                            <td>
                                <fmt:formatDate value="${contact.created_at}" pattern="dd/MM/yyyy HH:mm"/>
                            </td>
                            <td>
                                <a href="ContactManagementServlet?service=view&id=${contact.contact_id}" 
                                   class="btn-action btn-view">
                                    <i class="fa fa-eye me-1"></i>Xem
                                </a>
                                <a href="ContactManagementServlet?service=delete&id=${contact.contact_id}" 
                                   class="btn-action btn-delete"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa liên hệ này?')">
                                    <i class="fa fa-trash me-1"></i>Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
        
        <c:if test="${empty contacts}">
            <div class="empty-state">
                <i class="fa fa-inbox"></i>
                <h4>Không có liên hệ nào</h4>
                <p>Hiện tại chưa có tin nhắn liên hệ nào trong hệ thống.</p>
            </div>
        </c:if>
    </div>
</div>


<!-- jQuery Plugins -->
<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
<script src="js/slick.min.js"></script>
<script src="js/nouislider.min.js"></script>
<script src="js/jquery.zoom.min.js"></script>
<script src="js/main.js"></script>

<script>
$(document).ready(function() {
    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        $('.alert').fadeOut('slow');
    }, 5000);
    
    // Confirm delete
    $('.btn-delete').click(function(e) {
        if (!confirm('Bạn có chắc chắn muốn xóa liên hệ này?')) {
            e.preventDefault();
        }
    });
    
    // Tooltip for truncated text
    $('[title]').tooltip();
});
</script>

</body>
</html> 