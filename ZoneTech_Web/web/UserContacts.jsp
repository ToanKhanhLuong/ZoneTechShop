<%-- 
    Document   : UserContacts
    Created on : Jun 3, 2025, 1:06:17 PM
    Author     : admin
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tin Nhắn Của Tôi</title>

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
        .user-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            margin-bottom: 30px;
        }
        .contact-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.10);
            padding: 24px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }
        .contact-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 32px rgba(0,0,0,0.15);
        }
        .contact-header {
            display: flex;
            justify-content: between;
            align-items: center;
            margin-bottom: 16px;
            padding-bottom: 16px;
            border-bottom: 1px solid #e9ecef;
        }
        .contact-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 4px;
        }
        .contact-date {
            font-size: 0.9rem;
            color: #6c757d;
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
        .status-resolved {
            background: #d4edda;
            color: #155724;
        }
        .contact-message {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 16px;
            white-space: pre-wrap;
            line-height: 1.6;
        }
        .admin-response {
            background: #e8f4fd;
            border: 2px solid #bee5eb;
            border-radius: 8px;
            padding: 16px;
            margin-top: 16px;
        }
        .admin-response-header {
            font-weight: 600;
            color: #0c5460;
            margin-bottom: 8px;
        }
        .btn-new-contact {
            background: #D10024;
            border: none;
            color: white;
            font-weight: 600;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }
        .btn-new-contact:hover {
            background: #b8001c;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(209,0,36,0.3);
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
        .contact-meta {
            display: flex;
            gap: 16px;
            margin-bottom: 12px;
            font-size: 0.9rem;
            color: #6c757d;
        }
        .contact-meta-item {
            display: flex;
            align-items: center;
        }
        .contact-meta-item i {
            margin-right: 6px;
        }
    </style>
</head>
<body>

<!-- HEADER -->
<jsp:include page="HomePage/Header.jsp"/>
<!-- /HEADER -->

<!-- User Header -->
<div class="user-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1 class="mb-0"><i class="fa fa-envelope me-3"></i>Tin Nhắn Của Tôi</h1>
                <p class="mb-0 mt-2">Xem lại các tin nhắn liên hệ và phản hồi từ admin</p>
            </div>
            <div class="col-md-4 text-end">
                <a href="ContactUs.jsp" class="btn btn-light">
                    <i class="fa fa-plus me-2"></i>Gửi Tin Nhắn Mới
                </a>
            </div>
        </div>
    </div>
</div>

<div class="container">
    <c:if test="${not empty userContacts}">
        <div class="row">
            <c:forEach var="contact" items="${userContacts}">
                <div class="col-12">
                    <div class="contact-card">
                        <div class="contact-header">
                            <div class="flex-grow-1">
                                <div class="contact-title">${contact.subject}</div>
                                <div class="contact-meta">
                                    <div class="contact-meta-item">
                                        <i class="fa fa-calendar"></i>
                                        <fmt:formatDate value="${contact.created_at}" pattern="dd/MM/yyyy HH:mm"/>
                                    </div>
                                    <div class="contact-meta-item">
                                        <i class="fa fa-tag"></i>
                                        ${contact.subject}
                                    </div>
                                </div>
                            </div>
                            <div>
                                <c:choose>
                                    <c:when test="${contact.status == 'Pending'}">
                                        <span class="status-badge status-pending">
                                            <i class="fa fa-clock-o me-1"></i>Chờ Phản Hồi
                                        </span>
                                    </c:when>
                                    <c:when test="${contact.status == 'Resolved'}">
                                        <span class="status-badge status-resolved">
                                            <i class="fa fa-check me-1"></i>Đã Hoàn Thành
                                        </span>
                                    </c:when>
                                </c:choose>
                            </div>
                        </div>
                        
                        <div class="contact-message">
                            <strong>Tin nhắn của bạn:</strong><br>
                            ${contact.message}
                        </div>
                        
                        <c:if test="${not empty contact.admin_response}">
                            <div class="admin-response">
                                <div class="admin-response-header">
                                    <i class="fa fa-reply me-2"></i>Phản hồi từ Admin
                                </div>
                                <div class="mb-2">
                                    ${contact.admin_response}
                                </div>
                                <div class="text-muted">
                                    <small>
                                        <i class="fa fa-clock-o me-1"></i>
                                        Phản hồi lúc: <fmt:formatDate value="${contact.updated_at}" pattern="dd/MM/yyyy HH:mm"/>
                                    </small>
                                </div>
                            </div>
                        </c:if>
                        
                        <c:if test="${empty contact.admin_response}">
                            <div class="text-muted text-center py-3">
                                <i class="fa fa-clock-o me-2"></i>
                                Admin sẽ phản hồi sớm nhất có thể
                            </div>
                        </c:if>
                    </div>
                </div>
            </c:forEach>
        </div>
        
        <div class="text-center mt-4">
            <a href="ContactUs.jsp" class="btn-new-contact">
                <i class="fa fa-plus me-2"></i>Gửi Tin Nhắn Mới
            </a>
        </div>
    </c:if>
    
    <c:if test="${empty userContacts}">
        <div class="empty-state">
            <i class="fa fa-inbox"></i>
            <h4>Chưa có tin nhắn nào</h4>
            <p>Bạn chưa gửi tin nhắn liên hệ nào. Hãy gửi tin nhắn đầu tiên để nhận hỗ trợ từ chúng tôi!</p>
            <a href="ContactUs.jsp" class="btn-new-contact">
                <i class="fa fa-plus me-2"></i>Gửi Tin Nhắn Đầu Tiên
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
    // Smooth scroll to top when clicking "Gửi Tin Nhắn Mới"
    $('.btn-new-contact').click(function() {
        $('html, body').animate({
            scrollTop: 0
        }, 500);
    });
});
</script>

</body>
</html> 