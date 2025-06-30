<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add New Product - Electronics Shop Manager</title>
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

            /* Form Container */
            .form-container {
                background: var(--bg-primary);
                border-radius: 16px;
                box-shadow: var(--shadow-md);
                border: 1px solid var(--border-light);
                overflow: hidden;
            }

            .form-section {
                padding: 32px;
                border-bottom: 1px solid var(--border-light);
            }

            .form-section:last-child {
                border-bottom: none;
            }

            .section-header {
                display: flex;
                align-items: center;
                gap: 12px;
                margin-bottom: 24px;
                padding-bottom: 16px;
                border-bottom: 2px solid var(--border-light);
            }

            .section-header h4 {
                font-size: 1.25rem;
                font-weight: 700;
                color: var(--text-primary);
                margin: 0;
            }

            .section-header .section-icon {
                width: 32px;
                height: 32px;
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-size: 14px;
            }

            /* Form Controls */
            .form-label {
                font-weight: 600;
                color: var(--text-primary);
                margin-bottom: 8px;
                font-size: 0.875rem;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .required::after {
                content: " *";
                color: var(--danger);
                font-weight: 700;
            }

            .form-control, .form-select {
                border: 2px solid var(--border-color);
                border-radius: 10px;
                padding: 12px 16px;
                font-size: 0.9375rem;
                font-weight: 500;
                transition: all 0.2s ease;
                background-color: var(--bg-secondary);
                color: var(--text-primary);
            }

            .form-control:focus, .form-select:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
                outline: none;
                background-color: var(--bg-primary);
            }

            textarea.form-control {
                resize: vertical;
                min-height: 120px;
            }

            /* Dynamic Rows */
            .dynamic-row {
                background: var(--bg-secondary);
                border: 1px solid var(--border-light);
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 16px;
                position: relative;
                transition: all 0.3s ease;
            }

            .dynamic-row:hover {
                box-shadow: var(--shadow-md);
                border-color: var(--primary-color);
            }

            .remove-btn {
                position: absolute;
                top: 16px;
                right: 16px;
                width: 32px;
                height: 32px;
                background: var(--danger);
                color: white;
                border: none;
                border-radius: 50%;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 14px;
                transition: all 0.2s ease;
                opacity: 0.8;
            }

            .remove-btn:hover {
                opacity: 1;
                transform: scale(1.1);
                box-shadow: var(--shadow-md);
            }

            .image-row {
                background: var(--bg-secondary);
                border: 1px solid var(--border-light);
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 16px;
                position: relative;
                transition: all 0.3s ease;
            }

            .image-row:hover {
                box-shadow: var(--shadow-md);
                border-color: var(--accent-color);
            }

            .variant-row {
                background: var(--bg-secondary);
                border: 1px solid var(--border-light);
                border-radius: 12px;
                padding: 24px;
                margin-bottom: 20px;
                position: relative;
                transition: all 0.3s ease;
            }

            .variant-row:hover {
                box-shadow: var(--shadow-md);
                border-color: var(--warning);
            }

            .specs-container {
                background: var(--bg-primary);
                border-radius: 10px;
                padding: 20px;
                margin-top: 20px;
                border: 1px solid var(--border-light);
            }

            .specs-container h6 {
                color: var(--text-primary);
                font-weight: 700;
                margin-bottom: 16px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .spec-row {
                background: var(--bg-tertiary);
                border-radius: 8px;
                padding: 12px;
                margin-bottom: 12px;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .spec-row span {
                min-width: 120px;
                font-weight: 600;
                color: var(--text-secondary);
                font-size: 0.875rem;
            }

            /* Buttons */
            .btn {
                border-radius: 10px;
                font-weight: 600;
                padding: 12px 24px;
                font-size: 0.9375rem;
                transition: all 0.3s ease;
                border: none;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                text-decoration: none;
            }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: var(--shadow-lg);
            }

            .btn-primary {
                background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                color: white;
                box-shadow: var(--shadow-md);
            }

            .btn-primary:hover {
                background: linear-gradient(135deg, var(--primary-hover), var(--primary-color));
                color: white;
            }

            .btn-outline-primary {
                background: var(--bg-primary);
                color: var(--primary-color);
                border: 2px solid var(--primary-color);
            }

            .btn-outline-primary:hover {
                background: var(--primary-color);
                color: white;
                border-color: var(--primary-color);
            }

            .btn-secondary {
                background: linear-gradient(135deg, var(--text-secondary), var(--text-muted));
                color: white;
                box-shadow: var(--shadow-md);
            }

            .btn-secondary:hover {
                background: linear-gradient(135deg, var(--text-primary), var(--text-secondary));
                color: white;
            }

            .btn-success {
                background: linear-gradient(135deg, var(--success), #34d399);
                color: white;
                box-shadow: var(--shadow-md);
            }

            .btn-success:hover {
                background: linear-gradient(135deg, #059669, var(--success));
                color: white;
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

            .alert-danger {
                background: rgba(239, 68, 68, 0.1);
                color: #991b1b;
                border-left: 4px solid var(--danger);
            }

            .alert-success {
                background: rgba(16, 185, 129, 0.1);
                color: #065f46;
                border-left: 4px solid var(--success);
            }

            /* Form Check */
            .form-check {
                display: flex;
                align-items: center;
                gap: 8px;
                padding: 12px 16px;
                background: var(--bg-tertiary);
                border-radius: 8px;
                margin-top: 8px;
                border: 1px solid var(--border-light);
            }

            .form-check-input {
                margin: 0;
                width: 18px;
                height: 18px;
            }

            .form-check-label {
                margin: 0;
                font-weight: 500;
                color: var(--text-primary);
                cursor: pointer;
            }

            /* Action Buttons */
            .form-actions {
                background: var(--bg-secondary);
                padding: 24px 32px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 16px;
            }

            /* Responsive Design */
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

                .page-header {
                    padding: 20px;
                }

                .page-header h2 {
                    font-size: 1.5rem;
                }

                .form-section {
                    padding: 20px;
                }

                .form-actions {
                    padding: 20px;
                    flex-direction: column;
                    gap: 12px;
                }

                .form-actions .btn {
                    width: 100%;
                    justify-content: center;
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
                <a href="add-product" class="active"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
                <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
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
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        Thêm sản phẩm mới
                    </h2>
                    <a href="manager-product" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Quay lại danh sách
                    </a>
                </div>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>

            <!-- Form Container -->
            <div class="form-container fade-in">
                <form action="add-product" method="POST" enctype="multipart/form-data">
                    <!-- Basic Product Information -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-info-circle"></i>
                            </div>
                            <h4>Thông tin cơ bản</h4>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="name" class="form-label required">
                                    <i class="fas fa-tag"></i> Tên sản phẩm
                                </label>
                                <input type="text" class="form-control" id="name" name="name" required>
                            </div>
                            <div class="col-md-6">
                                <label for="price" class="form-label required">
                                    <i class="fas fa-dollar-sign"></i> Giá gốc (VNĐ)
                                </label>
                                <input type="number" class="form-control" id="price" name="price" step="0.01" min="0" required>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="stock" class="form-label required">
                                    <i class="fas fa-boxes"></i> Số lượng tồn kho
                                </label>
                                <input type="number" class="form-control" id="stock" name="stock" min="0" required>
                            </div>
<<<<<<< HEAD

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="category" class="form-label required">Category</label>
                                    <select class="form-select" id="category" name="categoryId" required>
                                        <option value="">Select Category</option>
                                        <c:forEach items="${categories}" var="c">
                                            <option value="${c.category_id}">${c.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="brand" class="form-label required">Brand</label>
                                    <select class="form-select" id="brand" name="brandId" required>
                                        <option value="">Select Brand</option>
                                        <c:forEach items="${brands}" var="b">
                                            <option value="${b.brand_id}">${b.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="supplier" class="form-label required">Supplier</label>
                                    <select class="form-select" id="supplier" name="supplierId" required>
                                        <option value="">Select Supplier</option>
                                        <c:forEach items="${suppliers}" var="s">
                                            <option value="${s.supplierID}">${s.supplierName}</option>
                                        </c:forEach>
                                    </select>
                                </div>
=======
                            <div class="col-md-6">
                                <label for="warranty" class="form-label required">
                                    <i class="fas fa-shield-alt"></i> Bảo hành (tháng)
                                </label>
                                <input type="number" class="form-control" id="warranty" name="warrantyPeriod" min="0" required>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label for="category" class="form-label required">
                                    <i class="fas fa-tags"></i> Danh mục
                                </label>
                                <select class="form-select" id="category" name="categoryId" required>
                                    <option value="">Chọn danh mục</option>
                                    <c:forEach items="${categories}" var="c">
                                        <option value="${c.category_id}">${c.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="brand" class="form-label required">
                                    <i class="fas fa-building"></i> Thương hiệu
                                </label>
                                <select class="form-select" id="brand" name="brandId" required>
                                    <option value="">Chọn thương hiệu</option>
                                    <c:forEach items="${brands}" var="b">
                                        <option value="${b.brand_id}">${b.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="supplier" class="form-label required">
                                    <i class="fas fa-truck"></i> Nhà cung cấp
                                </label>
                                <select class="form-select" id="supplier" name="supplierId" required>
                                    <option value="">Chọn nhà cung cấp</option>
                                    <c:forEach items="${suppliers}" var="s">
                                        <option value="${s.supplierID}">${s.supplierName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="manufactureDate" class="form-label required">
                                    <i class="fas fa-calendar"></i> Ngày sản xuất
                                </label>
                                <input type="date" class="form-control" id="manufactureDate" name="manufactureDate" required>
                            </div>
                            <div class="col-md-6">
                                <label for="origin" class="form-label required">
                                    <i class="fas fa-globe"></i> Xuất xứ
                                </label>
                                <input type="text" class="form-control" id="origin" name="origin" required>
                            </div>
                        </div>

<<<<<<< HEAD
                            <div class="mb-3">
                                <label for="description" class="form-label">Description</label>
                                <textarea class="form-control" id="description" name="description" rows="4"></textarea>
                            </div>

                            <!-- Product Images Section -->
                            <h4 class="mt-4 mb-3">Product Images</h4>
                            <div id="imageContainer">
                                <div class="image-row">
                                    <div class="row">
                                        <div class="col-md-6">
                                            <label class="form-label required">Image</label>
                                            <input type="file" class="form-control" name="images[]" accept="image/*" required>
                                        </div>
                                        <div class="col-md-5">
                                            <label class="form-label">Is Main Image</label>
                                            <div class="form-check">
                                                <input class="form-check-input main-image" type="radio" name="mainImage" value="0" checked>
                                                <label class="form-check-label">Set as main image</label>
                                            </div>
                                        </div>
                                        <div class="col-md-1 d-flex align-items-end">
                                            <i class="fas fa-times remove-btn" onclick="removeImage(this)"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addImage()">
                                <i class="fas fa-plus"></i> Add More Images
                            </button>

                            <!-- Product Variants Section -->
                            <h4 class="mt-4 mb-3">Product Variants</h4>
                            <div id="variantContainer">
                                <div class="variant-row">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <label class="form-label required">Specification</label>
                                            <input type="text" class="form-control" name="specs[]" placeholder="e.g., Color: Red, Size: M" required>
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label required">Price ($)</label>
                                            <input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" required>
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label required">Stock</label>
                                            <input type="number" class="form-control" name="variantStocks[]" min="0" required>
                                        </div>
                                        <div class="col-md-2 d-flex align-items-end">
                                            <i class="fas fa-times remove-btn" onclick="removeVariant(this)"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addVariant()">
                                <i class="fas fa-plus"></i> Add More Variants
                            </button>

                            <!-- Product Specs Section -->
                            <h4 class="mt-4 mb-3">Product Specifications</h4>
                            <div id="specContainer">
                                <c:forEach begin="0" end="4" varStatus="status">
                                    <div class="row mb-2 spec-row">
                                        <div class="col-md-4">
                                            <label class="form-label required">Spec Type</label>
                                            <select class="form-select" name="specTypeIds[]">
                                                <option value="">Select Spec Type</option>
                                                <c:forEach items="${specTypes}" var="type">
                                                    <option value="${type.specTypeId}">${type.displayName}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label required">Spec Value</label>
                                            <input type="text" class="form-control" name="specValues[]" required>
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Display Order</label>
                                            <input type="number" class="form-control" name="displayOrders[]" min="1" value="${status.index + 1}">
                                        </div>
                                        <div class="col-md-2 d-flex align-items-end">
                                            <input type="hidden" name="variantIds[]" value="">
                                            <button type="button" class="btn btn-danger remove-spec-btn" onclick="removeSpec(this)">X</button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addSpec()">
                                <i class="fas fa-plus"></i> Thêm thông số
                            </button>

                            <!-- Ẩn template option để lấy bằng JS -->
                            <select id="specTypeTemplate" style="display:none">
                                <option value="">Select Spec Type</option>
                                <c:forEach items="${specTypes}" var="type">
                                    <option value="${type.specTypeId}">${type.displayName}</option>
                                </c:forEach>
                            </select>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save Product
                                </button>
                                <a href="manager-product" class="btn btn-secondary">
                                    <i class="fas fa-times"></i> Cancel
                                </a>
                            </div>
                        </form>
=======
                        <div class="mb-3">
                            <label for="description" class="form-label">
                                <i class="fas fa-align-left"></i> Mô tả sản phẩm
                            </label>
                            <textarea class="form-control" id="description" name="description" rows="4" placeholder="Nhập mô tả sản phẩm..."></textarea>
                        </div>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
                    </div>

                    <!-- Product Images Section -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-images"></i>
                            </div>
                            <h4>Hình ảnh sản phẩm</h4>
                        </div>
                        
                        <div id="imageContainer">
                            <div class="image-row">
                                <div class="row">
                                    <div class="col-md-6">
                                        <label class="form-label required">
                                            <i class="fas fa-image"></i> Ảnh
                                        </label>
                                        <input type="file" class="form-control" name="images[]" accept="image/*" required>
                                    </div>
                                    <div class="col-md-5">
                                        <label class="form-label">
                                            <i class="fas fa-star"></i> Ảnh chính
                                        </label>
                                        <div class="form-check">
                                            <input class="form-check-input main-image" type="radio" name="mainImage" value="0" checked>
                                            <label class="form-check-label">Đặt làm ảnh chính</label>
                                        </div>
                                    </div>
                                    <div class="col-md-1 d-flex align-items-end">
                                        <button type="button" class="remove-btn" onclick="removeImage(this)">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-primary" onclick="addImage()">
                            <i class="fas fa-plus"></i> Thêm ảnh
                        </button>
                    </div>

                    <!-- Product Variants Section -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-cogs"></i>
                            </div>
                            <h4>Biến thể sản phẩm</h4>
                        </div>
                        
                        <!-- Template for spec rows -->
                        <div id="specRowsTemplate" style="display:none">
                            <c:forEach items="${specTypes}" var="stype" varStatus="loop">
                                <div class="spec-row">
                                    <input type="hidden" name="specTypeIds[]" value="${stype.spec_type_id}">
                                    <input type="hidden" name="specVariantIndexes[]" value="__VARIANT_INDEX__" class="spec-variant-index">
                                    <span>${stype.display_name}</span>
                                    <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị">
                                    <input type="number" class="form-control" name="displayOrders[]" placeholder="Thứ tự" value="${loop.index + 1}" min="1" style="width:90px;">
                                </div>
                            </c:forEach>
                        </div>
                        
                        <div id="variantContainer">
                            <div class="variant-row">
                                <div class="row">
                                    <div class="col-md-4">
                                        <label class="form-label required">
                                            <i class="fas fa-list"></i> Thông số
                                        </label>
                                        <input type="text" class="form-control" name="specs[]" placeholder="VD: Màu đỏ, Size: M" required>
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label required">
                                            <i class="fas fa-dollar-sign"></i> Giá (VNĐ)
                                        </label>
                                        <input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" required>
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label required">
                                            <i class="fas fa-boxes"></i> Số lượng
                                        </label>
                                        <input type="number" class="form-control" name="variantStocks[]" min="0" required>
                                    </div>
                                    <div class="col-md-2 d-flex align-items-end">
                                        <button type="button" class="remove-btn" onclick="removeVariant(this)">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Product Specs for this variant -->
                                <div class="specs-container">
                                    <h6>
                                        <i class="fas fa-wrench"></i>
                                        Thông số kỹ thuật
                                    </h6>
                                    <c:forEach items="${specTypes}" var="stype" varStatus="loop">
                                        <div class="spec-row">
                                            <input type="hidden" name="specTypeIds[]" value="${stype.spec_type_id}">
                                            <input type="hidden" name="specVariantIndexes[]" value="0" class="spec-variant-index">
                                            <span>${stype.display_name}</span>
                                            <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị">
                                            <input type="number" class="form-control" name="displayOrders[]" placeholder="Thứ tự" value="${loop.index + 1}" min="1" style="width:90px;">
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-primary" onclick="addVariant()">
                            <i class="fas fa-plus"></i> Thêm biến thể
                        </button>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <div class="d-flex gap-3">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Lưu sản phẩm
                            </button>
                            <button type="button" class="btn btn-outline-primary" onclick="resetForm()">
                                <i class="fas fa-undo"></i> Đặt lại
                            </button>
                        </div>
                        <a href="manager-product" class="btn btn-secondary">
                            <i class="fas fa-times"></i> Hủy
                        </a>
                    </div>
                </form>
            </div>
        </div>


        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        
        <script>
            let imageIndex = 1;
            let variantIndex = 1;

            // Initialize form
            document.addEventListener('DOMContentLoaded', function() {
                // Set default manufacture date to today
                const today = new Date().toISOString().split('T')[0];
                document.getElementById('manufactureDate').value = today;
                
                // Initialize tooltips
                var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
                var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                    return new bootstrap.Tooltip(tooltipTriggerEl);
                });
            });

            // Add new image row
            function addImage() {
                const container = document.getElementById('imageContainer');
                const newImageRow = document.createElement('div');
                newImageRow.className = 'image-row fade-in';
                newImageRow.innerHTML = `
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label required">
                                <i class="fas fa-image"></i> Ảnh
                            </label>
                            <input type="file" class="form-control" name="images[]" accept="image/*" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">
                                <i class="fas fa-star"></i> Ảnh chính
                            </label>
                            <div class="form-check">
                                <input class="form-check-input main-image" type="radio" name="mainImage" value="${imageIndex}">
                                <label class="form-check-label">Đặt làm ảnh chính</label>
                            </div>
                        </div>
                        <div class="col-md-1 d-flex align-items-end">
                            <button type="button" class="remove-btn" onclick="removeImage(this)">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                `;
                container.appendChild(newImageRow);
                imageIndex++;
            }

            // Remove image row
            function removeImage(button) {
                const imageRow = button.closest('.image-row');
                const container = document.getElementById('imageContainer');
                
                // Don't allow removing the last image
                if (container.children.length <= 1) {
                    alert('At least one image is required');
                    return;
                }
                
                // Check if this was the main image
                const mainImageRadio = imageRow.querySelector('.main-image');
                const wasMainImage = mainImageRadio && mainImageRadio.checked;
                
                // Remove the row
                imageRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                setTimeout(() => {
                    imageRow.remove();
                    
                    // If we removed the main image, set the first remaining image as main
                    if (wasMainImage) {
                        const firstRadio = container.querySelector('.main-image');
                        if (firstRadio) {
                            firstRadio.checked = true;
                        }
                    }
                }, 300);
            }

            // Add new variant row
            function addVariant() {
                const container = document.getElementById('variantContainer');
                const specRowsTemplate = document.getElementById('specRowsTemplate');
                const newVariantRow = document.createElement('div');
                newVariantRow.className = 'variant-row fade-in';
                
                // Get the spec rows HTML and replace the variant index placeholder
                let specRowsHtml = specRowsTemplate.innerHTML.replace(/__VARIANT_INDEX__/g, variantIndex);
                
                newVariantRow.innerHTML = `
                    <div class="row">
                        <div class="col-md-4">
                            <label class="form-label required">
                                <i class="fas fa-list"></i> Thông số
                            </label>
                            <input type="text" class="form-control" name="specs[]" placeholder="e.g., Color: Blue, Size: L" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label required">
                                <i class="fas fa-dollar-sign"></i> Giá (VNĐ)
                            </label>
                            <input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label required">
                                <i class="fas fa-boxes"></i> Số lượng
                            </label>
                            <input type="number" class="form-control" name="variantStocks[]" min="0" required>
                        </div>
                        <div class="col-md-2 d-flex align-items-end">
                            <button type="button" class="remove-btn" onclick="removeVariant(this)">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                    
                    <!-- Product Specs for this variant -->
                    <div class="specs-container">
                        <h6>
                            <i class="fas fa-wrench"></i>
                            Thông số kỹ thuật
                        </h6>
                        ${specRowsHtml}
                    </div>
                `;
                container.appendChild(newVariantRow);
                variantIndex++;
            }

            // Remove variant row
            function removeVariant(button) {
                const variantRow = button.closest('.variant-row');
                const container = document.getElementById('variantContainer');
                
                // Don't allow removing the last variant
                if (container.children.length <= 1) {
                    alert('At least one variant is required');
                    return;
                }
                
                // Remove the row with animation
                variantRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                setTimeout(() => {
                    variantRow.remove();
                }, 300);
            }

            // Reset form
            function resetForm() {
                if (confirm('Are you sure you want to reset the form? All data will be lost.')) {
                    document.querySelector('form').reset();
                    
                    // Reset to default state - one image and one variant
                    const imageContainer = document.getElementById('imageContainer');
                    const variantContainer = document.getElementById('variantContainer');
                    
                    // Clear extra images
                    while (imageContainer.children.length > 1) {
                        imageContainer.removeChild(imageContainer.lastChild);
                    }
                    
                    // Clear extra variants
                    while (variantContainer.children.length > 1) {
                        variantContainer.removeChild(variantContainer.lastChild);
                    }
                    
                    // Reset counters
                    imageIndex = 1;
                    variantIndex = 1;
                    
                    // Set default manufacture date
                    const today = new Date().toISOString().split('T')[0];
                    document.getElementById('manufactureDate').value = today;
                    
                    // Ensure first image is marked as main
                    const firstMainImage = document.querySelector('.main-image');
                    if (firstMainImage) {
                        firstMainImage.checked = true;
                    }
                }
            }

<<<<<<< HEAD
            function addSpec() {
                const container = document.getElementById('specContainer');
                const newRow = document.createElement('div');
                newRow.className = 'row mb-2 spec-row';
                // Lấy option từ select ẩn
                var specTypeOptions = document.getElementById('specTypeTemplate').innerHTML;
                newRow.innerHTML = `
                    <div class="col-md-4">
                        <label class="form-label required">Spec Type</label>
                        <select class="form-select" name="specTypeIds[]">
                            ${specTypeOptions}
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label required">Spec Value</label>
                        <input type="text" class="form-control" name="specValues[]" required>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">Display Order</label>
                        <input type="number" class="form-control" name="displayOrders[]" min="1">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <input type="hidden" name="variantIds[]" value="">
                        <button type="button" class="btn btn-danger remove-spec-btn" onclick="removeSpec(this)">X</button>
                    </div>
                `;
                container.appendChild(newRow);
            }

            function removeSpec(btn) {
                const row = btn.closest('.spec-row');
                if (document.getElementsByClassName('spec-row').length > 1) {
                    row.remove();
                } else {
                    alert('At least one spec is required!');
                }
            }
=======
            // Form validation
            document.querySelector('form').addEventListener('submit', function(e) {
                // Check if at least one main image is selected
                const mainImageChecked = document.querySelector('input[name="mainImage"]:checked');
                if (!mainImageChecked) {
                    e.preventDefault();
                    alert('Please select a main image');
                    return false;
                }
                
                // Validate all required fields
                const requiredFields = document.querySelectorAll('[required]');
                let isValid = true;
                
                requiredFields.forEach(field => {
                    if (!field.value.trim()) {
                        field.classList.add('is-invalid');
                        isValid = false;
                    } else {
                        field.classList.remove('is-invalid');
                    }
                });
                
                if (!isValid) {
                    e.preventDefault();
                    alert('Please fill in all required fields');
                    return false;
                }
                
                // Show loading state
                const submitBtn = document.querySelector('button[type="submit"]');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
                submitBtn.disabled = true;
            });

            // Auto-resize textareas
            document.querySelectorAll('textarea').forEach(textarea => {
                textarea.addEventListener('input', function() {
                    this.style.height = 'auto';
                    this.style.height = (this.scrollHeight) + 'px';
                });
            });

            // Price and stock validation
            document.addEventListener('input', function(e) {
                if (e.target.type === 'number') {
                    if (e.target.name.includes('Price') && parseFloat(e.target.value) < 0) {
                        e.target.value = 0;
                    }
                    if (e.target.name.includes('Stock') && parseInt(e.target.value) < 0) {
                        e.target.value = 0;
                    }
                }
            });

            // Sidebar toggle for mobile
            function toggleSidebar() {
                const sidebar = document.getElementById('sidebar');
                const mainContent = document.getElementById('main-content');
                sidebar.classList.toggle('collapsed');
                mainContent.classList.toggle('expanded');
            }

            // Add fade-out animation CSS
            const style = document.createElement('style');
            style.textContent = `
                @keyframes fadeOut {
                    from {
                        opacity: 1;
                        transform: translateY(0);
                    }
                    to {
                        opacity: 0;
                        transform: translateY(-20px);
                    }
                }
                
                .is-invalid {
                    border-color: var(--danger) !important;
                    box-shadow: 0 0 0 0.2rem rgba(239, 68, 68, 0.25) !important;
                }
            `;
            document.head.appendChild(style);
>>>>>>> 53a6731797939c104f323970e1723902713a3828
        </script>
    </body>
</html>                                                                                                                                     