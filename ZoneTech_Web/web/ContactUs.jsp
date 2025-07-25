<%-- 
    Document   : ContactUs
    Created on : Jun 3, 2025, 1:06:17 PM
    Author     : admin
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Us</title>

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
        .contact-form-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.10);
            padding: 32px;
            margin-bottom: 32px;
        }
        .contact-form-card h3 {
            color: #D10024;
            font-weight: 700;
            margin-bottom: 24px;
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
        .alert {
            border-radius: 8px;
            border: none;
            padding: 16px 20px;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
        }
        .alert-danger {
            background: #f8d7da;
            color: #721c24;
        }
        .info-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .info-card h4 {
            color: white;
            font-weight: 600;
        }
        .contact-info-item {
            display: flex;
            align-items: center;
            margin-bottom: 16px;
        }
        .contact-info-item i {
            width: 40px;
            height: 40px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 16px;
        }
        .map-container {
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 24px rgba(0,0,0,0.10);
        }
        .section-title {
            color: #D10024;
            font-weight: 700;
            margin-bottom: 24px;
            text-align: center;
        }
        .feature-item {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 16px;
            border-left: 4px solid #D10024;
        }
        .feature-item h5 {
            color: #D10024;
            font-weight: 600;
            margin-bottom: 8px;
        }
        .btn-view-contacts {
            background: #005bea;
            border: none;
            color: white;
            font-weight: 600;
            padding: 10px 24px;
            border-radius: 6px;
            text-decoration: none;
            display: inline-block;
            margin-top: 16px;
            transition: all 0.3s ease;
        }
        .btn-view-contacts:hover {
            background: #004bb5;
            color: white;
            transform: translateY(-1px);
        }
    </style>
</head>
<body>

<!-- HEADER -->
<jsp:include page="HomePage/Header.jsp"/>
<!-- /HEADER -->

<!-- Back to Home -->
<div class="d-flex flex-row align-items-center text-danger" style="margin-left: 50px; margin-top: 30px">
    <i class="fa fa-long-arrow-left mr-2" for="back"></i>
    <h6 class="mb-0"><a href="HomePage.jsp" class="text-danger" id="back">Back to Home</a></h6>
</div>

<!-- Alert Messages -->
<c:if test="${not empty success}">
    <div class="container mt-4">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fa fa-check-circle me-2"></i>
            ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<c:if test="${not empty error}">
    <div class="container mt-4">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fa fa-exclamation-circle me-2"></i>
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<!-- Contact Section -->
<div class="container mt-5 mb-5">
    <div class="row">
        <!-- Left Column: Contact Form -->
        <div class="col-lg-6">
            <div class="contact-form-card">
                <h3><i class="fa fa-envelope me-2"></i>Liên Hệ Với Chúng Tôi</h3>
                <p class="text-muted mb-4">Hãy để lại thông tin và tin nhắn của bạn, chúng tôi sẽ phản hồi sớm nhất có thể!</p>
                
                <form action="ContactServlet" method="post">
                    <input type="hidden" name="service" value="submitContact">
                    
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="name" class="form-label">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="name" name="name" required 
                                   value="${sessionScope.acc != null ? sessionScope.acc.name : ''}">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="email" class="form-label">Email <span class="text-danger">*</span></label>
                            <input type="email" class="form-control" id="email" name="email" required
                                   value="${sessionScope.acc != null ? sessionScope.acc.email : ''}">
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="phone" class="form-label">Số điện thoại</label>
                        <input type="tel" class="form-control" id="phone" name="phone" 
                               value="${sessionScope.acc != null ? sessionScope.acc.phone : ''}">
                    </div>
                    
                    <div class="mb-3">
                        <label for="subject" class="form-label">Tiêu đề <span class="text-danger">*</span></label>
                        <select class="form-select" id="subject" name="subject" required>
                            <option value="">Chọn chủ đề</option>
                            <option value="Hỗ trợ sản phẩm">Hỗ trợ sản phẩm</option>
                            <option value="Đặt hàng">Đặt hàng</option>
                            <option value="Bảo hành">Bảo hành</option>
                            <option value="Khiếu nại">Khiếu nại</option>
                            <option value="Góp ý">Góp ý</option>
                            <option value="Khác">Khác</option>
                        </select>
                    </div>
                    
                    <div class="mb-4">
                        <label for="message" class="form-label">Nội dung tin nhắn <span class="text-danger">*</span></label>
                        <textarea class="form-control" id="message" name="message" rows="5" 
                                  placeholder="Hãy mô tả chi tiết vấn đề của bạn..." required></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-submit">
                        <i class="fa fa-paper-plane me-2"></i>Gửi Tin Nhắn
                    </button>
                </form>
                
                <!-- View My Contacts Button for logged in users -->
                <c:if test="${sessionScope.acc != null}">
                    <div class="text-center">
                        <a href="ContactServlet?service=getUserContacts" class="btn-view-contacts">
                            <i class="fa fa-list me-2"></i>Xem Tin Nhắn Của Tôi
                        </a>
                    </div>
                </c:if>
            </div>
        </div>

        <!-- Right Column: Contact Info & Map -->
        <div class="col-lg-6">
            <!-- Contact Information -->
            <div class="info-card">
                <h4><i class="fa fa-info-circle me-2"></i>Thông Tin Liên Hệ</h4>
                <div class="contact-info-item">
                    <i class="fa fa-map-marker"></i>
                    <div>
                        <strong>Địa chỉ:</strong><br>
                        FPT University, Hoa Lac High-Tech Park, Thach That, Hanoi
                    </div>
                </div>
                <div class="contact-info-item">
                    <i class="fa fa-phone"></i>
                    <div>
                        <strong>Điện thoại:</strong><br>
                        0337 152 569
                    </div>
                </div>
                <div class="contact-info-item">
                    <i class="fa fa-envelope"></i>
                    <div>
                        <strong>Email:</strong><br>
                        contact@zonetech.com
                    </div>
                </div>
                <div class="contact-info-item">
                    <i class="fa fa-clock-o"></i>
                    <div>
                        <strong>Giờ làm việc:</strong><br>
                        Thứ 2 - Thứ 7: 8:00 - 18:00
                    </div>
                </div>
            </div>

            <!-- Google Map -->
            <div class="map-container" style="height: 300px;">
                <iframe 
                    src="https://www.google.com/maps?q=Trường+Đại+học+FPT+Hà+Nội,+Khu+Công+Nghệ+Cao+Hoà+Lạc,+Km+29,+Đại+lộ+Thăng+Long,+Thạch+Thất,+Hà+Nội&output=embed" 
                    width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"
                    referrerpolicy="no-referrer-when-downgrade">
                </iframe>
            </div>
        </div>
    </div>
    
    <!-- About Section -->
    <div class="row mt-5">
        <div class="col-12">
            <h2 class="section-title">Về ZoneTech</h2>
            <p class="lead text-center mb-5">ZoneTech là điểm đến tin cậy cho các sản phẩm máy tính và thiết bị gaming chất lượng cao.</p>
        </div>
        
        <div class="col-md-4">
            <div class="feature-item">
                <h5><i class="fa fa-star me-2"></i>Chất Lượng Cao</h5>
                <p class="mb-0">Chúng tôi cung cấp những sản phẩm chất lượng cao với giá cả cạnh tranh nhất.</p>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="feature-item">
                <h5><i class="fa fa-headphones me-2"></i>Hỗ Trợ 24/7</h5>
                <p class="mb-0">Đội ngũ hỗ trợ kỹ thuật chuyên nghiệp sẵn sàng giúp đỡ bạn mọi lúc.</p>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="feature-item">
                <h5><i class="fa fa-shield me-2"></i>Bảo Hành Toàn Diện</h5>
                <p class="mb-0">Tất cả sản phẩm đều được bảo hành chính hãng với thời gian bảo hành dài.</p>
            </div>
        </div>
    </div>
</div>
<!-- /Contact Section -->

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
    $('#message').on('input', function() {
        var message = $(this).val();
        if (message.length < 10) {
            $(this).addClass('is-invalid');
        } else {
            $(this).removeClass('is-invalid').addClass('is-valid');
        }
    });
});
</script>

</body>
</html>
