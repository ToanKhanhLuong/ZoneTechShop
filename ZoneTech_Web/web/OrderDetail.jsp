<%-- 
    Document   : OrderDetail
    Created on : Jul 3, 2025, 11:26:28 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chi tiết đơn hàng</title>
        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    </head>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Bootstrap -->
    <link rel="stylesheet" href="css/bootstrap.min.css"/>
    <link rel="stylesheet" href="css/slick.css"/>
    <link rel="stylesheet" href="css/slick-theme.css"/>
    <link rel="stylesheet" href="css/nouislider.min.css"/>
    <link rel="stylesheet" href="css/font-awesome.min.css"/>
    <link rel="stylesheet" href="css/style.css"/>
    <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">

    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- Hiển thị thông báo xác nhận nhận hàng -->
        <c:if test="${not empty message}">
            <script>
                document.addEventListener('DOMContentLoaded', function() {
                    Swal.fire({
                        icon: 'success',
                        title: 'Thành công!',
                        text: '${message}',
                        confirmButtonText: 'Đóng'
                    });
                });
            </script>
        </c:if>

        <style>
            .order-detail-wrapper {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                padding: 40px 0;
                position: relative;
            }

            .order-detail-wrapper::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="20" cy="80" r="0.5" fill="white" opacity="0.1"/><circle cx="80" cy="30" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
                pointer-events: none;
            }

            .order-detail-container {
                max-width: 1100px;
                margin: 0 auto;
                position: relative;
                z-index: 1;
            }

            .back-button {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 12px 24px;
                background: rgba(255, 255, 255, 0.95);
                color: #333;
                text-decoration: none;
                border-radius: 50px;
                margin-bottom: 30px;
                transition: all 0.3s ease;
                backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                font-weight: 600;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }

            .back-button:hover {
                background: rgba(255, 255, 255, 1);
                color: #333;
                text-decoration: none;
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            }

            .order-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 24px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                animation: slideUp 0.8s ease-out;
                margin-bottom: 30px;
                position: relative;
            }

            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .order-header {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 30px;
                position: relative;
                overflow: hidden;
            }

            .order-header::before {
                content: '';
                position: absolute;
                top: -50%;
                right: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
                animation: rotate 20s linear infinite;
            }

            @keyframes rotate {
                from { transform: rotate(0deg); }
                to { transform: rotate(360deg); }
            }

            .order-title {
                font-size: 28px;
                font-weight: 700;
                margin-bottom: 8px;
                position: relative;
                z-index: 1;
            }

            .order-subtitle {
                opacity: 0.9;
                font-size: 16px;
                position: relative;
                z-index: 1;
            }

            .order-info-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 20px;
                margin-top: 25px;
                position: relative;
                z-index: 1;
            }

            .order-info-card {
                background: rgba(255, 255, 255, 0.15);
                padding: 20px;
                border-radius: 16px;
                border: 1px solid rgba(255, 255, 255, 0.2);
                backdrop-filter: blur(10px);
                transition: transform 0.3s ease;
            }

            .order-info-card:hover {
                transform: translateY(-5px);
            }

            .order-info-label {
                font-size: 12px;
                opacity: 0.8;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 8px;
            }

            .order-info-value {
                font-size: 18px;
                font-weight: 600;
            }

            .order-products {
                padding: 40px 30px;
            }

            .section-title {
                font-size: 22px;
                font-weight: 700;
                color: #2d3436;
                margin-bottom: 25px;
                position: relative;
                display: inline-block;
            }

            .section-title::after {
                content: '';
                position: absolute;
                bottom: -5px;
                left: 0;
                width: 50px;
                height: 3px;
                background: linear-gradient(135deg, #667eea, #764ba2);
                border-radius: 2px;
            }

            .product-item {
                display: flex;
                align-items: center;
                padding: 25px;
                background: #f8f9fa;
                border-radius: 16px;
                margin-bottom: 16px;
                transition: all 0.3s ease;
                border: 1px solid rgba(0, 0, 0, 0.05);
                position: relative;
                overflow: hidden;
            }

            .product-item::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
                transition: left 0.5s ease;
            }

            .product-item:hover {
                transform: translateY(-3px);
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                background: white;
            }

            .product-item:hover::before {
                left: 100%;
            }

            .product-image {
                width: 90px;
                height: 90px;
                object-fit: cover;
                border-radius: 12px;
                margin-right: 20px;
                border: 3px solid white;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease;
            }

            .product-item:hover .product-image {
                transform: scale(1.05);
            }

            .product-info {
                flex: 1;
                position: relative;
                z-index: 1;
            }

            .product-name {
                font-weight: 600;
                color: #2d3436;
                margin-bottom: 8px;
                font-size: 16px;
            }

            .product-details {
                color: #636e72;
                font-size: 14px;
                display: flex;
                gap: 15px;
                flex-wrap: wrap;
            }

            .product-price {
                text-align: right;
                font-weight: 700;
                color: #667eea;
                font-size: 18px;
                position: relative;
                z-index: 1;
            }

            .order-summary {
                background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
                padding: 30px;
                border-top: 1px solid rgba(0, 0, 0, 0.05);
                position: relative;
            }

            .summary-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 15px;
                padding: 12px 0;
                border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            }

            .summary-row:last-child {
                border-bottom: none;
                margin-bottom: 0;
            }

            .summary-total {
                font-size: 24px;
                font-weight: 700;
                color: #2d3436;
                border-top: 2px solid #667eea;
                padding-top: 20px;
                margin-top: 20px;
                background: linear-gradient(135deg, #667eea, #764ba2);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .alert {
                border-radius: 12px;
                border: none;
                padding: 20px;
                margin-bottom: 30px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }

            .alert-danger {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
            }

            /* Progress Status Styles */
            .progress-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 24px;
                padding: 40px 30px;
                margin-bottom: 30px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                animation: slideUp 0.8s ease-out 0.3s both;
            }

            .progress-wrapper {
                max-width: 900px;
                margin: 0 auto;
            }

            .progress-title {
                text-align: center;
                font-size: 24px;
                font-weight: 700;
                color: #2d3436;
                margin-bottom: 40px;
                position: relative;
            }

            .progress-title::after {
                content: '';
                position: absolute;
                bottom: -10px;
                left: 50%;
                transform: translateX(-50%);
                width: 60px;
                height: 3px;
                background: linear-gradient(135deg, #667eea, #764ba2);
                border-radius: 2px;
            }

            .progress-container {
                position: relative;
                margin-bottom: 40px;
            }

            .progress-line {
                position: absolute;
                top: 25px;
                left: 50px;
                right: 50px;
                height: 4px;
                background: #e9ecef;
                border-radius: 2px;
                z-index: 1;
            }

            .progress-line-fill {
                height: 100%;
                background: linear-gradient(135deg, #667eea, #764ba2);
                border-radius: 2px;
                transition: width 0.8s ease;
                position: relative;
                overflow: hidden;
            }

            .progress-line-fill::after {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
                animation: shimmer 2s infinite;
            }

            @keyframes shimmer {
                0% { left: -100%; }
                100% { left: 100%; }
            }

            .progress-steps {
                display: flex;
                justify-content: space-between;
                position: relative;
                z-index: 2;
            }

            .progress-step {
                display: flex;
                flex-direction: column;
                align-items: center;
                text-align: center;
                flex: 1;
                position: relative;
            }

            .step-icon {
                width: 50px;
                height: 50px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 20px;
                margin-bottom: 15px;
                transition: all 0.3s ease;
                border: 3px solid #e9ecef;
                background: white;
                color: #adb5bd;
                position: relative;
                z-index: 3;
            }

            .step-icon.active {
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: white;
                border-color: #667eea;
                transform: scale(1.1);
                box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
            }

            .step-icon.completed {
                background: linear-gradient(135deg, #00b894, #00a085);
                color: white;
                border-color: #00b894;
            }

            .step-icon.cancelled {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
                border-color: #ff7675;
            }

            .step-title {
                font-weight: 600;
                color: #2d3436;
                font-size: 14px;
                margin-bottom: 5px;
            }

            .step-description {
                font-size: 12px;
                color: #636e72;
                line-height: 1.4;
            }

            .step-icon.active + .step-info .step-title {
                color: #667eea;
                font-weight: 700;
            }

            .step-icon.completed + .step-info .step-title {
                color: #00b894;
            }

            .step-icon.cancelled + .step-info .step-title {
                color: #ff7675;
            }

            .cancelled-notice {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
                padding: 20px;
                border-radius: 16px;
                text-align: center;
                font-weight: 600;
                margin-top: 20px;
                animation: pulse 2s infinite;
            }

            @keyframes pulse {
                0% { transform: scale(1); }
                50% { transform: scale(1.02); }
                100% { transform: scale(1); }
            }

            /* Custom style for Cancel Order button */
            .cancel-order-btn {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 14px 36px;
                font-size: 18px;
                font-weight: 700;
                color: #fff;
                background: linear-gradient(135deg, #ff7675, #d63031);
                border: none;
                border-radius: 50px;
                box-shadow: 0 4px 20px rgba(214,48,49,0.15);
                transition: background 0.2s, transform 0.2s, box-shadow 0.2s;
                cursor: pointer;
                margin-top: 32px;
                margin-bottom: 8px;
                outline: none;
            }
            .cancel-order-btn:hover, .cancel-order-btn:focus {
                background: linear-gradient(135deg, #d63031, #ff7675);
                transform: translateY(-2px) scale(1.04);
                box-shadow: 0 8px 32px rgba(214,48,49,0.25);
            }
            .cancel-order-btn i {
                font-size: 20px;
            }
            .cancel-order-btn-wrapper {
                text-align: right;
                margin-top: 32px;
            }

            @media (max-width: 768px) {
                .order-detail-wrapper {
                    padding: 20px 0;
                }
                
                .order-info-grid {
                    grid-template-columns: 1fr;
                }
                
                .product-item {
                    flex-direction: column;
                    text-align: center;
                    padding: 20px;
                }
                
                .product-image {
                    margin-right: 0;
                    margin-bottom: 15px;
                }
                
                .product-price {
                    text-align: center;
                    margin-top: 10px;
                }

                .progress-steps {
                    flex-direction: column;
                    gap: 30px;
                }

                .progress-step {
                    flex-direction: row;
                    text-align: left;
                }

                .step-icon {
                    margin-right: 15px;
                    margin-bottom: 0;
                }

                .progress-line {
                    display: none;
                }
            }
        </style>

        <div class="order-detail-wrapper">
            <div class="container">
                <div class="order-detail-container">
                    <a href="orderView" class="back-button">
                        <i class="fa fa-arrow-left"></i> Quay lại danh sách đơn hàng
                    </a>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger" role="alert">
                            <i class="fa fa-exclamation-triangle"></i> ${error}
                        </div>
                    </c:if>

                    <c:if test="${not empty order}">
                        <div class="order-card">
                            <div class="order-header">
                                <div class="order-title">Chi tiết đơn hàng #${order.orderId}</div>
                                <div class="order-subtitle">Theo dõi thông tin chi tiết về đơn hàng của bạn</div>
                                
                                <div class="order-info-grid">
                                    <div class="order-info-card">
                                        <div class="order-info-label">Ngày đặt hàng</div>
                                        <div class="order-info-value">
                                            <i class="fa fa-calendar"></i>
                                            <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                        </div>
                                    </div>
                                    
                                    <div class="order-info-card">
                                        <div class="order-info-label">Tổng tiền</div>
                                        <div class="order-info-value">
                                            <i class="fa fa-money"></i>
                                            ₫<fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>
                                        </div>
                                    </div>
                                    
                                    <c:if test="${order.promotionId != null && order.promotionId > 0}">
                                        <div class="order-info-card">
                                            <div class="order-info-label">Mã khuyến mãi</div>
                                            <div class="order-info-value">
                                                <i class="fa fa-gift"></i>
                                                #${order.promotionId}
                                            </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>

                            <%
                            String status = (String) (request.getAttribute("order") != null ? ((entity.Order)request.getAttribute("order")).getStatus() : "");
                            int step = 1;
                            boolean isCancelled = false;
                            
                            if ("Cancelled".equals(status)) {
                                isCancelled = true;
                                step = 0;
                            } else if ("Pending".equals(status)) {
                                step = 1;
                            } else if ("Confirmed".equals(status)) {
                                step = 2;
                            } else if ("Packed".equals(status) || "ReadyToShip".equals(status)) {
                                step = 3;
                            } else if ("Shipping".equals(status)) {
                                step = 4;
                            } else if ("Delivered".equals(status)) {
                                step = 5;
                            }
                        %>

                        
                        <div class="progress-wrapper" style="margin-top: 30px">
                                <h3 class="progress-title">Trạng thái đơn hàng</h3>
                                
                                <div class="progress-container">
                                    <div class="progress-line">
                                        <% String widthValue = isCancelled ? "0%" : ((step - 1) * 25) + "%"; %>
                                        <div class="progress-line-fill" style="width: <%= widthValue %>;"></div>
                                    </div>
                                    
                                    <div class="progress-steps">
                                        <div class="progress-step">
                                            <div class="step-icon <%= step >= 1 && !isCancelled ? (step == 1 ? "active" : "completed") : (isCancelled ? "cancelled" : "") %>">
                                                <i class="fa fa-<%= isCancelled ? "times" : (step > 1 ? "check" : "clock-o") %>"></i>
                                            </div>
                                            <div class="step-info">
                                                <div class="step-title">Đặt hàng</div>
                                                <div class="step-description">Đơn hàng đã được tạo</div>
                                            </div>
                                        </div>
                                        
                                        <div class="progress-step">
                                            <div class="step-icon <%= step >= 2 && !isCancelled ? (step == 2 ? "active" : "completed") : (isCancelled ? "cancelled" : "") %>">
                                                <i class="fa fa-<%= isCancelled ? "times" : (step > 2 ? "check" : (step == 2 ? "spinner fa-spin" : "clock-o")) %>"></i>
                                            </div>
                                            <div class="step-info">
                                                <div class="step-title">Xác nhận</div>
                                                <div class="step-description">Đơn hàng đã được xác nhận</div>
                                            </div>
                                        </div>
                                        
                                        <div class="progress-step">
                                            <div class="step-icon <%= step >= 3 && !isCancelled ? (step == 3 ? "active" : "completed") : (isCancelled ? "cancelled" : "") %>">
                                                <i class="fa fa-<%= isCancelled ? "times" : (step > 3 ? "check" : (step == 3 ? "cube" : "clock-o")) %>"></i>
                                            </div>
                                            <div class="step-info">
                                                <div class="step-title">Đóng gói</div>
                                                <div class="step-description">Đang chuẩn bị hàng</div>
                                            </div>
                                        </div>
                                        
                                        <div class="progress-step">
                                            <div class="step-icon <%= step >= 4 && !isCancelled ? (step == 4 ? "active" : "completed") : (isCancelled ? "cancelled" : "") %>">
                                                <i class="fa fa-<%= isCancelled ? "times" : (step > 4 ? "check" : (step == 4 ? "truck" : "clock-o")) %>"></i>
                                            </div>
                                            <div class="step-info">
                                                <div class="step-title">Vận chuyển</div>
                                                <div class="step-description">Đang giao hàng</div>
                                            </div>
                                        </div>
                                        
                                        <div class="progress-step">
                                            <div class="step-icon <%= step >= 5 && !isCancelled ? "completed" : (isCancelled ? "cancelled" : "") %>">
                                                <i class="fa fa-<%= isCancelled ? "times" : (step >= 5 ? "check" : "clock-o") %>"></i>
                                            </div>
                                            <div class="step-info">
                                                <div class="step-title">Hoàn thành</div>
                                                <div class="step-description">Đã giao thành công</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <% if (isCancelled) { %>
                                    <div class="cancelled-notice">
                                        <i class="fa fa-exclamation-triangle"></i>
                                        Đơn hàng đã bị hủy
                                    </div>
                                <% } %>
                            </div>
                                  
                                        
                            <div class="order-products">
                                <h5 class="section-title">Sản phẩm trong đơn hàng</h5>
                                
                                <c:forEach var="orderItem" items="${orderItems}" varStatus="itemStatus">
                                    <c:set var="product" value="${products[itemStatus.index]}"/>
                                    <div class="product-item">
                                        <img src="${product.mainImage != null ? product.mainImage.image_url : 'img/default-product.jpg'}" 
                                             alt="${product.name}" class="product-image" 
                                             onerror="this.src='img/default-product.jpg'">
                                        
                                        <div class="product-info">
                                            <div class="product-name">${product.name}</div>
                                            <div class="product-details">
                                                <span><i class="fa fa-cubes"></i> SL: ${orderItem.quantity}</span>
                                                <span><i class="fa fa-tag"></i> Đơn giá: ₫<fmt:formatNumber value="${orderItem.price}" pattern="#,###"/></span>
                                            </div>
                                        </div>
                                        
                                        <div class="product-price">
                                            ₫<fmt:formatNumber value="${orderItem.quantity * orderItem.price}" pattern="#,###"/>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>

                            <div class="order-summary">
                                <div class="summary-row">
                                    <span><i class="fa fa-shopping-cart"></i> Tổng tiền hàng:</span>
                                    <span>₫<fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/></span>
                                </div>
                                <c:if test="${order.shipcod != null}">
                                    <div class="summary-row">
                                        <span><i class="fa fa-truck"></i> Phí vận chuyển:</span>
                                        <span>₫<fmt:formatNumber value="${order.shipcod}" pattern="#,###"/></span>
                                    </div>
                                </c:if>
                                <div class="summary-row summary-total">
                                    <span><i class="fa fa-calculator"></i> Tổng cộng:</span>
                                    <c:choose>
                                        <c:when test="${order.shipcod != null}">
                                            <span>₫<fmt:formatNumber value="${order.totalPrice + order.shipcod}" pattern="#,###"/></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span>₫<fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/></span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <!-- Cancel Order Button for Pending Orders -->
                            <c:if test="${order.status == 'Pending'}">
                                <div class="cancel-order-btn-wrapper">
                                    <form id="cancelOrderForm" action="orderDetail" method="post" style="display: inline-block;">
                                        <input type="hidden" name="orderId" value="${order.orderId}"/>
                                        <input type="hidden" name="action" value="cancelOrder"/>
                                        <button type="button" id="cancelOrderBtn" class="cancel-order-btn">
                                            <i class="fa fa-times"></i> Huỷ đơn hàng
                                        </button>
                                    </form>
                                </div>
                            </c:if>
                        </div>

                        
                    </c:if>
                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->

        <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script>
        $(document).ready(function() {
            $('#cancelOrderBtn').on('click', function(e) {
                e.preventDefault();
                Swal.fire({
                    title: 'Bạn có chắc muốn huỷ đơn hàng này?',
                    text: 'Hành động này không thể hoàn tác!',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    cancelButtonColor: '#3085d6',
                    confirmButtonText: 'Có, huỷ đơn hàng!',
                    cancelButtonText: 'Không'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $('#cancelOrderForm').submit();
                    }
                });
            });
        });
        </script>
    </body>
</html>