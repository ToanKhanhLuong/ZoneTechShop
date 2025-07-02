<%-- 
    Document   : ManagerShop
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Shop Manager</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <style>
            .sidebar {
                height: 100vh;
                background-color: #343a40;
                padding-top: 20px;
            }
            .sidebar a {
                color: white;
                text-decoration: none;
                display: block;
                padding: 10px 20px;
            }
            .sidebar a:hover {
                background-color: #495057;
            }
            .sidebar i {
                margin-right: 10px;
            }
            .product-table img {
                max-width: 100px;
                height: auto;
            }
            .action-buttons .btn {
                margin: 0 2px;
            }
            .table td {
                vertical-align: middle;
            }
            .description-cell {
                max-width: 200px;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">Manager Menu</h3>
                    <a href="add-product" class="mb-2"><i class="fas fa-plus"></i> Add New Product</a>
                    <a href="manager-product" class="mb-2"><i class="fas fa-list"></i> Product List</a>
                    <a href="manager-category" class="mb-2"><i class="fas fa-tags"></i> Categories</a>
                    <a href="manager-brand" class="mb-2"><i class="fas fa-building"></i> Brands</a>
                    <a href="manager-supplier" class="mb-2"><i class="fas fa-truck"></i> Suppliers</a>
                    <a href="statistics" class="mb-2"><i class="fas fa-chart-bar"></i> Statistics</a>
                </div>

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
        </script>
        
    </body>
</html>
