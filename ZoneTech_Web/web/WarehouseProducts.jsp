<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sản phẩm trong kho</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background: #f8fafc; }
        .main-content { padding: 32px; margin-left: 280px; }
        .page-header { display: flex; align-items: center; gap: 16px; margin-bottom: 32px; }
        .table { background: #fff; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }
        .table th { background: #D10024; color: #fff; }
        .back-link { margin-bottom: 24px; display: inline-block; }
        .back-link a { color: #D10024; text-decoration: none; font-weight: 500; }
        .back-link a:hover { text-decoration: underline; }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 280px;
            background: linear-gradient(180deg, var(--secondary-color, #0f172a) 0%, var(--secondary-light, #1e293b) 100%);
            padding: 0;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
            z-index: 1000;
            overflow-y: auto;
        }
        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            background: rgba(0, 0, 0, 0.2);
        }
        .sidebar-header h3 {
            color: #fff;
            font-size: 1.25rem;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .sidebar-header .header-icon {
            width: 32px;
            height: 32px;
            background: #D10024;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }
        .sidebar-nav {
            padding: 20px 0;
        }
        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            padding: 12px 20px;
            margin: 2px 16px;
            border-radius: 8px;
            transition: all 0.2s ease;
            font-weight: 500;
            position: relative;
        }
        .sidebar-nav a:hover {
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            transform: translateX(4px);
        }
        .sidebar-nav a.active {
            background: #D10024;
            color: #fff;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
        }
        .sidebar-nav a i {
            width: 20px;
            font-size: 16px;
            text-align: center;
        }
        @media (max-width: 900px) {
            .main-content {
                margin-left: 0;
                padding: 16px 4px;
            }
            .sidebar {
                width: 100%;
                position: static;
                height: auto;
            }
        }
        .table th, .table td { text-align: center; vertical-align: middle; }
        .table th { font-size: 1.1rem; }
        .table td { font-size: 1rem; }
        .table tbody tr:hover { background: #ffe5e9; }
        .table-bordered { border-radius: 12px; overflow: hidden; }
        .table thead th { border-top: none; }
        .table { margin-bottom: 32px; }
    </style>
</head>
<body>
    <div class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <h3>
                <div class="header-icon">
                    <i class="fas fa-microchip"></i>
                </div>
                Quản lý sản phẩm
            </h3>
        </div>
        <nav class="sidebar-nav">
            <a href="add-product"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
            <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
            <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
            <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
            <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
            <a href="warehouse-management"><i class="fas fa-warehouse"></i> Quản lý kho</a>
            <a href="ManagerImportBillServlet"><i class="fas fa-file-invoice"></i> Nhập bill</a>
            <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
            <a href="inventory"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
            <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
        </nav>
    </div>
    <div class="main-content">
        <div class="back-link"><a href="warehouse-management"><i class="fa fa-arrow-left"></i> Quay lại quản lý kho</a></div>
        <div class="page-header">
            <h2><i class="fas fa-warehouse me-2"></i>Sản phẩm trong kho: <span style="color:#D10024">${warehouse.name}</span></h2>
        </div>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên sản phẩm</th>
                    <th>Mô tả</th>
                    <th>Giá</th>
                    <th>Số lượng</th>
                    <th>Xuất xứ</th>
                    <th>Ngày nhập kho</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty productWarehouses}">
                        <c:forEach var="pw" items="${productWarehouses}">
                            <tr>
                                <td>${pw.product.product_id}</td>
                                <td>${pw.product.name}</td>
                                <td>${pw.product.description}</td>
                                <td><fmt:formatNumber value="${pw.product.price}" type="number" groupingUsed="true"/> ₫</td>
                                <td><b>${pw.quantity}</b></td>
                                <td>${pw.product.origin}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty pw.importDate}">
                                            <fmt:formatDate value="${pw.importDate}" pattern="dd/MM/yyyy"/>
                                        </c:when>
                                        <c:otherwise>-</c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr><td colspan="6">Không có sản phẩm nào trong kho này.</td></tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</body>
</html> 