<%-- 
    Document   : OrderView
    Created on : Jul 3, 2025, 11:11:27 AM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    dao.FeedbackDAO feedbackDAO = new dao.FeedbackDAO();
    entity.account acc = (entity.account) session.getAttribute("acc");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Views</title>
    </head>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Bootstrap -->
    <link rel="stylesheet" href="css/bootstrap.min.css"/>
    <!--        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>-->

    <!-- Other Styles -->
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

        <style>
            .order-wrapper {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                padding: 40px 0;
                position: relative;
            }

            .order-wrapper::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="20" cy="80" r="0.5" fill="white" opacity="0.1"/><circle cx="80" cy="30" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
                pointer-events: none;
            }

            .order-container {
                max-width: 1200px;
                margin: 0 auto;
                position: relative;
                z-index: 1;
                background: rgba(255, 255, 255, 0.95);
                border-radius: 24px;
                overflow: hidden;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                animation: slideUp 0.8s ease-out;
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

            .order-title {
                padding: 30px;
                font-size: 28px;
                font-weight: 700;
                color: #2d3436;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                position: relative;
                text-align: center;
            }

            .order-title::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 60px;
                height: 3px;
                background: linear-gradient(135deg, #667eea, #764ba2);
                border-radius: 2px;
            }

            .order-tabs {
                display: flex;
                background: rgba(248, 249, 250, 0.8);
                border-bottom: 1px solid rgba(224, 224, 224, 0.3);
                backdrop-filter: blur(10px);
                overflow-x: auto;
                scrollbar-width: none;
                -ms-overflow-style: none;
            }

            .order-tabs::-webkit-scrollbar {
                display: none;
            }

            .order-tab {
                flex: 1;
                min-width: 140px;
                padding: 18px 20px;
                text-align: center;
                cursor: pointer;
                border-bottom: 3px solid transparent;
                transition: all 0.3s ease;
                font-size: 14px;
                color: #636e72;
                font-weight: 500;
                position: relative;
                background: transparent;
                user-select: none;
            }

            .order-tab::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: linear-gradient(135deg, #667eea, #764ba2);
                opacity: 0;
                transition: opacity 0.3s ease;
            }

            .order-tab.active {
                color: white;
                font-weight: 600;
                border-bottom-color: #667eea;
                background: linear-gradient(135deg, #667eea, #764ba2);
            }

            .order-tab.active::before {
                opacity: 1;
            }

            .order-tab:hover:not(.active) {
                background: rgba(102, 126, 234, 0.1);
                color: #667eea;
                transform: translateY(-2px);
            }

            .order-tab span {
                position: relative;
                z-index: 1;
            }

            .order-content {
                padding: 30px;
                background: rgba(248, 249, 250, 0.5);
                min-height: 400px;
            }

            .order-item {
                background: rgba(255, 255, 255, 0.9);
                border-radius: 16px;
                margin-bottom: 20px;
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
                overflow: hidden;
                transition: all 0.3s ease;
                border: 1px solid rgba(255, 255, 255, 0.3);
                backdrop-filter: blur(10px);
                position: relative;
            }

            .order-item::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
                transition: left 0.5s ease;
            }

            .order-item:hover {
                transform: translateY(-5px);
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
            }

            .order-item:hover::before {
                left: 100%;
            }

            .order-header {
                padding: 20px 25px;
                background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
                border-bottom: 1px solid rgba(224, 224, 224, 0.3);
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .order-store-info {
                display: flex;
                align-items: center;
                gap: 12px;
                flex: 1;
            }

            .order-store-icon {
                width: 32px;
                height: 32px;
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
                border: 2px solid rgba(102, 126, 234, 0.2);
                box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
            }

            .store-logo {
                width: 100%;
                height: 100%;
                object-fit: cover;
                border-radius: 6px;
                transition: transform 0.3s ease;
            }

            .order-store-icon:hover .store-logo {
                transform: scale(1.1);
            }

            .order-store-name {
                font-weight: 600;
                color: #2d3436;
                font-size: 16px;
            }

            .order-code {
                color: #636e72;
                font-size: 14px;
                margin-left: 15px;
                padding: 4px 8px;
                background: rgba(255, 255, 255, 0.7);
                border-radius: 12px;
                font-weight: 500;
            }

            .order-status {
                font-size: 14px;
                font-weight: 600;
                padding: 8px 16px;
                border-radius: 20px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                position: relative;
                overflow: hidden;
            }

            .order-status::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
                transition: left 0.5s ease;
            }

            .order-status:hover::before {
                left: 100%;
            }

            .status-pending {
                background: linear-gradient(135deg, #ffeaa7, #fdcb6e);
                color: #2d3436;
            }
            .status-confirmed {
                background: linear-gradient(135deg, #74b9ff, #0984e3);
                color: white;
            }
            .status-shipping {
                background: linear-gradient(135deg, #fd79a8, #e84393);
                color: white;
            }
            .status-completed {
                background: linear-gradient(135deg, #00b894, #00a085);
                color: white;
            }
            .status-cancelled {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
            }

            .order-body {
                padding: 25px;
            }

            .order-info {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
            }

            .order-date {
                color: #636e72;
                font-size: 14px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .order-total {
                text-align: right;
            }

            .order-total-label {
                color: #636e72;
                font-size: 14px;
                margin-bottom: 5px;
            }

            .order-total-amount {
                font-size: 20px;
                font-weight: 700;
                background: linear-gradient(135deg, #667eea, #764ba2);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .order-products {
                margin: 20px 0;
                padding: 20px;
                background: rgba(248, 249, 250, 0.7);
                border-radius: 12px;
                border: 1px solid rgba(224, 224, 224, 0.3);
            }

            .order-products h6 {
                margin-bottom: 15px;
                color: #2d3436;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .product-item {
                display: flex;
                align-items: center;
                margin-bottom: 12px;
                padding: 15px;
                background: rgba(255, 255, 255, 0.8);
                border-radius: 10px;
                transition: all 0.3s ease;
                border: 1px solid rgba(255, 255, 255, 0.5);
                gap: 15px;
            }

            .product-item:hover {
                background: rgba(255, 255, 255, 1);
                transform: translateX(5px);
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }

            .product-item:last-child {
                margin-bottom: 0;
            }

            .product-name {
                font-weight: 600;
                color: #2d3436;
                margin-bottom: 5px;
            }

            .product-details {
                color: #636e72;
                font-size: 14px;
            }

            .product-image-container {
                flex-shrink: 0;
            }

            .product-thumbnail {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 8px;
                border: 2px solid rgba(102, 126, 234, 0.2);
                transition: all 0.3s ease;
            }

            .product-item:hover .product-thumbnail {
                border-color: #667eea;
                transform: scale(1.05);
            }

            .product-link {
                color: #2d3436;
                text-decoration: none;
                transition: color 0.3s ease;
            }

            .product-link:hover {
                color: #667eea;
                text-decoration: none;
            }

            .product-price {
                color: #667eea;
                font-weight: 600;
            }

            .order-actions {
                display: flex;
                gap: 12px;
                justify-content: flex-end;
            }

            .order-btn {
                padding: 12px 24px;
                border: 1px solid rgba(102, 126, 234, 0.3);
                border-radius: 25px;
                background: rgba(255, 255, 255, 0.9);
                color: #667eea;
                font-size: 14px;
                cursor: pointer;
                text-decoration: none;
                transition: all 0.3s ease;
                font-weight: 500;
                position: relative;
                overflow: hidden;
            }

            .order-btn::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
                transition: left 0.5s ease;
            }

            .order-btn:hover {
                background: rgba(102, 126, 234, 0.1);
                border-color: #667eea;
                color: #667eea;
                text-decoration: none;
                transform: translateY(-2px);
                box-shadow: 0 4px 15px rgba(102, 126, 234, 0.2);
            }

            .order-btn:hover::before {
                left: 100%;
            }

            .order-btn-primary {
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: white;
                border-color: transparent;
            }

            .order-btn-primary:hover {
                background: linear-gradient(135deg, #5a6fd8, #6a4190);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
            }

            .order-btn-cancel {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
                border-color: transparent;
            }

            .order-btn-cancel:hover {
                background: linear-gradient(135deg, #e74c3c, #c0392b);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(231, 76, 59, 0.3);
            }

            .order-btn-invoice {
                background: linear-gradient(135deg, #4CAF50, #45a049); /* A green color for invoice */
                color: white;
                border-color: transparent;
            }

            .order-btn-invoice:hover {
                background: linear-gradient(135deg, #388e3c, #347530);
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
            }

            .order-cancellation-reason {
                margin-top: 15px;
                padding: 15px;
                background: linear-gradient(135deg, rgba(255, 193, 7, 0.1), rgba(255, 193, 7, 0.05));
                border-radius: 12px;
                border-left: 4px solid #ffc107;
                box-shadow: 0 2px 8px rgba(255, 193, 7, 0.2);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
            }

            .order-cancellation-reason::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 193, 7, 0.1), transparent);
                transition: left 0.5s ease;
            }

            .order-cancellation-reason:hover::before {
                left: 100%;
            }

            .order-cancellation-reason:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 15px rgba(255, 193, 7, 0.3);
            }

            .empty-state {
                text-align: center;
                padding: 80px 20px;
                color: #636e72;
            }

            .empty-state i {
                font-size: 64px;
                color: #ddd;
                margin-bottom: 20px;
            }

            .empty-state h4 {
                color: #2d3436;
                margin-bottom: 15px;
                font-weight: 600;
            }

            .empty-state p {
                margin-bottom: 25px;
                font-size: 16px;
            }

            .empty-state .btn {
                background: linear-gradient(135deg, #667eea, #764ba2);
                border: none;
                padding: 12px 30px;
                border-radius: 25px;
                font-weight: 600;
                transition: all 0.3s ease;
            }

            .empty-state .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
            }

            .alert {
                border-radius: 12px;
                border: none;
                padding: 20px;
                margin-bottom: 25px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            }

            .alert-danger {
                background: linear-gradient(135deg, #ff7675, #d63031);
                color: white;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .order-wrapper {
                    padding: 20px 0;
                }

                .order-container {
                    margin: 0 10px;
                }

                .order-tabs {
                    flex-wrap: nowrap;
                    overflow-x: auto;
                }

                .order-tab {
                    min-width: 120px;
                    font-size: 12px;
                    padding: 15px 15px;
                }

                .order-info {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 15px;
                }

                .order-total {
                    text-align: left;
                }

                .order-actions {
                    width: 100%;
                    justify-content: space-between;
                }

                .order-btn {
                    flex: 1;
                    text-align: center;
                }

                .order-header {
                    flex-direction: column;
                    gap: 15px;
                    align-items: flex-start;
                }

                .order-store-info {
                    width: 100%;
                }

                .product-item {
                    flex-direction: column;
                    text-align: center;
                    gap: 10px;
                }

                .product-thumbnail {
                    width: 80px;
                    height: 80px;
                    margin-bottom: 10px;
                }
            }
        </style>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <div class="order-wrapper">
            <div class="container">
                <div class="order-container">
                    <div class="order-title">Đơn mua của bạn</div>

                    <div class="order-tabs">
                        <div class="order-tab active" data-tab="all">
                            <span>Tất cả (${statusCounts.all})</span>
                        </div>
                        <div class="order-tab" data-tab="waiting">
                            <span>Chờ xác nhận (${statusCounts.waiting})</span>
                        </div>
                        <div class="order-tab" data-tab="confirmed">
                            <span>Đã xác nhận (${statusCounts.confirmed})</span>
                        </div>
                        <div class="order-tab" data-tab="shipping">
                            <span>Đang giao (${statusCounts.shipping})</span>
                        </div>
                        <div class="order-tab" data-tab="user-confirm">
                            <span>Xác nhận lấy hàng (${statusCounts.userconfirmed != null ? statusCounts.userconfirmed : 0})</span>
                        </div>
                        <div class="order-tab" data-tab="completed">
                            <span>Hoàn thành (${statusCounts.completed})</span>
                        </div>
                        <div class="order-tab" data-tab="cancelled">
                            <span>Đã hủy (${statusCounts.cancelled})</span>
                        </div>
                    </div>

                    <div class="order-content">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <i class="fa fa-exclamation-triangle"></i> ${error}
                            </div>
                        </c:if>

                        <c:choose>
                            <c:when test="${empty orders}">
                                <div class="empty-state">
                                    <i class="fa fa-shopping-cart"></i>
                                    <h4>Bạn chưa có đơn hàng nào</h4>
                                    <p>Hãy mua sắm để có đơn hàng đầu tiên!</p>
                                    <a href="HomePage.jsp" class="btn btn-primary">
                                        <i class="fa fa-shopping-bag"></i> Mua sắm ngay
                                    </a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="order" items="${orders}">
                                    <div class="order-item" data-status="${order.status.toLowerCase()}">
                                        <div class="order-header">
                                            <div class="order-store-info">
                                                <div class="order-store-icon">
                                                    <img src="img/logoWebsite.jpg" alt="ZoneTech Logo" class="store-logo">
                                                </div>
                                                <span class="order-store-name">ZoneTech_Web</span>
                                                <span class="order-code">Mã đơn: #${order.orderId}</span>
                                            </div>
                                            <div class="order-status status-${order.status.toLowerCase()}">
                                                <c:choose>
                                                    <c:when test="${order.status == 'Pending'}">Chờ xác nhận</c:when>
                                                    <c:when test="${order.status == 'Confirmed'}">Đã xác nhận</c:when>
                                                    <c:when test="${order.status == 'Shipping'}">Đang giao</c:when>
                                                    <c:when test="${order.status == 'Delivered'}">Hoàn thành</c:when>
                                                    <c:when test="${order.status == 'Cancelled'}">Đã hủy</c:when>
                                                    <c:when test="${order.status == 'UserConfirmed'}">Xác nhận lấy hàng</c:when>
                                                    <c:otherwise>${order.status}</c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                        <div class="order-body">
                                            <div class="order-info">
                                                <div class="order-date">
                                                    <i class="fa fa-calendar"></i>
                                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/>
                                                </div>
                                                <div class="order-total">
                                                    <div class="order-total-label">Thành tiền (đã gồm phí ship):</div>
                                                    <div class="order-total-amount">₫<fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/></div>
                                                </div>
                                            </div>

                                            <!-- Hiển thị danh sách sản phẩm trong đơn hàng -->
                                            <c:if test="${not empty orderItemsMap[order.orderId]}">
                                                <div class="order-products">
                                                    <h6>
                                                        <i class="fa fa-box"></i>
                                                        Sản phẩm trong đơn hàng:
                                                    </h6>
                                                    <c:forEach var="orderItem" items="${orderItemsMap[order.orderId]}" varStatus="itemStatus">
                                                        <c:set var="product" value="${orderProductsMap[order.orderId][itemStatus.index]}"/>
                                                        <div class="product-item">
                                                            <div class="product-image-container">
                                                                <img src="${product.mainImage != null ? product.mainImage.image_url : 'img/default-product.jpg'}" 
                                                                     alt="${product.name}" class="product-thumbnail" 
                                                                     onerror="this.src='img/default-product.jpg'">
                                                            </div>
                                                            <div style="flex: 1;">
                                                                <div class="product-name">
                                                                    <a href="DetailProductControl?product_id=${product.product_id}" class="product-link">
                                                                        ${product.name}
                                                                    </a>
                                                                </div>
                                                                <div class="product-details">
                                                                    <i class="fa fa-cubes"></i> Số lượng: ${orderItem.quantity} x ₫<fmt:formatNumber value="${orderItem.price}" pattern="#,###"/>
                                                                </div>
                                                            </div>
                                                            <div class="product-price">
                                                                ₫<fmt:formatNumber value="${orderItem.quantity * orderItem.price}" pattern="#,###"/>
                                                            </div>
                                                            <c:if test="${order.status == 'Completed' || order.status == 'Delivered'}">
                                                                <c:choose>
                                                                    <c:when test="${feedbacksByProductId[product.product_id] == null}">
                                                                        <form action="OrderFeedbackServlet" method="get" style="display:inline-block; margin-left: 12px;">
                                                                            <input type="hidden" name="order_id" value="${order.orderId}"/>
                                                                            <button type="submit" class="btn btn-warning btn-sm">
                                                                                <i class="fa fa-star"></i> Đánh giá
                                                                            </button>
                                                                        </form>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <form action="OrderFeedbackServlet" method="get" style="display:inline-block; margin-left: 12px;">
                                                                            <input type="hidden" name="order_id" value="${order.orderId}"/>
                                                                            <input type="hidden" name="product_id" value="${product.product_id}"/>
                                                                            <button type="submit" class="btn btn-info btn-sm">
                                                                                <i class="fa fa-edit"></i> Sửa đánh giá
                                                                            </button>
                                                                        </form>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </c:if>
                                                        </div>
                                                    </c:forEach>
                                                </div>
                                            </c:if>

                                            <!-- Hiển thị lý do hủy cho đơn hàng đã hủy -->
                                            <c:if test="${(order.status == 'Cancelled' || order.status == 'Canceled') && deliveryOrdersMap[order.orderId] != null && deliveryOrdersMap[order.orderId].deliveryTitle != null}">
                                                <div class="order-cancellation-reason">
                                                    <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 8px;">
                                                        <i class="fa fa-exclamation-triangle" style="color: #ffc107;"></i>
                                                        <strong style="color: #856404;">Lý do hủy đơn hàng:</strong>
                                                    </div>
                                                    <div style="color: #856404; font-size: 14px; line-height: 1.4;">
                                                        ${deliveryOrdersMap[order.orderId].deliveryTitle}
                                                    </div>
                                                </div>
                                            </c:if>
                                            
                                            <div class="order-actions">
                                                <a href="orderDetail?orderId=${order.orderId}" class="order-btn">
                                                    <i class="fa fa-eye"></i> Xem chi tiết
                                                </a>
                                                <a href="invoiceDetail?orderId=${order.orderId}" class="order-btn order-btn-invoice" style="margin-left: 8px;">
                                                    <i class="fa fa-file-text-o"></i> Xem hoá đơn
                                                </a>
                                                <c:if test="${order.status == 'Pending'}">
                                                    <form action="orderDetail" method="post" class="cancel-order-inline-form" style="display:inline-block; margin-left: 8px;">
                                                        <input type="hidden" name="orderId" value="${order.orderId}"/>
                                                        <input type="hidden" name="action" value="cancelOrder"/>
                                                        <button type="button" class="order-btn order-btn-cancel" onclick="confirmCancelOrder(this)">
                                                            <i class="fa fa-times"></i> Huỷ
                                                        </button>
                                                    </form>
                                                </c:if>
                                                <c:if test="${order.status == 'UserConfirmed'}">
                                                    <form action="orderDetail" method="post" class="confirm-received-form" style="display:inline-block; margin-left: 8px;">
                                                        <input type="hidden" name="orderId" value="${order.orderId}"/>
                                                        <input type="hidden" name="action" value="confirmReceived"/>
                                                        <button type="button" class="order-btn order-btn-primary btn-confirm-received" onclick="confirmAcceptOrderByUser(this)">
                                                            <i class="fa fa-check"></i> Tôi đã nhận hàng
                                                        </button>
                                                    </form>
                                                </c:if>
                                                <form action="CartControl" method="post" class="repeat-order-inline-form" style="display:inline-block; margin-left: 8px;">
                                                    <input type="hidden" name="action" value="repeatOrder"/>
                                                    <input type="hidden" name="orderId" value="${order.orderId}"/>
                                                    <button type="button" class="order-btn order-btn-primary" onclick="confirmRepeatOrder(this)">
                                                        <i class="fa fa-refresh"></i> Mua lại
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- JavaScript cho tabs -->
        <script>
            // Tab switching functionality
            document.querySelectorAll('.order-tab').forEach(tab => {
                tab.addEventListener('click', function () {
                    // Remove active class from all tabs
                    document.querySelectorAll('.order-tab').forEach(t => t.classList.remove('active'));

                    // Add active class to clicked tab
                    this.classList.add('active');

                    // Filter orders based on selected tab
                    const tabType = this.getAttribute('data-tab');
                    filterOrders(tabType);

                    // Add smooth transition animation
                    const content = document.querySelector('.order-content');
                    content.style.opacity = '0.3';
                    content.style.transform = 'translateY(10px)';

                    setTimeout(() => {
                        content.style.opacity = '1';
                        content.style.transform = 'translateY(0)';
                    }, 200);
                });
            });

            // Filter orders function
            function filterOrders(status) {
                const orderItems = document.querySelectorAll('.order-item');
                console.log('Filtering by status:', status);

                orderItems.forEach((item, index) => {
                    const itemStatus = item.getAttribute('data-status');
                    console.log('Item status:', itemStatus, 'Looking for:', status);

                    let shouldShow = false;

                    if (status === 'all') {
                        shouldShow = true;
                    } else if (status === 'waiting' && (itemStatus === 'pending' || itemStatus.includes('waiting'))) {
                        shouldShow = true;
                    } else if (status === 'confirmed' && itemStatus.includes('confirmed')) {
                        shouldShow = true;
                    } else if (status === 'shipping' && (itemStatus.includes('shipping') || itemStatus.includes('delivering'))) {
                        shouldShow = true;
                    } else if (status === 'completed' && (itemStatus.includes('completed') || itemStatus.includes('delivered'))) {
                        shouldShow = true;
                    } else if (status === 'cancelled' && (itemStatus.includes('cancelled') || itemStatus.includes('canceled'))) {
                        shouldShow = true;
                    } else if (status === 'user-confirm' && itemStatus === 'userconfirmed') {
                        shouldShow = true;
                    }

                    if (shouldShow) {
                        item.style.display = 'block';
                        // Stagger animation for visible items
                        setTimeout(() => {
                            item.style.opacity = '1';
                            item.style.transform = 'translateY(0)';
                        }, index * 100);
                    } else {
                        item.style.display = 'none';
                    }
                });
            }

            // Button click effects
            document.querySelectorAll('.order-btn').forEach(btn => {
                btn.addEventListener('click', function (e) {
                    // Don't prevent default for actual links
                    if (this.getAttribute('href') && this.getAttribute('href') !== '#') {
                        // Add click animation
                        this.style.transform = 'translateY(-2px) scale(0.95)';
                        setTimeout(() => {
                            this.style.transform = 'translateY(-2px) scale(1)';
                        }, 150);
                        return;
                    }

                    e.preventDefault();
                    // Simple click animation for non-links
                    this.style.transform = 'scale(0.95)';
                    setTimeout(() => {
                        this.style.transform = 'scale(1)';
                    }, 150);
                });
            });

            // Initialize smooth transitions
            document.addEventListener('DOMContentLoaded', function () {
                const content = document.querySelector('.order-content');
                content.style.transition = 'opacity 0.3s ease, transform 0.3s ease';

                // Add staggered animation for initial load
                const orderItems = document.querySelectorAll('.order-item');
                orderItems.forEach((item, index) => {
                    item.style.opacity = '0';
                    item.style.transform = 'translateY(20px)';
                    setTimeout(() => {
                        item.style.transition = 'all 0.5s ease';
                        item.style.opacity = '1';
                        item.style.transform = 'translateY(0)';
                    }, index * 100);
                });
            });

            function confirmCancelOrder(btn) {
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
                        btn.closest('form').submit();
                    }
                });
            }

            function confirmAcceptOrderByUser(btn) {
                Swal.fire({
                    title: 'Xác nhận đã nhận được đơn hàng?',
                    text: 'Hành động này không thể hoàn tác!',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    cancelButtonColor: '#3085d6',
                    confirmButtonText: 'Có, nhận đơn hàng!',
                    cancelButtonText: 'Không'
                }).then((result) => {
                    if (result.isConfirmed) {
                        btn.closest('form').submit();
                    }
                });
            }

            function confirmRepeatOrder(btn) {
                Swal.fire({
                    title: 'Bạn có muốn mua lại đơn hàng này?',
                    text: 'Tất cả sản phẩm trong đơn sẽ được thêm vào giỏ hàng.',
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Mua lại',
                    cancelButtonText: 'Không'
                }).then((result) => {
                    if (result.isConfirmed) {
                        btn.closest('form').submit();
                    }
                });
            }
        </script>
        <script>
            $(document).on('click', '.btn-confirm-received', function (e) {
                e.preventDefault();
                const form = $(this).closest('form');
                Swal.fire({
                    title: 'Xác nhận đã nhận hàng?',
                    text: 'Bạn chắc chắn đã nhận được đơn hàng này chứ?',
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Đã nhận hàng',
                    cancelButtonText: 'Chưa'
                }).then((result) => {
                    if (result.isConfirmed) {
                        form.submit();
                    }
                });
            });
        </script>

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
    </body>
</html>