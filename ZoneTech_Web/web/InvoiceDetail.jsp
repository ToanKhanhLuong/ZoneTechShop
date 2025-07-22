<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết hoá đơn</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <link rel="stylesheet" href="css/bootstrap.min.css"/>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">

        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
    <style>
        
        body {
            background: #f5f5f5;
            min-height: 100vh;
        }
        
        .invoice-container {
            max-width: 700px;
            margin: 60px auto 60px auto;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.12);
            padding: 32px 40px;
            position: relative;
            z-index: 1;
        }
        
        .invoice-header {
            background: #15161d;
            color: white;
            padding: 40px;
            text-align: center;
            position: relative;
        }
        
        .invoice-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            pointer-events: none;
        }
        
        .invoice-title {
            font-size: 2rem;
            font-weight: 700;
            color: #fff;
            background: #15161d;
            border-radius: 10px;
            padding: 18px 0;
            margin-bottom: 24px;
            text-align: center;
        }
        
        .invoice-subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
            position: relative;
            z-index: 1;
        }
        
        .invoice-body {
            padding: 40px;
        }
        
        .invoice-info {
            margin-bottom: 24px;
        }
        
        .invoice-info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .info-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .info-icon {
            width: 40px;
            height: 40px;
            background: #15161d;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
            font-size: 14px;
        }
        
        .info-content {
            flex: 1;
        }
        
        .info-label {
            font-weight: 600;
            color: #2c3e50;
            font-size: 0.9rem;
            margin-bottom: 2px;
        }
        
        .info-value {
            color: #34495e;
            font-size: 1rem;
        }
        
        .status-paid { 
            color: #388e3c; 
            font-weight: bold;
            background: #d5f4e6;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
        
        .status-pending { 
            color: #f39c12; 
            font-weight: bold;
            background: #fef9e7;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
        
        .status-cancelled { 
            color: #e74c3c; 
            font-weight: bold;
            background: #fadbd8;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
        
        .custom-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            border: none;
        }
        
        .custom-table thead {
            background: #15161d;
            color: white;
        }
        
        .custom-table th {
            border: none;
            padding: 20px 15px;
            font-weight: 600;
            text-align: center;
            position: relative;
        }
        
        .custom-table td {
            border: none;
            padding: 18px 15px;
            text-align: center;
            border-bottom: 1px solid #f1f3f4;
        }
        
        .custom-table tbody tr:hover {
            background: #15161d;
            transform: translateY(-1px);
            transition: all 0.3s ease;
        }
        
        .custom-table tbody tr:last-child td {
            border-bottom: none;
        }
        
        .total-row {
            background: #ccc;
            font-weight: 700;
            font-size: 1.1rem;
        }
        
        .total-amount {
            color: #e74c3c;
            font-size: 1.3rem;
            font-weight: 700;
        }
        
        .action-buttons {
            text-align: center;
            margin-top: 30px;
        }
        
        .btn-custom {
            background: #15161d;
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            border: none;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
            color: white;
            text-decoration: none;
        }
        
        .invoice-footer {
            background: #f8f9fa;
            padding: 20px 40px;
            text-align: center;
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .invoice-info-grid {
                grid-template-columns: 1fr;
            }
            
            .invoice-container {
                margin: 20px;
                max-width: none;
            }
            
            .invoice-header, .invoice-body {
                padding: 20px;
            }
            
            .custom-table {
                font-size: 0.9rem;
            }
            
            .custom-table th, .custom-table td {
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>
<jsp:include page="HomePage/Header.jsp"/>

<div class="invoice-container">
    <div class="invoice-header">
        <div class="invoice-title">
            <i class="fas fa-file-invoice-dollar"></i>
            HÓA ĐƠN THANH TOÁN
        </div>
        <div class="invoice-subtitle">Chi tiết giao dịch và thông tin đơn hàng</div>
    </div>
    
    <div class="invoice-body">
        <div class="invoice-info">
            <div class="invoice-info-grid">
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-hashtag"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Mã hoá đơn</div>
                        <div class="info-value">${invoice.invoiceId}</div>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Mã đơn hàng</div>
                        <div class="info-value">${invoice.orderId}</div>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-user"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Người lập</div>
                        <div class="info-value">${invoice.userName} (ID: ${invoice.userId})</div>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-calendar-alt"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Ngày lập</div>
                        <div class="info-value"><fmt:formatDate value="${invoice.invoiceDate}" pattern="dd/MM/yyyy HH:mm"/></div>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-credit-card"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Phương thức thanh toán</div>
                        <div class="info-value">${invoice.paymentMethodName}</div>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-info-circle"></i>
                    </div>
                    <div class="info-content">
                        <div class="info-label">Trạng thái</div>
                        <div class="info-value">
                            <span class="status-${invoice.status.toLowerCase()}">${invoice.status}</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <table class="table custom-table">
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Tên sản phẩm</th>
                    <th>Số lượng</th>
                    <th>Đơn giá</th>
                    <th>Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${orderItems}" varStatus="loop">
                    <tr>
                        <td>${loop.index + 1}</td>
                        <td style="text-align: left; font-weight: 500;">${item.productName}</td>
                        <td>${item.quantity}</td>
                        <td><fmt:formatNumber value="${item.price}" pattern="#,###"/> đ</td>
                        <td><fmt:formatNumber value="${item.price * item.quantity}" pattern="#,###"/> đ</td>
                    </tr>
                </c:forEach>
            </tbody>
            <tfoot>
                <tr class="total-row">
                    <td colspan="4" style="text-align: right; font-weight: 700;">Tổng cộng:</td>
                    <td class="total-amount"><fmt:formatNumber value="${invoice.totalAmount}" pattern="#,###"/> đ</td>
                </tr>
            </tfoot>
        </table>
        
        <div class="text-right mt-4 d-flex justify-content-end" style="gap: 16px;">
            <a href="orderView" class="btn btn-outline-primary">
                <i class="fa fa-arrow-left"></i> Quay lại danh sách đơn hàng
            </a>
            <a href="#" class="btn btn-custom">
                <i class="fa fa-file-pdf-o"></i> Xuất hoá đơn
            </a>
        </div>
    </div>
    
    <div class="invoice-footer">
        <p><i class="fas fa-shield-alt"></i> Hóa đơn này được tạo tự động bởi hệ thống</p>
    </div>
</div>

<jsp:include page="HomePage/Footer.jsp"/>
</body>
</html>