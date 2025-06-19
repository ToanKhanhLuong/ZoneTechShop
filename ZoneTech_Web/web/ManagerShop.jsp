<%-- 
    Document   : ManagerShop
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Shop Manager</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <style>
            :root {
                --primary-color: #D10024;
                --secondary-color: #15161D;
                --accent-color: #E94560;
                --text-color: #2B2D42;
                --light-bg: #F8F9FA;
                --white: #FFFFFF;
                --gray: #E4E7ED;
                --success: #2ECC71;
                --warning: #F1C40F;
                --danger: #E74C3C;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: var(--light-bg);
                color: var(--text-color);
            }

            .sidebar {
                height: 100vh;
                background-color: var(--secondary-color);
                padding-top: 20px;
                transition: all 0.3s ease;
                box-shadow: 2px 0 10px rgba(0,0,0,0.1);
                position: fixed;
                width: 250px;
                z-index: 1000;
            }

            .sidebar.collapsed {
                margin-left: -250px;
            }

            .sidebar a {
                color: var(--white);
                text-decoration: none;
                display: block;
                padding: 12px 20px;
                transition: all 0.3s ease;
                border-left: 4px solid transparent;
                margin: 5px 0;
            }

            .sidebar a:hover {
                background-color: rgba(255,255,255,0.1);
                border-left: 4px solid var(--primary-color);
                color: var(--primary-color);
            }

            .sidebar i {
                margin-right: 10px;
                width: 20px;
                text-align: center;
            }

            .toggle-btn {
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 1001;
                background-color: var(--primary-color);
                color: var(--white);
                border: none;
                padding: 10px 15px;
                border-radius: 5px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            }

            .toggle-btn:hover {
                background-color: var(--accent-color);
                transform: translateY(-2px);
            }

            .main-content {
                transition: all 0.3s ease;
                padding: 20px;
                margin-left: 250px;
            }

            .main-content.expanded {
                margin-left: 0;
            }

            .page-header {
                background-color: var(--white);
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                margin-bottom: 20px;
            }

            .table-container {
                background-color: var(--white);
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            .product-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
                gap: 20px;
                padding: 10px 0;
            }

            .product-card {
                background: var(--white);
                border-radius: 10px;
                overflow: hidden;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0,0,0,0.08);
                position: relative;
            }

            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            }

            .product-image-container {
                position: relative;
                padding-top: 70%;
                overflow: hidden;
                background: #f8f9fa;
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
                transform: scale(1.1);
            }

            .product-status {
                position: absolute;
                top: 10px;
                right: 10px;
                padding: 4px 10px;
                border-radius: 15px;
                font-size: 0.8em;
                font-weight: 500;
                z-index: 1;
            }

            .status-active {
                background-color: var(--success);
                color: var(--white);
            }

            .status-inactive {
                background-color: var(--danger);
                color: var(--white);
            }

            .product-content {
                padding: 15px;
            }

            .product-header {
                margin-bottom: 12px;
            }

            .product-name {
                font-size: 1em;
                font-weight: 600;
                color: var(--text-color);
                margin-bottom: 4px;
                line-height: 1.3;
            }

            .product-id {
                font-size: 0.8em;
                color: #666;
                margin-bottom: 8px;
            }

            .product-price {
                font-size: 1.1em;
                font-weight: 700;
                color: var(--primary-color);
                margin-bottom: 12px;
            }

            .product-description {
                font-size: 0.85em;
                color: #666;
                margin-bottom: 12px;
                line-height: 1.4;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            .product-details {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 8px;
                margin-bottom: 15px;
                font-size: 0.85em;
            }

            .detail-item {
                display: flex;
                flex-direction: column;
            }

            .detail-label {
                color: #666;
                font-size: 0.8em;
                margin-bottom: 2px;
            }

            .detail-value {
                color: var(--text-color);
                font-weight: 500;
                font-size: 0.85em;
            }

            .product-actions {
                display: flex;
                gap: 8px;
                justify-content: flex-end;
                padding-top: 12px;
                border-top: 1px solid var(--gray);
            }

            .product-actions .btn {
                flex: 1;
                padding: 6px;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 4px;
                font-size: 0.85em;
                border-radius: 6px;
                transition: all 0.3s ease;
            }

            .product-actions .btn:hover {
                transform: translateY(-2px);
            }

            .btn-view {
                background-color: #3498db;
                border-color: #3498db;
                color: white;
            }

            .btn-view:hover {
                background-color: #2980b9;
                border-color: #2980b9;
            }

            .btn-edit {
                background-color: #f1c40f;
                border-color: #f1c40f;
                color: white;
            }

            .btn-edit:hover {
                background-color: #f39c12;
                border-color: #f39c12;
            }

            .btn-delete {
                background-color: #e74c3c;
                border-color: #e74c3c;
                color: white;
            }

            .btn-delete:hover {
                background-color: #c0392b;
                border-color: #c0392b;
            }

            @media (max-width: 768px) {
                .product-grid {
                    grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                    gap: 15px;
                }
            }

            .alert {
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                padding: 15px 20px;
                margin-bottom: 20px;
            }

            .table-hover tbody tr:hover {
                background-color: rgba(209, 0, 36, 0.05);
            }

            .search-box {
                position: relative;
                margin-bottom: 20px;
            }

            .search-box input {
                width: 100%;
                padding: 12px 20px;
                border: 2px solid var(--gray);
                border-radius: 5px;
                transition: all 0.3s ease;
            }

            .search-box input:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(209, 0, 36, 0.1);
                outline: none;
            }

            .search-box i {
                position: absolute;
                right: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--primary-color);
            }

            .pagination {
                margin-top: 20px;
                justify-content: center;
            }

            .pagination .page-link {
                color: var(--primary-color);
                border: 1px solid var(--gray);
                margin: 0 2px;
                border-radius: 5px;
            }

            .pagination .page-item.active .page-link {
                background-color: var(--primary-color);
                border-color: var(--primary-color);
            }

            .pagination .page-link:hover {
                background-color: var(--accent-color);
                color: var(--white);
            }

            .filter-section {
                background-color: var(--white);
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                margin-bottom: 20px;
            }

            .filter-section .row {
                align-items: center;
            }

            .filter-section select {
                padding: 8px 15px;
                border: 2px solid var(--gray);
                border-radius: 5px;
                transition: all 0.3s ease;
            }

            .filter-section select:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(209, 0, 36, 0.1);
                outline: none;
            }

            .filter-section .btn-reset {
                background-color: var(--secondary-color);
                color: var(--white);
                border: none;
                padding: 8px 20px;
                border-radius: 5px;
                transition: all 0.3s ease;
            }

            .filter-section .btn-reset:hover {
                background-color: #2B2D42;
                transform: translateY(-2px);
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar" id="sidebar">
                    <h3 class="text-white text-center mb-4">Manager Menu</h3>
                    <a href="add-product" class="mb-2"><i class="fas fa-plus"></i> Add New Product</a>
                    <a href="manager-product" class="mb-2"><i class="fas fa-list"></i> Product List</a>
                    <a href="manager-category" class="mb-2"><i class="fas fa-tags"></i> Categories</a>
                    <a href="manager-brand" class="mb-2"><i class="fas fa-building"></i> Brands</a>
                    <a href="manager-supplier" class="mb-2"><i class="fas fa-truck"></i> Suppliers</a>
                    <a href="statistics" class="mb-2"><i class="fas fa-chart-bar"></i> Statistics</a>
                    <a href="HomePage.jsp" class="mb-2"><i class="fas fa-arrow-left"></i> Back to Home</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 main-content" id="main-content">
                    <div class="page-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <h2 class="mb-0">Product Management</h2>
                            <a href="add-product" class="btn btn-primary">
                                <i class="fas fa-plus"></i> Add New Product
                            </a>
                        </div>
                    </div>

                    <!-- Filter Section -->
                    <div class="filter-section">
                        <form action="manager-product" method="GET" id="filterForm">
                            <div class="row">
                                <div class="col-md-3">
                                    <label for="categoryFilter" class="form-label">Category</label>
                                    <select class="form-select" id="categoryFilter" name="categoryId" onchange="submitForm()">
                                        <option value="">All Categories</option>
                                        <c:forEach items="${categories}" var="category">
                                            <option value="${category.category_id}" ${param.categoryId == category.category_id ? 'selected' : ''}>
                                                ${category.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label for="brandFilter" class="form-label">Brand</label>
                                    <select class="form-select" id="brandFilter" name="brandId" onchange="submitForm()">
                                        <option value="">All Brands</option>
                                        <c:forEach items="${brands}" var="brand">
                                            <option value="${brand.brand_id}" ${param.brandId == brand.brand_id ? 'selected' : ''}>
                                                ${brand.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label for="supplierFilter" class="form-label">Supplier</label>
                                    <select class="form-select" id="supplierFilter" name="supplierId" onchange="submitForm()">
                                        <option value="">All Suppliers</option>
                                        <c:forEach items="${suppliers}" var="supplier">
                                            <option value="${supplier.supplierID}" ${param.supplierId == supplier.supplierID ? 'selected' : ''}>
                                                ${supplier.supplierName}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-3 d-flex align-items-end">
                                    <button type="button" class="btn btn-reset" onclick="resetFilters()">
                                        <i class="fas fa-undo"></i> Reset Filters
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Success Message -->
                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("successMessage"); %>
                    </c:if>

                    <!-- Error Message -->
                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i>${sessionScope.errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("errorMessage"); %>
                    </c:if>

                    <!-- Search Box -->
                    <div class="search-box">
                        <input type="text" id="searchInput" placeholder="Search products..." onkeyup="searchProducts()">
                        <i class="fas fa-search"></i>
                    </div>

                    <!-- Product List -->
                    <div class="table-container">
                        <div class="product-grid">
                            <c:forEach items="${listProducts}" var="p">
                                <div class="product-card">
                                    <div class="product-image-container">
                                        <img src="${p.mainImage.image_url}" alt="${p.name}" class="product-image">
                                        <span class="product-status ${p.stock > 0 ? 'status-active' : 'status-inactive'}">
                                            ${p.stock > 0 ? 'In Stock' : 'Out of Stock'}
                                        </span>
                                    </div>
                                    <div class="product-content">
                                        <div class="product-header">
                                            <h3 class="product-name">${p.name}</h3>
                                            <div class="product-id">ID: ${p.product_id}</div>
                                            <div class="product-price">
                                                <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> ₫
                                            </div>
                                        </div>
                                        <p class="product-description">${p.description}</p>
                                        <div class="product-details">
                                            <div class="detail-item">
                                                <span class="detail-label">Category</span>
                                                <span class="detail-value">${p.category.name}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">Brand</span>
                                                <span class="detail-value">${p.brand.name}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">Supplier</span>
                                                <span class="detail-value">${p.supplier_id}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">Origin</span>
                                                <span class="detail-value">${p.origin}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">Manufacture Date</span>
                                                <span class="detail-value">${p.manufacture_date}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">Warranty</span>
                                                <span class="detail-value">${p.warranty_period} months</span>
                                            </div>
                                        </div>
                                        <div class="product-actions">
                                            <a href="view-product?id=${p.product_id}" class="btn btn-view" title="View">
                                                <i class="fas fa-eye"></i>
                                                <span>View</span>
                                            </a>
                                            <a href="edit-product?productId=${p.product_id}" class="btn btn-edit" title="Edit">
                                                <i class="fas fa-edit"></i>
                                                <span>Edit</span>
                                            </a>
                                            <button class="btn btn-delete" title="Delete" 
                                                    onclick="deleteProduct(${p.product_id}, '${p.name}')">
                                                <i class="fas fa-trash"></i>
                                                <span>Delete</span>
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            function deleteProduct(id, name) {
                if (confirm('Are you sure you want to delete product "' + name + '"?')) {
                    window.location.href = 'delete-product?id=' + id;
                }
            }

            function submitForm() {
                document.getElementById('filterForm').submit();
            }

            function resetFilters() {
                document.getElementById('categoryFilter').value = '';
                document.getElementById('brandFilter').value = '';
                document.getElementById('supplierFilter').value = '';
                submitForm();
            }

            function searchProducts() {
                const searchInput = document.getElementById('searchInput');
                const filter = searchInput.value.trim().toUpperCase();
                const productCards = document.querySelectorAll('.product-card');
                productCards.forEach(card => {
                    const nameElem = card.querySelector('.product-name');
                    if (nameElem) {
                        const productName = nameElem.textContent.trim().toUpperCase();
                        if (productName.indexOf(filter) > -1) {
                            card.style.display = '';
                        } else {
                            card.style.display = 'none';
                        }
                    }
                });
            }
        </script>
    </body>
</html>
