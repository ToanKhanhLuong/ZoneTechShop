<%-- 
    Document   : ManagerShop
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Đặt biến urlBase để build URL phân trang đúng filter --%>
<c:set var="urlBase" value="manager-product?"/>
<c:if test="${not empty param.categoryId}">
    <c:set var="urlBase" value="${urlBase}categoryId=${param.categoryId}&"/>
</c:if>
<c:if test="${not empty param.brandId}">
    <c:set var="urlBase" value="${urlBase}brandId=${param.brandId}&"/>
</c:if>
<c:if test="${not empty param.supplierId}">
    <c:set var="urlBase" value="${urlBase}supplierId=${param.supplierId}&"/>
</c:if>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Electronics Shop Manager</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary-color: #D10024;
                --primary-hover: #a8001a;
                --secondary-color: #0f172a;
                --secondary-light: #1e293b;
                --accent-color: #ff3b3f;
                --accent-light: #ffb3b5;
                --text-primary: #0f172a;
                --text-secondary: #64748b;
                --text-muted: #94a3b8;
                --bg-primary: #ffffff;
                --bg-secondary: #f8fafc;
                --bg-tertiary: #f1f5f9;
                --border-color: #e2e8f0;
                --border-light: #f1f5f9;
                --success: #10b981;
                --warning: #f59e0b;
                --danger: #ef4444;
                --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
                --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
                --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
                --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
                background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                color: var(--text-primary);
                line-height: 1.6;
                min-height: 100vh;
            }

            /* Sidebar Styles */
            .sidebar {
                position: fixed;
                top: 0;
                left: 0;
                height: 100vh;
                width: 280px;
                background: linear-gradient(180deg, var(--secondary-color) 0%, var(--secondary-light) 100%);
                padding: 0;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                box-shadow: var(--shadow-xl);
                z-index: 1000;
                overflow-y: auto;
            }

            .sidebar.collapsed {
                transform: translateX(-280px);
            }

            .sidebar-header {
                padding: 24px 20px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                background: rgba(0, 0, 0, 0.2);
            }

            .sidebar-header h3 {
                color: var(--bg-primary);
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
                background: var(--primary-color);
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
                color: var(--bg-primary);
                transform: translateX(4px);
            }

            .sidebar-nav a.active {
                background: var(--primary-color);
                color: var(--bg-primary);
                box-shadow: var(--shadow-md);
            }

            .sidebar-nav a i {
                width: 20px;
                font-size: 16px;
                text-align: center;
            }

            /* Toggle Button */
            .toggle-btn {
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 1001;
                background: var(--bg-primary);
                color: var(--primary-color);
                border: 1px solid var(--border-color);
                padding: 12px 16px;
                border-radius: 12px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: var(--shadow-md);
                font-size: 18px;
            }

            .toggle-btn:hover {
                background: var(--primary-color);
                color: var(--bg-primary);
                transform: translateY(-2px);
                box-shadow: var(--shadow-lg);
            }

            /* Main Content */
            .main-content {
                margin-left: 280px;
                padding: 24px;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                min-height: 100vh;
            }

            .main-content.expanded {
                margin-left: 0;
            }

            .page-header {
                background: var(--bg-primary);
                padding: 32px;
                border-radius: 16px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
            }

            .page-header h2 {
                font-size: 2rem;
                font-weight: 700;
                color: var(--text-primary);
                margin: 0;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .page-header .header-icon {
                width: 40px;
                height: 40px;
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-size: 18px;
            }

            /* Filter Section */
            .filter-section {
                background: var(--bg-primary);
                padding: 24px;
                border-radius: 16px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
            }

            .filter-section .form-label {
                font-weight: 600;
                color: var(--text-primary);
                margin-bottom: 8px;
                font-size: 0.875rem;
            }

            .filter-section .form-select {
                padding: 12px 16px;
                border: 2px solid var(--border-color);
                border-radius: 10px;
                transition: all 0.2s ease;
                font-weight: 500;
                background-color: var(--bg-secondary);
            }

            .filter-section .form-select:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                outline: none;
                background-color: var(--bg-primary);
            }

            .btn-reset {
                background: linear-gradient(135deg, var(--text-secondary), var(--text-muted));
                color: var(--bg-primary);
                border: none;
                padding: 12px 24px;
                border-radius: 10px;
                font-weight: 600;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .btn-reset:hover {
                background: linear-gradient(135deg, var(--text-primary), var(--text-secondary));
                transform: translateY(-2px);
                box-shadow: var(--shadow-md);
            }

            /* Search Box */
            .search-container {
                background: var(--bg-primary);
                padding: 20px 24px;
                border-radius: 16px;
                box-shadow: var(--shadow-md);
                margin-bottom: 24px;
                border: 1px solid var(--border-light);
            }

            .search-box {
                position: relative;
                max-width: 500px;
            }

            .search-box input {
                width: 100%;
                padding: 14px 20px 14px 50px;
                border: 2px solid var(--border-color);
                border-radius: 12px;
                font-size: 1rem;
                transition: all 0.2s ease;
                background-color: var(--bg-secondary);
                font-weight: 500;
            }

            .search-box input:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                outline: none;
                background-color: var(--bg-primary);
            }

            .search-box .search-icon {
                position: absolute;
                left: 18px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--text-muted);
                font-size: 16px;
            }

            /* Product Grid */
            .products-container {
                background: var(--bg-primary);
                padding: 24px;
                border-radius: 16px;
                box-shadow: var(--shadow-md);
                border: 1px solid var(--border-light);
            }

            .product-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
                gap: 24px;
                padding: 8px 0;
            }

            .product-card {
                background: var(--bg-primary);
                border: 1px solid var(--border-light);
                border-radius: 16px;
                overflow: hidden;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                box-shadow: var(--shadow-sm);
                position: relative;
                height: fit-content;
            }

            .product-card:hover {
                transform: translateY(-8px);
                box-shadow: var(--shadow-xl);
                border-color: var(--primary-color);
            }

            .product-image-container {
                position: relative;
                padding-top: 60%;
                overflow: hidden;
                background: var(--bg-secondary);
            }

            .product-image {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.5s ease;
            }

            .product-card:hover .product-image {
                transform: scale(1.05);
            }

            .product-status {
                position: absolute;
                top: 12px;
                right: 12px;
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 0.75rem;
                font-weight: 600;
                z-index: 2;
                backdrop-filter: blur(10px);
            }

            .status-active {
                background: rgba(16, 185, 129, 0.9);
                color: white;
                border: 1px solid rgba(16, 185, 129, 0.3);
            }

            .status-inactive {
                background: rgba(239, 68, 68, 0.9);
                color: white;
                border: 1px solid rgba(239, 68, 68, 0.3);
            }

            .product-content {
                padding: 20px;
            }

            .product-header {
                margin-bottom: 16px;
            }

            .product-name {
                font-size: 1.125rem;
                font-weight: 700;
                color: var(--text-primary);
                margin-bottom: 6px;
                line-height: 1.4;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            .product-id {
                font-size: 0.75rem;
                color: var(--text-muted);
                font-weight: 500;
                margin-bottom: 8px;
                background: var(--bg-secondary);
                padding: 2px 8px;
                border-radius: 6px;
                display: inline-block;
            }

            .product-price {
                font-size: 1.25rem;
                font-weight: 800;
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
                margin-bottom: 12px;
            }

            .product-description {
                font-size: 0.875rem;
                color: var(--text-secondary);
                margin-bottom: 16px;
                line-height: 1.5;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            .product-details {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 12px;
                margin-bottom: 20px;
                padding: 16px;
                background: var(--bg-secondary);
                border-radius: 12px;
                border: 1px solid var(--border-light);
            }

            .detail-item {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .detail-label {
                color: var(--text-muted);
                font-size: 0.75rem;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.025em;
            }

            .detail-value {
                color: var(--text-primary);
                font-weight: 600;
                font-size: 0.875rem;
            }

            .product-actions {
                display: flex;
                gap: 8px;
                padding-top: 16px;
                border-top: 1px solid var(--border-light);
            }

            .product-actions .btn {
                flex: 1;
                padding: 10px 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 6px;
                font-size: 0.875rem;
                font-weight: 600;
                border-radius: 8px;
                transition: all 0.3s ease;
                border: none;
                text-decoration: none;
            }

            .product-actions .btn:hover {
                transform: translateY(-2px);
                box-shadow: var(--shadow-md);
            }

            .btn-view {
                background: linear-gradient(135deg, #3b82f6, #60a5fa);
                color: white;
            }

            .btn-view:hover {
                background: linear-gradient(135deg, #2563eb, #3b82f6);
                color: white;
            }

            .btn-edit {
                background: linear-gradient(135deg, #f59e0b, #fbbf24);
                color: white;
            }

            .btn-edit:hover {
                background: linear-gradient(135deg, #d97706, #f59e0b);
                color: white;
            }

            .btn-delete {
                background: linear-gradient(135deg, #ef4444, #f87171);
                color: white;
            }

            .btn-delete:hover {
                background: linear-gradient(135deg, #dc2626, #ef4444);
                color: white;
            }

            /* Primary Button */
            .btn-primary {
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                border: none;
                padding: 12px 24px;
                border-radius: 10px;
                font-weight: 600;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
                box-shadow: var(--shadow-md);
            }

            .btn-primary:hover {
                background: linear-gradient(135deg, var(--primary-hover), var(--primary-color));
                transform: translateY(-2px);
                box-shadow: var(--shadow-lg);
            }

            /* Alerts */
            .alert {
                border-radius: 12px;
                box-shadow: var(--shadow-md);
                padding: 16px 20px;
                margin-bottom: 24px;
                border: none;
                font-weight: 500;
            }

            .alert-success {
                background: rgba(16, 185, 129, 0.1);
                color: #065f46;
                border-left: 4px solid var(--success);
            }

            .alert-danger {
                background: rgba(239, 68, 68, 0.1);
                color: #991b1b;
                border-left: 4px solid var(--danger);
            }

            /* Responsive Design */
            @media (max-width: 1200px) {
                .product-grid {
                    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                    gap: 20px;
                }
            }

            @media (max-width: 768px) {
                .sidebar {
                    width: 100%;
                    transform: translateX(-100%);
                }

                .sidebar.collapsed {
                    transform: translateX(-100%);
                }

                .main-content {
                    margin-left: 0;
                    padding: 16px;
                }

                .toggle-btn {
                    left: 16px;
                    top: 16px;
                }

                .product-grid {
                    grid-template-columns: 1fr;
                    gap: 16px;
                }

                .page-header {
                    padding: 20px;
                }

                .page-header h2 {
                    font-size: 1.5rem;
                }

                .filter-section .row > div {
                    margin-bottom: 16px;
                }
            }

            /* Loading and Animation */
            .fade-in {
                animation: fadeIn 0.6s ease-out;
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* Custom Scrollbar */
            ::-webkit-scrollbar {
                width: 6px;
            }

            ::-webkit-scrollbar-track {
                background: var(--bg-secondary);
            }

            ::-webkit-scrollbar-thumb {
                background: var(--border-color);
                border-radius: 3px;
            }

            ::-webkit-scrollbar-thumb:hover {
                background: var(--text-muted);
            }
        </style>
    </head>
    <body>
        <!-- Toggle Button -->
        

        <!-- Sidebar Menu -->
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
                <a href="manager-product" class="active"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
                <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
                <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
                <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
                <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
                <a href="HomePage.jsp"><i class="fas fa-home"></i> Về trang chủ</a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content" id="main-content">
            <div class="page-header fade-in">
                <div class="d-flex justify-content-between align-items-center">
                    <h2>
                        <div class="header-icon">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        Quản lý kho sản phẩm
                    </h2>
                    <a href="add-product" class="btn btn-primary">
                        <i class="fas fa-plus-circle"></i> Thêm sản phẩm mới
                    </a>
                </div>
            </div>

<<<<<<< HEAD
                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <h2>Product Management</h2>
                    
                    <!-- Success Message -->
                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            ${sessionScope.successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("successMessage"); %>
                    </c:if>
                    
                    <!-- Error Message -->
                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ${sessionScope.errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("errorMessage"); %>
                    </c:if>

                    <div class="mb-3">
                        <a href="add-product" class="btn btn-primary"><i class="fas fa-plus"></i> Add New Product</a>
                    </div>
                    
                    <!-- Product List Table -->
                    <div class="table-responsive product-table">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Description</th>
                                    <th>Price</th>
                                    <th>Stock</th>
                                    <th>Category</th>
                                    <th>Brand</th>
                                    <th>Supplier</th>
                                    <th>Manufacture Date</th>
                                    <th>Warranty</th>
                                    <th>Origin</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listProducts}" var="p">
                                    <tr>
                                        <td>${p.product_id}</td>
                                        <td>${p.name}</td>
                                        <td class="description-cell" title="${p.description}">${p.description}</td>
                                        <td>$${p.price}</td>
                                        <td>${p.stock}</td>
                                        <td>${p.category.name}</td>
                                        <td>${p.brand.name}</td>
                                        <td>${p.supplier_id}</td>
                                        <td>${p.manufacture_date}</td>
                                        <td>${p.warranty_period} months</td>
                                        <td>${p.origin}</td>
                                        <td class="action-buttons">
                                            <a href="view-product?id=${p.product_id}" class="btn btn-sm btn-info" title="View">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="edit-product?productId=${p.product_id}" class="btn btn-sm btn-warning" title="Edit">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <button class="btn btn-sm btn-danger" title="Delete" 
                                                    onclick="deleteProduct(${p.product_id}, '${p.name}')">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        <div class="mb-3">
                        <a href="productList" class="btn btn-primary"><i class="fas fa-plus"></i> Back to home</a>
=======
            <!-- Filter Section -->
            <div class="filter-section fade-in">
                <form action="manager-product" method="GET" id="filterForm">
                    <div class="row">
                        <div class="col-lg-3 col-md-6">
                            <label for="categoryFilter" class="form-label">
                                <i class="fas fa-tags me-1"></i>Danh mục
                            </label>
                            <select class="form-select" id="categoryFilter" name="categoryId" onchange="submitForm()">
                                <option value="">Tất cả danh mục</option>
                                <c:forEach items="${categories}" var="category">
                                    <option value="${category.category_id}" ${param.categoryId == category.category_id ? 'selected' : ''}>
                                        ${category.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="brandFilter" class="form-label">
                                <i class="fas fa-building me-1"></i>Thương hiệu
                            </label>
                            <select class="form-select" id="brandFilter" name="brandId" onchange="submitForm()">
                                <option value="">Tất cả thương hiệu</option>
                                <c:forEach items="${brands}" var="brand">
                                    <option value="${brand.brand_id}" ${param.brandId == brand.brand_id ? 'selected' : ''}>
                                        ${brand.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="supplierFilter" class="form-label">
                                <i class="fas fa-truck me-1"></i>Nhà cung cấp
                            </label>
                            <select class="form-select" id="supplierFilter" name="supplierId" onchange="submitForm()">
                                <option value="">Tất cả nhà cung cấp</option>
                                <c:forEach items="${suppliers}" var="supplier">
                                    <option value="${supplier.supplierID}" ${param.supplierId == supplier.supplierID ? 'selected' : ''}>
                                        ${supplier.supplierName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6 d-flex align-items-end">
                            <button type="button" class="btn btn-reset w-100" onclick="resetFilters()">
                                <i class="fas fa-refresh"></i> Đặt lại bộ lọc
                            </button>
                        </div>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
                    </div>
                </form>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("successMessage"); %>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("errorMessage"); %>
            </c:if>

            <!-- Search Container -->
            <div class="search-container fade-in">
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" id="searchInput" placeholder="Tìm kiếm sản phẩm..." onkeyup="searchProducts()">
                </div>
            </div>

            <!-- Product List -->
            <div class="products-container fade-in">
                <div class="product-grid">
                    <c:forEach items="${listProducts}" var="p">
                        <div class="product-card">
                            <div class="product-image-container">
                                <img src="${p.mainImage.image_url}" alt="${p.name}" class="product-image" loading="lazy">
                                <c:choose>
                                    <c:when test="${p.stock > 0}">
                                        <span class="product-status status-active">Còn hàng</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="product-status status-inactive">Hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="product-content">
                                <div class="product-header">
                                    <h3 class="product-name">${p.name}</h3>
                                    <div class="product-id">SKU: ${p.product_id}</div>
                                    <div class="product-price">
                                        <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> ₫
                                    </div>
                                </div>
                                <p class="product-description">${p.description}</p>
                                <div class="product-details">
                                    <div class="detail-item">
                                        <span class="detail-label">Danh mục</span>
                                        <span class="detail-value">${p.category.name}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Thương hiệu</span>
                                        <span class="detail-value">${p.brand.name}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Nhà cung cấp</span>
                                        <span class="detail-value">${p.supplier_id}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Xuất xứ</span>
                                        <span class="detail-value">${p.origin}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Ngày sản xuất</span>
                                        <span class="detail-value">${p.manufacture_date}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Bảo hành</span>
                                        <span class="detail-value">${p.warranty_period} tháng</span>
                                    </div>
                                </div>
                                <div class="product-actions">
                                    <a href="DetailProductControl?product_id=${p.product_id}" class="btn btn-view" title="View Details">
                                        <i class="fas fa-eye"></i>
                                        <span>Xem</span>
                                    </a>
                                    <a href="edit-product?productId=${p.product_id}" class="btn btn-edit" title="Edit Product">
                                        <i class="fas fa-edit"></i>
                                        <span>Sửa</span>
                                    </a>
                                    <button class="btn btn-delete" title="Delete Product" 
                                            onclick="deleteProduct(${p.product_id}, '${p.name}')">
                                        <i class="fas fa-trash-alt"></i>
                                        <span>Xóa</span>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>

        <!-- Pagination Controls -->
        <div class="d-flex justify-content-center my-4">
            <nav aria-label="Page navigation">
                <ul class="pagination">
                    <c:if test="${page > 1}">
                        <li class="page-item">
                            <a class="page-link" href="${urlBase}page=${page-1}" aria-label="Previous">
                                <span aria-hidden="true">&laquo;</span>
                            </a>
                        </li>
                    </c:if>
                    <c:forEach begin="1" end="${totalPage}" var="i">
                        <li class="page-item ${i == page ? 'active' : ''}">
                            <a class="page-link" href="${urlBase}page=${i}">${i}</a>
                        </li>
                    </c:forEach>
                    <c:if test="${page < totalPage}">
                        <li class="page-item">
                            <a class="page-link" href="${urlBase}page=${page+1}" aria-label="Next">
                                <span aria-hidden="true">&raquo;</span>
                            </a>
                        </li>
                    </c:if>
                </ul>
            </nav>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                                let sidebarCollapsed = false;

                                                function toggleSidebar() {
                                                    const sidebar = document.getElementById('sidebar');
                                                    const mainContent = document.getElementById('main-content');
                                                    const toggleIcon = document.getElementById('toggleIcon');

                                                    sidebarCollapsed = !sidebarCollapsed;

                                                    if (sidebarCollapsed) {
                                                        sidebar.classList.add('collapsed');
                                                        mainContent.classList.add('expanded');
                                                        toggleIcon.classList.remove('fa-bars');
                                                        toggleIcon.classList.add('fa-times');
                                                    } else {
                                                        sidebar.classList.remove('collapsed');
                                                        mainContent.classList.remove('expanded');
                                                        toggleIcon.classList.remove('fa-times');
                                                        toggleIcon.classList.add('fa-bars');
                                                    }
                                                }

                                                function deleteProduct(id, name) {
                                                    console.log("id: ", id);

                                                    // Create custom confirmation dialog
                                                    const confirmDialog = document.createElement('div');
                                                    confirmDialog.innerHTML = `
        <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius: 16px; border: none; box-shadow: var(--shadow-xl);">
                    <div class="modal-header" style="border-bottom: 1px solid var(--border-light); padding: 24px;">
                        <h5 class="modal-title" style="color: var(--danger); font-weight: 700;">
                            <i class="fas fa-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                    </div>
                    <div class="modal-body" style="padding: 24px;">
                        <p style="margin: 0; color: var(--text-primary); font-weight: 500;">
                            Are you sure you want to delete the product <strong>"${name}"</strong>?
                        </p>
                        <p style="margin: 8px 0 0 0; color: var(--text-secondary); font-size: 0.875rem;">
                            This action cannot be undone.
                        </p>
                    </div>
                    <div class="modal-footer" style="border-top: 1px solid var(--border-light); padding: 24px; gap: 12px;">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" style="background: var(--bg-secondary); color: var(--text-primary); border: 1px solid var(--border-color); padding: 10px 20px; border-radius: 8px; font-weight: 600;">
                            Cancel
                        </button>
                        <button type="button" class="btn btn-danger" id="confirmDeleteBtn" style="background: linear-gradient(135deg, var(--danger), #f87171); border: none; padding: 10px 20px; border-radius: 8px; font-weight: 600;">
                            <i class="fas fa-trash-alt me-1"></i>Delete Product
                        </button>
                    </div>
                </div>
            </div>
        </div>
    `;

                                                    document.body.appendChild(confirmDialog);
                                                    const modalElement = document.getElementById('deleteModal');
                                                    const modal = new bootstrap.Modal(modalElement);

                                                    // Gán sự kiện trực tiếp sau khi element đã được thêm vào DOM
                                                    modalElement.querySelector('#confirmDeleteBtn').addEventListener('click', function () {
                                                        confirmDelete(id);
                                                    });

                                                    modal.show();

                                                    // Clean up modal after it's hidden
                                                    modalElement.addEventListener('hidden.bs.modal', function () {
                                                        document.body.removeChild(confirmDialog);
                                                    });
                                                }

                                                function confirmDelete(id) {
                                                    window.location.href = 'delete-product?id=' + id;
                                                }


                                                function submitForm() {
                                                    const form = document.getElementById('filterForm');
                                                    // Add loading state
                                                    const submitButton = form.querySelector('button[type="submit"]');
                                                    if (submitButton) {
                                                        submitButton.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>Loading...';
                                                        submitButton.disabled = true;
                                                    }
                                                    form.submit();
                                                }

                                                function resetFilters() {
                                                    document.getElementById('categoryFilter').value = '';
                                                    document.getElementById('brandFilter').value = '';
                                                    document.getElementById('supplierFilter').value = '';
                                                    document.getElementById('searchInput').value = '';

                                                    // Show all products
                                                    const productCards = document.querySelectorAll('.product-card');
                                                    productCards.forEach(card => {
                                                        card.style.display = '';
                                                    });

                                                    submitForm();
                                                }

                                                function searchProducts() {
                                                    const searchInput = document.getElementById('searchInput');
                                                    const filter = searchInput.value.trim().toUpperCase();
                                                    const productCards = document.querySelectorAll('.product-card');
                                                    let visibleCount = 0;

                                                    productCards.forEach(card => {
                                                        const nameElem = card.querySelector('.product-name');
                                                        const descElem = card.querySelector('.product-description');
                                                        const categoryElem = card.querySelector('.detail-value');

                                                        if (nameElem) {
                                                            const productName = nameElem.textContent.trim().toUpperCase();
                                                            const productDesc = descElem ? descElem.textContent.trim().toUpperCase() : '';
                                                            const productCategory = categoryElem ? categoryElem.textContent.trim().toUpperCase() : '';

                                                            if (productName.indexOf(filter) > -1 ||
                                                                    productDesc.indexOf(filter) > -1 ||
                                                                    productCategory.indexOf(filter) > -1) {
                                                                card.style.display = '';
                                                                card.style.animation = 'fadeIn 0.3s ease-out';
                                                                visibleCount++;
                                                            } else {
                                                                card.style.display = 'none';
                                                            }
                                                        }
                                                    });

                                                    // Show no results message if needed
                                                    updateSearchResults(visibleCount, filter);
                                                }

                                                function updateSearchResults(count, searchTerm) {
                                                    let noResultsDiv = document.getElementById('noResults');

                                                    if (count === 0 && searchTerm !== '') {
                                                        if (!noResultsDiv) {
                                                            noResultsDiv = document.createElement('div');
                                                            noResultsDiv.id = 'noResults';
                                                            noResultsDiv.className = 'text-center py-5';
                                                            noResultsDiv.innerHTML = `
                            <div style="color: var(--text-muted);">
                                <i class="fas fa-search fa-3x mb-3"></i>
                                <h5>No products found</h5>
                                <p>Try adjusting your search terms or filters</p>
                            </div>
                        `;
                                                            document.querySelector('.product-grid').appendChild(noResultsDiv);
                                                        }
                                                        noResultsDiv.style.display = 'block';
                                                    } else if (noResultsDiv) {
                                                        noResultsDiv.style.display = 'none';
                                                    }
                                                }

                                                // Add smooth scrolling and loading animations
                                                document.addEventListener('DOMContentLoaded', function () {
                                                    // Add loading animation to product images
                                                    const images = document.querySelectorAll('.product-image');
                                                    images.forEach(img => {
                                                        img.addEventListener('load', function () {
                                                            this.style.opacity = '1';
                                                        });

                                                        // Add error handling for broken images
                                                        img.addEventListener('error', function () {
                                                            this.src = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgdmlld0JveD0iMCAwIDIwMCAyMDAiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+CjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIiBmaWxsPSIjRjFGNUY5Ii8+CjxwYXRoIGQ9Ik0xMDAgNzBDOTQuNDc3MiA3MCA5MCA3NC40NzcyIDkwIDgwVjEyMEM5MCAxMjUuNTIzIDk0LjQ3NzIgMTMwIDEwMCAxMzBIMTIwQzEyNS41MjMgMTMwIDEzMCAxMjUuNTIzIDEzMCAxMjBWODBDMTMwIDc0LjQ3NzIgMTI1LjUyMyA3MCAxMjAgNzBIMTAwWiIgZmlsbD0iIzk0QTNCOCIvPgo8Y2lyY2xlIGN4PSIxMDUiIGN5PSI4NSIgcj0iNSIgZmlsbD0iI0Y4RkFGQyIvPgo8cGF0aCBkPSJNOTUgMTA1TDEwNSA5NUwxMTUgMTA1TDEyNSA5NVYxMjBIOTVWMTA1WiIgZmlsbD0iI0Y4RkFGQyIvPgo8L3N2Zz4K';
                                                            this.style.opacity = '0.7';
                                                        });
                                                    });

                                                    // Add intersection observer for scroll animations
                                                    const observerOptions = {
                                                        threshold: 0.1,
                                                        rootMargin: '0px 0px -50px 0px'
                                                    };

                                                    const observer = new IntersectionObserver((entries) => {
                                                        entries.forEach(entry => {
                                                            if (entry.isIntersecting) {
                                                                entry.target.style.animation = 'fadeIn 0.6s ease-out';
                                                            }
                                                        });
                                                    }, observerOptions);

                                                    // Observe product cards
                                                    document.querySelectorAll('.product-card').forEach(card => {
                                                        observer.observe(card);
                                                    });

                                                    // Auto-hide alerts after 5 seconds
                                                    const alerts = document.querySelectorAll('.alert');
                                                    alerts.forEach(alert => {
                                                        setTimeout(() => {
                                                            const bsAlert = new bootstrap.Alert(alert);
                                                            bsAlert.close();
                                                        }, 5000);
                                                    });
                                                });

                                                // Add keyboard navigation
                                                document.addEventListener('keydown', function (e) {
                                                    // Ctrl/Cmd + K to focus search
                                                    if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
                                                        e.preventDefault();
                                                        document.getElementById('searchInput').focus();
                                                    }

                                                    // Escape to clear search
                                                    if (e.key === 'Escape') {
                                                        const searchInput = document.getElementById('searchInput');
                                                        if (searchInput === document.activeElement) {
                                                            searchInput.value = '';
                                                            searchProducts();
                                                            searchInput.blur();
                                                        }
                                                    }
                                                });

                                                // Add real-time search with debouncing
                                                let searchTimeout;
                                                document.getElementById('searchInput').addEventListener('input', function () {
                                                    clearTimeout(searchTimeout);
                                                    searchTimeout = setTimeout(() => {
                                                        searchProducts();
                                                    }, 300);
                                                });

                                                // Add hover effects for better UX
                                                document.querySelectorAll('.product-card').forEach(card => {
                                                    card.addEventListener('mouseenter', function () {
                                                        this.style.transform = 'translateY(-8px)';
                                                    });

                                                    card.addEventListener('mouseleave', function () {
                                                        this.style.transform = 'translateY(0)';
                                                    });
                                                });
        </script>
    </body>
</html>