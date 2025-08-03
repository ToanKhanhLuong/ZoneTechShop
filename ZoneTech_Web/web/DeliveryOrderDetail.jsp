<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chi tiết đơn hàng</title>
        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>
        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">
        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>
        <style>
            .detail-container {
                max-width: 800px;
                margin: 30px auto;
                padding: 20px;
                background: #fff;
                border-radius: 10px;
                box-shadow: 0 2px 15px rgba(0,0,0,0.1);
            }
            .detail-header {
                border-bottom: 2px solid #f0f0f0;
                padding-bottom: 20px;
                margin-bottom: 20px;
            }
            .detail-title {
                color: #2c3e50;
                font-size: 24px;
                font-weight: 600;
                margin-bottom: 10px;
            }
            .detail-section {
                margin-bottom: 30px;
            }
            .detail-section h3 {
                color: #2c3e50;
                font-size: 18px;
                margin-bottom: 15px;
                padding-bottom: 10px;
                border-bottom: 1px solid #eee;
            }
            .info-item {
                display: flex;
                margin-bottom: 15px;
            }
            .info-label {
                width: 150px;
                color: #6c757d;
                font-weight: 500;
            }
            .info-value {
                flex: 1;
                color: #2c3e50;
            }
            .product-list {
                list-style: none;
                padding: 0;
            }
            .product-item {
                display: flex;
                justify-content: space-between;
                padding: 15px 0;
                border-bottom: 1px solid #eee;
                align-items: center;
            }
            .product-item:last-child {
                border-bottom: none;
            }
            .product-image {
                width: 80px;
                height: 80px;
                object-fit: cover;
                border-radius: 8px;
                margin-right: 16px;
                border: 1px solid #eee;
            }
            .product-image-placeholder {
                width: 80px;
                height: 80px;
                background: #f8f9fa;
                border: 1px solid #dee2e6;
                border-radius: 8px;
                margin-right: 16px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #6c757d;
                font-size: 12px;
                text-align: center;
            }
            .product-info {
                flex: 1;
            }
            .product-name {
                font-weight: 600;
                color: #2c3e50;
                margin-bottom: 5px;
            }
            .product-details {
                display: flex;
                gap: 20px;
                color: #6c757d;
                font-size: 0.9rem;
            }
            .product-total {
                font-weight: 600;
                color: #D10024;
                min-width: 200px;
                text-align: right;
            }
            .total-amount {
                text-align: right;
                font-size: 18px;
                font-weight: 600;
                color: #D10024;
                margin-top: 20px;
                padding-top: 20px;
                border-top: 2px solid #eee;
            }
            .btn-back {
                background: #D10024;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                text-decoration: none;
                display: inline-block;
                margin-top: 20px;
            }
            .btn-back:hover {
                background: #b3001f;
                color: white;
                text-decoration: none;
            }
            /* Status badges */
            .status-badge {
                display: inline-flex;
                align-items: center;
                padding: 4px 8px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 500;
            }
            .status-indicator {
                width: 8px;
                height: 8px;
                border-radius: 50%;
                margin-right: 6px;
            }
            .status-shipping {
                background-color: #ffc107;
            }
            .status-completed {
                background-color: #28a745;
            }
            .status-cancelled {
                background-color: #dc3545;
            }
        </style>
    </head>
    <body>
        <jsp:include page="HomePage/Header.jsp"/>

        <div class="container">
            <div class="detail-container">
                <div class="detail-header">
                    <h1 class="detail-title">Chi tiết đơn hàng #${deliveryOrder.orderId}</h1>
                    <span class="badge ${deliveryOrder.shippingStatus == 'Hoàn thành' ? 'bg-success' : 'bg-warning'}">
                        ${deliveryOrder.shippingStatus}
                    </span>
                </div>

                <div class="detail-section">
                    <h3>Thông tin khách hàng</h3>
                    <div class="info-item">
                        <div class="info-label">Tên khách hàng:</div>
                        <div class="info-value">${deliveryOrder.customerName}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Số điện thoại:</div>
                        <div class="info-value">${deliveryOrder.customerPhone}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Địa chỉ giao hàng:</div>
                        <div class="info-value">${deliveryOrder.deliveryAddress}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Địa chỉ (DeliveryOrder):</div>
                        <div class="info-value">${deliveryOrder.address}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Phường/Xã:</div>
                        <div class="info-value">${deliveryOrder.ward}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Quận/Huyện:</div>
                        <div class="info-value">${deliveryOrder.district}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Tỉnh/Thành phố:</div>
                        <div class="info-value">${deliveryOrder.province}</div>
                    </div>
                </div>

                <div class="detail-section">
                    <h3>Thông tin giao hàng</h3>
                    <div class="info-item">
                        <div class="info-label">Ngày giao hàng:</div>
                        <div class="info-value">${deliveryOrder.shippingDate}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Ngày dự kiến:</div>
                        <div class="info-value">${deliveryOrder.estimatedDeliveryDate}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Mã theo dõi:</div>
                        <div class="info-value">${deliveryOrder.trackingNumber}</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Trạng thái:</div>
                        <div class="info-value">
                            <span class="status-badge">
                                <c:choose>
                                    <c:when test="${deliveryOrder.shippingStatus eq 'shipping' || deliveryOrder.shippingStatus eq 'Đang giao'}">
                                        <span class="status-indicator status-shipping"></span>Đang giao
                                    </c:when>
                                    <c:when test="${deliveryOrder.shippingStatus eq 'completed' || deliveryOrder.shippingStatus eq 'Hoàn thành' || deliveryOrder.shippingStatus eq 'UserConfirmed'}">
                                        <span class="status-indicator status-completed"></span>Hoàn thành
                                    </c:when>
                                    <c:when test="${deliveryOrder.shippingStatus eq 'cancelled' || deliveryOrder.shippingStatus eq 'Đã hủy'}">
                                        <span class="status-indicator status-cancelled"></span>Đã hủy
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-indicator"></span>${deliveryOrder.shippingStatus}
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                    
                    <!-- Hiển thị ảnh xác nhận giao hàng nếu đã hoàn thành -->
                    <c:if test="${deliveryOrder.shippingStatus eq 'UserConfirmed' && not empty deliveryOrder.deliveryImage}">
                        <div class="info-item">
                            <div class="info-label">Ảnh xác nhận:</div>
                            <div class="info-value">
                                <img src="${deliveryOrder.deliveryImage}" alt="Ảnh xác nhận giao hàng" 
                                     style="max-width: 300px; max-height: 200px; border: 1px solid #ddd; border-radius: 5px; cursor: pointer;" 
                                     onclick="openImageModal('${deliveryOrder.deliveryImage}')">
                                <br><small class="text-muted">Click để xem ảnh full size</small>
                            </div>
                        </div>
                    </c:if>
                </div>

                <div class="detail-section">
                    <h3>Chi tiết sản phẩm</h3>
                    <ul class="product-list">
                        <c:forEach items="${orderItems}" var="item">
                            <li class="product-item">
                                <c:choose>
                                    <c:when test="${not empty item.imageUrl}">
                                        <img src="${item.imageUrl}" alt="Ảnh sản phẩm" class="product-image">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="product-image-placeholder">
                                            <div>Không có ảnh</div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <div class="product-info">
                                    <div class="product-name">${item.productName}</div>
                                    <div class="product-details">
                                        <span>Thể loại: ${item.categoryName}</span>
                                        <c:if test="${not empty item.variantSpec}">
                                            <span style="margin-left:10px;">Phân loại: ${item.variantSpec}</span>
                                        </c:if>
                                        <span style="margin-left:10px;">Số lượng: ${item.orderItem.quantity}</span>
                                    </div>
                                    <div class="product-details">
                                        <span>Đơn giá: 
                                            <fmt:formatNumber value="${item.orderItem.price}" type="number" groupingUsed="true"/> VNĐ
                                        </span>
                                    </div>
                                </div>
                                <div class="product-total">
                                    Thành tiền: 
                                    <fmt:formatNumber value="${item.orderItem.price * item.orderItem.quantity}" type="number" groupingUsed="true"/> VNĐ
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                    <div class="total-amount">
                        <div>Phí vận chuyển: <fmt:formatNumber value="36500" type="number" groupingUsed="true"/> VNĐ</div>
                        <div>Tổng tiền hàng: <fmt:formatNumber value="${totalAmount}" type="number" groupingUsed="true"/> VNĐ</div>
                        <div style="font-weight: bold; color: #D10024; font-size: 20px;">Tổng cộng: <fmt:formatNumber value="${totalAmount + 36500}" type="number" groupingUsed="true"/> VNĐ</div>
                    </div>
                </div>

                <a href="shipper-console" class="btn-back">
                    <i class="fa fa-arrow-left"></i> Quay lại
                </a>
            </div>
        </div>

        <jsp:include page="HomePage/Footer.jsp"/>

        <!-- Modal xem ảnh full size -->
        <div class="modal fade" id="imageModal" tabindex="-1" role="dialog" aria-labelledby="imageModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="imageModalLabel">Ảnh Xác Nhận Giao Hàng</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body text-center">
                        <img id="modalImage" src="" alt="Ảnh xác nhận giao hàng" style="max-width: 100%; max-height: 500px;">
                    </div>
                </div>
            </div>
        </div>

        <!-- jQuery Plugins -->
        <script type="text/javascript" src="js/jquery.min.js"></script>
        <script type="text/javascript" src="js/bootstrap.min.js"></script>
        <script type="text/javascript" src="js/main.js"></script>
        
        <script>
            function openImageModal(imageSrc) {
                document.getElementById('modalImage').src = imageSrc;
                $('#imageModal').modal('show');
            }
        </script>
    </body>
</html> 