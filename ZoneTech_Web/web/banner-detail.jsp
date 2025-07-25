<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="icon" href="img/logoWebsite.jpg" type="img/x-icon">
        <title>ZoneTech</title>

        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css" />

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css" />
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css" />

        <!-- nouislider -->
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css" />

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css" />

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
              rel="stylesheet">

        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <!-- Các style riêng của banner-detail giữ nguyên ở đây nếu cần -->
        <style>
            :root {
                --primary-color: #ff6b35;
                --secondary-color: #f7931e;
                --accent-color: #4ecdc4;
                --success-color: #2ecc71;
                --danger-color: #e74c3c;
                --dark-color: #2c3e50;
                --light-bg: #f8fafc;
                --white: #ffffff;
                --shadow-light: 0 2px 20px rgba(0, 0, 0, 0.08);
                --shadow-medium: 0 8px 30px rgba(0, 0, 0, 0.12);
                --gradient-primary: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
                --gradient-accent: linear-gradient(135deg, var(--accent-color), #45b7aa);
            }

            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            .main-container {
                background: var(--white);
                border-radius: 24px;
                box-shadow: var(--shadow-medium);
                overflow: hidden;
                margin: 20px auto;
            }

            /* Banner Section */
            .banner-section {
                background: var(--gradient-primary);
                color: var(--white);
                padding: 36px 0 32px 0;
                text-align: center;
                position: relative;
                overflow: hidden;
            }

            .banner-section::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.15"/><circle cx="20" cy="80" r="0.8" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
                pointer-events: none;
            }

            .banner-content {
                position: relative;
                z-index: 2;
            }

            .promo-banner-img {
                max-width: 800px;
                width: 100%;
                border-radius: 20px;
                box-shadow: 0 15px 50px rgba(0, 0, 0, 0.2);
                transition: transform 0.3s ease;
            }

            .promo-banner-img:hover {
                transform: scale(1.02);
            }

            .banner-title {
                font-size: 2.5rem;
                font-weight: 700;
                margin: 30px 0 20px;
                text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
            }

            .banner-date {
                font-size: 1.1rem;
                margin-bottom: 20px;
                opacity: 0.9;
            }

            .status-badge {
                display: inline-block;
                padding: 12px 24px;
                border-radius: 50px;
                font-size: 1rem;
                font-weight: 600;
                margin-bottom: 20px;
                animation: pulse 2s infinite;
            }

            .status-active {
                background: var(--success-color);
                color: var(--white);
                box-shadow: 0 4px 15px rgba(46, 204, 113, 0.3);
            }

            .status-inactive {
                background: var(--danger-color);
                color: var(--white);
                box-shadow: 0 4px 15px rgba(231, 76, 60, 0.3);
            }

            .cta-button {
                background: var(--white);
                color: var(--primary-color);
                border: none;
                padding: 15px 30px;
                border-radius: 50px;
                font-weight: 600;
                font-size: 1.1rem;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                text-decoration: none;
                display: inline-block;
            }

            .cta-button:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
                color: var(--primary-color);
            }

            /* Products Section */
            .products-section {
                padding: 80px 0;
                background: var(--light-bg);
            }

            .section-title {
                text-align: center;
                font-size: 2.2rem;
                font-weight: 700;
                color: var(--dark-color);
                margin-bottom: 60px;
                position: relative;
            }

            .section-title::after {
                content: '';
                position: absolute;
                bottom: -10px;
                left: 50%;
                transform: translateX(-50%);
                width: 80px;
                height: 4px;
                background: var(--gradient-primary);
                border-radius: 2px;
            }

            .product-card {
                background: var(--white);
                border: none;
                border-radius: 20px;
                overflow: hidden;
                transition: all 0.3s ease;
                box-shadow: var(--shadow-light);
                height: 100%;
                position: relative;
            }

            .product-card:hover {
                transform: translateY(-8px);
                box-shadow: var(--shadow-medium);
            }

            .product-image-container {
                position: relative;
                overflow: hidden;
            }

            .product-image {
                width: 100%;
                height: 220px;
                object-fit: cover;
                transition: transform 0.3s ease;
            }

            .product-card:hover .product-image {
                transform: scale(1.1);
            }

            .product-overlay {
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(0, 0, 0, 0.3);
                opacity: 0;
                transition: opacity 0.3s ease;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .product-card:hover .product-overlay {
                opacity: 1;
            }

            .quick-view-btn {
                background: var(--white);
                color: var(--dark-color);
                border: none;
                padding: 10px 20px;
                border-radius: 25px;
                font-weight: 600;
                transition: all 0.3s ease;
            }

            .product-body {
                padding: 25px;
                text-align: center;
            }

            .product-title {
                font-size: 1.1rem;
                font-weight: 600;
                color: var(--dark-color);
                margin-bottom: 15px;
                min-height: 50px;
                display: flex;
                align-items: center;
                justify-content: center;
                line-height: 1.4;
            }

            .product-price {
                font-size: 1.4rem;
                font-weight: 700;
                color: var(--primary-color);
                margin-bottom: 20px;
            }

            .product-actions {
                display: flex;
                gap: 10px;
                justify-content: center;
            }

            .btn-modern {
                border: none;
                padding: 12px 20px;
                border-radius: 25px;
                font-weight: 600;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                font-size: 0.9rem;
            }

            .btn-outline-modern {
                background: transparent;
                border: 2px solid var(--primary-color);
                color: var(--primary-color);
            }

            .btn-outline-modern:hover {
                background: var(--primary-color);
                color: var(--white);
                transform: translateY(-2px);
            }

            .btn-solid-modern {
                background: var(--gradient-accent);
                color: var(--white);
                border: 2px solid transparent;
            }

            .btn-solid-modern:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(78, 205, 196, 0.3);
                color: var(--white);
            }

            .empty-state {
                text-align: center;
                padding: 80px 20px;
                color: var(--dark-color);
            }

            .empty-state i {
                font-size: 4rem;
                color: #bdc3c7;
                margin-bottom: 20px;
            }

            .empty-state h4 {
                font-size: 1.5rem;
                margin-bottom: 10px;
            }

            /* Animations */
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .animate-fade-in-up {
                animation: fadeInUp 0.6s ease-out;
            }

            /* Responsive Design */
            @media (max-width: 768px) {
                .promo-banner-img {
                    max-width: 100%;
                }

                .banner-title {
                    font-size: 2rem;
                }

                .section-title {
                    font-size: 1.8rem;
                }

                .product-actions {
                    flex-direction: column;
                }

                .btn-modern {
                    width: 100%;
                    justify-content: center;
                }

                .banner-section {
                    padding: 30px 0;
                }

                .products-section {
                    padding: 40px 0;
                }
            }

            /* Special Effects */
            .sparkle {
                position: relative;
                overflow: hidden;
            }

            .sparkle::before {
                content: '';
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: linear-gradient(45deg, transparent 30%, rgba(255, 255, 255, 0.3) 50%, transparent 70%);
                transform: rotate(45deg);
                animation: sparkle 3s infinite;
            }

            @keyframes sparkle {
                0% {
                    transform: translateX(-100%) translateY(-100%) rotate(45deg);
                }

                100% {
                    transform: translateX(100%) translateY(100%) rotate(45deg);
                }
            }
        </style>
    </head>

    <body>

        <jsp:include page="HomePage/Header.jsp" />
        <div class="container-fluid">
            <div class="main-container">
                <!-- Banner Section -->
                <div class="banner-section">
                    <div class="container">
                        <div class="banner-content animate-fade-in-up">
                            <div class="sparkle">
                                <img src="${pageContext.request.contextPath}/${banner.image_url}"
                                     alt="${banner.name}" class="promo-banner-img">
                            </div>
                            <h1 class="banner-title">${banner.name}</h1>
                            <c:if test="${not empty banner.description}">
                                <div class="mb-3"
                                     style="font-size:1.15rem; color:#fff; opacity:0.95; max-width: 700px; margin: 0 auto;">
                                    ${banner.description}</div>
                                </c:if>
                            <div class="banner-date">
                                <i class="fas fa-calendar-alt me-2"></i>
                                <fmt:formatDate value="${banner.start_date}" pattern="dd/MM/yyyy HH:mm" /> -
                                <fmt:formatDate value="${banner.end_date}" pattern="dd/MM/yyyy HH:mm" />
                            </div>
                            <div class="mb-4">
                                <span
                                    class="status-badge ${banner.is_active ? 'status-active' : 'status-inactive'}">
                                    <i class="fas ${banner.is_active ? 'fa-fire' : 'fa-clock'} me-2"></i>
                                    <c:choose>
                                        <c:when test="${banner.is_active}">Đang diễn ra - Nhanh tay kẻo lỡ!
                                        </c:when>
                                        <c:otherwise>Đã kết thúc</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <c:if test="${not empty banner.target_url}">
                                <!-- Đã xóa hoàn toàn target_url, không hiển thị gì ở đây -->
                            </c:if>
                        </div>
                    </div>
                </div>

                <!-- Products Section -->
                <div class="products-section">
                    <div class="container">
                        <h2 class="section-title animate-fade-in-up">
                            <i class="fas fa-star me-3" style="color: var(--secondary-color);"></i>
                            Sản phẩm Hot trong chương trình
                        </h2>

                        <c:choose>
                            <c:when test="${not empty bannerProducts}">
                                <div class="row g-4">
                                    <c:forEach var="product" items="${bannerProducts}" varStatus="status">
                                        <div class="col-lg-3 col-md-4 col-sm-6 animate-fade-in-up"
                                             style="animation-delay: ${status.index * 0.1}s">
                                            <div class="product-card">
                                                <div class="product-image-container">
                                                    <img src="${product.mainImage.image_url}"
                                                         class="product-image" alt="${product.name}">
                                                    <div class="product-overlay">
                                                        <button class="quick-view-btn"
                                                                data-product-id="${product.product_id}">
                                                            <i class="fas fa-eye me-2"></i>Xem nhanh
                                                        </button>
                                                    </div>
                                                </div>
                                                <div class="product-body">
                                                    <h6 class="product-title">${product.name}</h6>
                                                    <div class="product-price">
                                                        <fmt:formatNumber value="${product.price}" type="number"
                                                                          minFractionDigits="0" />₫
                                                    </div>
                                                    <div class="product-actions">
                                                        <a href="#"
                                                           class="btn-modern btn-outline-modern add-to-cart-btn"
                                                           data-product-id="${product.product_id}">
                                                            <i class="fas fa-shopping-cart"></i>Thêm vào giỏ
                                                            hàng
                                                        </a>
                                                        <a href="detail-product?id=${product.product_id}"
                                                           class="btn-modern btn-solid-modern">
                                                            <i class="fas fa-info-circle"></i>Chi tiết
                                                        </a>
                                                        <a href="CartControl?action=checkout&productId=${product.product_id}&quantity=1"
                                                           class="btn-modern btn-solid-modern"
                                                           style="background: var(--primary-color); color: #fff;">
                                                            <i class="fas fa-bolt"></i> Mua ngay
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state animate-fade-in-up">
                                    <i class="fas fa-box-open"></i>
                                    <h4>Chưa có sản phẩm nào</h4>
                                    <p>Chương trình khuyến mãi này hiện chưa có sản phẩm nào. Vui lòng quay lại
                                        sau!</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Xem nhanh sản phẩm -->
        <div class="modal fade" id="quickViewModal" tabindex="-1" aria-labelledby="quickViewModalLabel"
             aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-centered" style="max-width: 90vw;">
                <div class="modal-content" style="max-height: 90vh; overflow-y: auto;">
                    <div class="modal-header">
                        <h5 class="modal-title" id="quickViewModalLabel">Thông tin sản phẩm</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"
                                aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body" id="quickViewContent">
                        <!-- Nội dung sản phẩm sẽ được chèn ở đây -->
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/jquery.min.js"></script>
        <script>
            // Add smooth animations on scroll
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, observerOptions);

            // Observe all animated elements
            document.querySelectorAll('.animate-fade-in-up').forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(30px)';
                el.style.transition = 'all 0.6s ease-out';
                observer.observe(el);
            });

            // Add click effect to cards
            document.querySelectorAll('.product-card').forEach(card => {
                card.addEventListener('click', function (e) {
                    if (!e.target.closest('a') && !e.target.closest('button')) {
                        const detailLink = this.querySelector('a[href*="detail-product"]');
                        if (detailLink) {
                            window.location.href = detailLink.href;
                        }
                    }
                });
            });

            // Add loading effect to buttons
            document.querySelectorAll('.btn-modern').forEach(btn => {
                btn.addEventListener('click', function () {
                    if (this.href && this.href.includes('add-to-cart')) {
                        const originalText = this.innerHTML;
                        this.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Đang thêm...';
                        this.style.pointerEvents = 'none';

                        setTimeout(() => {
                            this.innerHTML = originalText;
                            this.style.pointerEvents = 'auto';
                        }, 1500);
                    }
                });
            });
        </script>
        <script>
            $(document).ready(function () {
                $('.add-to-cart-btn').on('click', function (e) {
                    e.preventDefault();
                    var productId = $(this).data('product-id');
                    var quantity = 1;
                    $.ajax({
                        url: 'CartControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            productId: productId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        success: function (response) {
                            if (response.status === "success") {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        },
                        error: function () {
                            Swal.fire({
                                title: "Lỗi!",
                                text: 'Bạn phải đăng nhập mới thêm được sản phẩm vào giỏ hàng',
                                icon: "error"
                            });
                        }
                    });
                });
            });
        </script>
        <script>
            $(document).ready(function () {
                // Xử lý dropdown cho giỏ hàng
                $('.dropdown-toggle').on('click', function (e) {
                    e.preventDefault();
                    var $dropdown = $(this).parent('.dropdown');
                    $('.dropdown').not($dropdown).removeClass('open');
                    $dropdown.toggleClass('open');
                });
                // Đóng dropdown khi click ra ngoài
                $(document).on('click', function (e) {
                    if (!$(e.target).closest('.dropdown').length) {
                        $('.dropdown').removeClass('open');
                    }
                });
            });
        </script>
        <style>
            .dropdown.open .cart-dropdown {
                display: block !important;
            }

            .cart-dropdown {
                display: none;
                position: absolute;
                right: 0;
                background: #fff;
                z-index: 1000;
                min-width: 320px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            }
        </style>
        <script>
            $(document).ready(function () {
                $('.quick-view-btn').on('click', function (e) {
                    e.stopPropagation();
                    var productId = $(this).data('product-id');
                    $.ajax({
                        url: 'DetailProductControl',
                        type: 'GET',
                        data: {product_id: productId},
                        success: function (data) {
                            // Parse HTML và lấy phần nội dung chính
                            var tempDiv = document.createElement('div');
                            tempDiv.innerHTML = data;
                            var mainContent = tempDiv.querySelector('.main-product');
                            if (mainContent) {
                                $('#quickViewContent').html(mainContent.outerHTML);
                            } else {
                                $('#quickViewContent').html(data);
                            }
                            var modal = new bootstrap.Modal(document.getElementById('quickViewModal'));
                            modal.show();
                        },
                        error: function () {
                            $('#quickViewContent').html('<div class="text-danger">Không thể tải thông tin sản phẩm.</div>');
                            var modal = new bootstrap.Modal(document.getElementById('quickViewModal'));
                            modal.show();
                        }
                    });
                });
            });
        </script>
    </body>

</html>