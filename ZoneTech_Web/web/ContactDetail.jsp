<%-- 
    Document   : ContactDetail
    Created on : Jun 3, 2025, 1:06:17 PM
    Author     : admin
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Liên Hệ - Admin</title>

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
        .contact-detail-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.10);
            padding: 32px;
            margin-bottom: 24px;
        }
        .contact-info-section {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .contact-info-item {
            display: flex;
            align-items: center;
            margin-bottom: 16px;
        }
        .contact-info-item:last-child {
            margin-bottom: 0;
        }
        .contact-info-icon {
            width: 40px;
            height: 40px;
            background: #D10024;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 16px;
            flex-shrink: 0;
        }
        .contact-info-content {
            flex-grow: 1;
        }
        .contact-info-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 4px;
        }
        .contact-info-value {
            color: #6c757d;
        }
        .message-section {
            background: #fff;
            border: 2px solid #e9ecef;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .message-header {
            display: flex;
            justify-content: between;
            align-items: center;
            margin-bottom: 16px;
            padding-bottom: 16px;
            border-bottom: 1px solid #e9ecef;
        }
        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
        }
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        .status-resolved {
            background: #d4edda;
            color: #155724;
        }
        .message-content {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 16px;
            white-space: pre-wrap;
            line-height: 1.6;
        }
        .response-section {
            background: #e8f4fd;
            border: 2px solid #bee5eb;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .response-form {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }
        .form-control, .form-select {
            border-radius: 8px;
            border: 2px solid #e9ecef;
            padding: 12px 16px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        .form-control:focus, .form-select:focus {
            border-color: #D10024;
            box-shadow: 0 0 0 0.2rem rgba(209,0,36,0.25);
        }
        .btn-submit {
            background: #D10024;
            border: none;
            color: white;
            font-weight: 600;
            padding: 12px 32px;
            border-radius: 8px;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }
        .btn-submit:hover {
            background: #b8001c;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(209,0,36,0.3);
        }
        .btn-back {
            background: #6c757d;
            border: none;
            color: white;
            font-weight: 600;
            padding: 10px 24px;
            border-radius: 6px;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }
        .btn-back:hover {
            background: #5a6268;
            color: white;
            transform: translateY(-1px);
        }
        .alert {
            border-radius: 8px;
            border: none;
            padding: 16px 20px;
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
                <h1 class="mb-0"><i class="fa fa-envelope me-3"></i>Chi Tiết Liên Hệ</h1>
                <p class="mb-0 mt-2">Xem và phản hồi tin nhắn liên hệ từ khách hàng</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="ContactManagementServlet?service=list" class="btn btn-light">
                    <i class="fa fa-arrow-left me-2"></i>Quay Lại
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
    <c:if test="${not empty contact}">
        <!-- Contact Information -->
        <div class="contact-detail-card">
            <div class="row">
                <div class="col-md-8">
                    <h3 class="mb-4">
                        <i class="fa fa-user me-2"></i>Thông Tin Người Gửi
                    </h3>
                    
                    <div class="contact-info-section">
                        <div class="contact-info-item">
                            <div class="contact-info-icon">
                                <i class="fa fa-user"></i>
                            </div>
                            <div class="contact-info-content">
                                <div class="contact-info-label">Họ và tên</div>
                                <div class="contact-info-value">${contact.name}</div>
                            </div>
                        </div>
                        
                        <div class="contact-info-item">
                            <div class="contact-info-icon">
                                <i class="fa fa-envelope"></i>
                            </div>
                            <div class="contact-info-content">
                                <div class="contact-info-label">Email</div>
                                <div class="contact-info-value">${contact.email}</div>
                            </div>
                        </div>
                        
                        <c:if test="${not empty contact.phone}">
                            <div class="contact-info-item">
                                <div class="contact-info-icon">
                                    <i class="fa fa-phone"></i>
                                </div>
                                <div class="contact-info-content">
                                    <div class="contact-info-label">Số điện thoại</div>
                                    <div class="contact-info-value">${contact.phone}</div>
                                </div>
                            </div>
                        </c:if>
                        
                        <div class="contact-info-item">
                            <div class="contact-info-icon">
                                <i class="fa fa-tag"></i>
                            </div>
                            <div class="contact-info-content">
                                <div class="contact-info-label">Tiêu đề</div>
                                <div class="contact-info-value">${contact.subject}</div>
                            </div>
                        </div>
                        
                        <div class="contact-info-item">
                            <div class="contact-info-icon">
                                <i class="fa fa-calendar"></i>
                            </div>
                            <div class="contact-info-content">
                                <div class="contact-info-label">Ngày gửi</div>
                                <div class="contact-info-value">
                                    <fmt:formatDate value="${contact.created_at}" pattern="dd/MM/yyyy HH:mm"/>
                                </div>
                            </div>
                        </div>
                        
                        <c:if test="${contact.user_id > 0}">
                            <div class="contact-info-item">
                                <div class="contact-info-icon">
                                    <i class="fa fa-user-circle"></i>
                                </div>
                                <div class="contact-info-content">
                                    <div class="contact-info-label">Loại người dùng</div>
                                    <div class="contact-info-value">Thành viên (ID: ${contact.user_id})</div>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="text-center">
                        <h4 class="mb-3">Trạng Thái</h4>
                        <c:choose>
                            <c:when test="${contact.status == 'Pending'}">
                                <span class="status-badge status-pending">
                                    <i class="fa fa-clock-o me-2"></i>Chờ Phản Hồi
                                </span>
                            </c:when>
                            <c:when test="${contact.status == 'Resolved'}">
                                <span class="status-badge status-resolved">
                                    <i class="fa fa-check me-2"></i>Đã Hoàn Thành
                                </span>
                            </c:when>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- Message Content -->
        <div class="contact-detail-card">
            <h3 class="mb-4">
                <i class="fa fa-comment me-2"></i>Nội Dung Tin Nhắn
            </h3>
            
            <div class="message-section">
                <div class="message-content">
                    ${contact.message}
                </div>
            </div>
        </div>

        <!-- Admin Response -->
        <c:if test="${not empty contact.admin_response}">
            <div class="contact-detail-card">
                <h3 class="mb-4">
                    <i class="fa fa-reply me-2"></i>Phản Hồi Của Admin
                </h3>
                
                <div class="response-section">
                    <div class="message-content">
                        ${contact.admin_response}
                    </div>
                    <div class="text-muted mt-2">
                        <small>
                            <i class="fa fa-clock-o me-1"></i>
                            Cập nhật lúc: <fmt:formatDate value="${contact.updated_at}" pattern="dd/MM/yyyy HH:mm"/>
                        </small>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Response Form -->
        <div class="contact-detail-card">
            <h3 class="mb-4">
                <i class="fa fa-edit me-2"></i>Phản Hồi
            </h3>
            
            <form action="ContactManagementServlet" method="post">
                <input type="hidden" name="service" value="respond">
                <input type="hidden" name="contact_id" value="${contact.contact_id}">
                
                <div class="response-form">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="status" class="form-label">Cập nhật trạng thái</label>
                            <select class="form-select" id="status" name="status" required>
                                <option value="Pending" ${contact.status == 'Pending' ? 'selected' : ''}>Chờ Phản Hồi</option>
                                <option value="Resolved" ${contact.status == 'Resolved' ? 'selected' : ''}>Đã Hoàn Thành</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="admin_response" class="form-label">Nội dung phản hồi <span class="text-danger">*</span></label>
                        <textarea class="form-control" id="admin_response" name="admin_response" rows="6" 
                                  placeholder="Nhập nội dung phản hồi cho khách hàng..." required>${contact.admin_response}</textarea>
                        <div class="form-text">Phản hồi này sẽ được gửi đến khách hàng</div>
                    </div>
                    
                    <div class="d-flex gap-3">
                        <button type="submit" class="btn btn-submit">
                            <i class="fa fa-paper-plane me-2"></i>Gửi Phản Hồi
                        </button>
                        <a href="ContactManagementServlet?service=list" class="btn btn-back">
                            <i class="fa fa-arrow-left me-2"></i>Quay Lại
                        </a>
                    </div>
                </div>
            </form>
        </div>
    </c:if>
    
    <c:if test="${empty contact}">
        <div class="contact-detail-card text-center">
            <i class="fa fa-exclamation-triangle fa-3x text-warning mb-3"></i>
            <h4>Không tìm thấy liên hệ</h4>
            <p>Liên hệ bạn đang tìm kiếm không tồn tại hoặc đã bị xóa.</p>
            <a href="ContactManagementServlet?service=list" class="btn btn-primary">
                <i class="fa fa-arrow-left me-2"></i>Quay Lại Danh Sách
            </a>
        </div>
    </c:if>
</div>

<!-- FOOTER -->
<jsp:include page="HomePage/Footer.jsp"/>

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
    
    // Form validation
    $('#admin_response').on('input', function() {
        var response = $(this).val();
        if (response.length < 10) {
            $(this).addClass('is-invalid');
        } else {
            $(this).removeClass('is-invalid').addClass('is-valid');
        }
    });
    
    // Auto-resize textarea
    $('#admin_response').on('input', function() {
        this.style.height = 'auto';
        this.style.height = (this.scrollHeight) + 'px';
    });
});
</script>

</body>
</html> 