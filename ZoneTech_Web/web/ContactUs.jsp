<%-- 
    Document   : ContactUs
    Created on : Jun 3, 2025, 1:06:17 PM
    Author     : admin
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
</head>
<body>

<!-- HEADER -->
<div id="top-header">
    <div class="container">
        <ul class="header-links pull-left">
            <li><a href="#"><i class="fa fa-phone"></i> 0337152569</a></li>
            <li><a href="#"><i class="fa fa-envelope-o"></i> zonetech@.com</a></li>
            <li><a href="#"><i class="fa fa-map-marker"></i> FPT</a></li>
        </ul>
        <ul class="header-links pull-right">
            <c:if test="${sessionScope.acc != null}">
                <li><a href="Profile.jsp">Hello ${sessionScope.acc.name}</a></li>
                <li><a href="LogoutControl">Logout</a></li>
            </c:if>
            <c:if test="${sessionScope.acc == null}">
                <li><a href="Login.jsp">Login</a></li>
            </c:if>
        </ul>
    </div>
</div>
<!-- /HEADER -->

<!-- Back to Home -->
<div class="d-flex flex-row align-items-center text-danger" style="margin-left: 50px; margin-top: 30px">
    <i class="fa fa-long-arrow-left mr-2" for="back"></i>
    <h6 class="mb-0"><a href="HomePage.jsp" class="text-danger" id="back">Back to Home</a></h6>
</div>

<!-- Contact Section -->
<div class="container mt-5 mb-5">
    <div class="row">
        <!-- Left Column -->
        <div class="col-md-6">
            <h2 class="mb-3 text-primary fw-bold">About ZoneTech</h2>
            <p class="lead">Your Trusted Computer Store</p>
            <p>ZoneTech is a top destination for premium computer and gaming gear. We provide high-end gaming PCs, office desktops, and business laptops. With a passion for quality and customer care, we are proud to be a trusted brand in the market.</p>

            <div class="mt-4">
                <h5 class="fw-semibold text-success">Why Choose Us?</h5>
                <ul class="list-unstyled">
                    <li><i class="fa fa-check text-success me-2"></i> Premium Quality Products</li>
                    <li><i class="fa fa-check text-success me-2"></i> Expert Technical Support</li>
                    <li><i class="fa fa-check text-success me-2"></i> Competitive Pricing</li>
                    <li><i class="fa fa-check text-success me-2"></i> Warranty on All Products</li>
                </ul>
            </div>

            <div class="mt-4">
                <h5 class="fw-semibold">Contact Information</h5>
                <p><i class="fa fa-map-marker me-2"></i> FPT University, Hoa Lac High-Tech Park, Thach That, Hanoi</p>
                <p><i class="fa fa-phone me-2"></i> 0337 152 569</p>
                <p><i class="fa fa-envelope me-2"></i> contact@zonetech.com</p>
            </div>
        </div>

        <!-- Right Column: Google Map -->
        <div class="col-md-6">
            <h2 class="mb-3 text-primary fw-bold">Our Location</h2>
            <div class="map-container shadow rounded" style="height: 400px; overflow: hidden;">
                <iframe 
                    src="https://www.google.com/maps?q=Trường+Đại+học+FPT+Hà+Nội,+Khu+Công+Nghệ+Cao+Hoà+Lạc,+Km+29,+Đại+lộ+Thăng+Long,+Thạch+Thất,+Hà+Nội&output=embed" 
                    width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"
                    referrerpolicy="no-referrer-when-downgrade">
                </iframe>
            </div>
        </div>
    </div>
</div>
<!-- /Contact Section -->

<!-- FOOTER -->
<jsp:include page="HomePage/Footer.jsp"/>
</body>
</html>
