<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Build Your PC - ZoneTech</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary-color: #D10024;
                --primary-hover: #b3001f;
                --background-color: #f0f2f5;
                --card-background: #ffffff;
                --text-primary: #1e293b;
                --text-secondary: #64748b;
                --border-color: #dee2e6;
            }
            body {
                background-color: var(--background-color);
                font-family: 'Poppins', sans-serif;
                height: 100vh;
                overflow: hidden;
            }
            .main-container {
                display: flex;
                height: 100vh;
            }
            .sidebar {
                width: 450px;
                background-color: var(--card-background);
                border-right: 1px solid var(--border-color);
                display: flex;
                flex-direction: column;
                padding: 1.5rem;
            }
            .content-area {
                flex-grow: 1;
                padding: 1.5rem;
                overflow-y: auto;
            }
            .product-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
                gap: 1.5rem;
            }
            .product-card {
                background: var(--card-background);
                border-radius: 8px;
                border: 1px solid var(--border-color);
                transition: all 0.3s ease;
            }
            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            }
            .product-card-img {
                height: 200px;
                padding: 1rem;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .product-card-img img {
                max-width: 100%;
                max-height: 100%;
                object-fit: contain;
            }
            .product-card-body {
                padding: 1rem;
                border-top: 1px solid var(--border-color);
            }
            .product-card-name {
                font-weight: 600;
                font-size: 0.95rem;
                height: 45px;
                overflow: hidden;
            }
            .product-card-price {
                font-weight: 700;
                color: var(--primary-color);
                font-size: 1.25rem;
            }
            .selected-items-list {
                flex-grow: 1;
                overflow-y: auto;
                margin-right: -1.5rem;
                padding-right: 1.5rem;
            }
            .selected-item {
                display: flex;
                align-items: center;
                gap: 1rem;
                padding: 0.75rem;
                border-radius: 6px;
            }
            .selected-item:nth-child(even) {
                background-color: #f8f9fa;
            }
            .selected-item-img {
                width: 50px;
                height: 50px;
                object-fit: contain;
            }
            .btn-remove {
                background: transparent;
                border: none;
                color: #dc3545;
                padding: 0.5rem;
                border-radius: 50%;
            }
            .btn-remove:hover {
                background: #f8d7da;
            }
            .summary {
                padding-top: 1.5rem;
                border-top: 1px solid var(--border-color);
            }
            .search-bar {
                position: sticky;
                top: 0;
                background: var(--background-color);
                padding: 1rem 0;
                z-index: 10;
            }
            .btn.btn-primary, .btn.btn-danger, .btn.btn-outline-primary, .btn.btn-sm.btn-outline-primary {
                background-color: #D10024 !important;
                border-color: #D10024 !important;
                color: #fff !important;
            }
            .btn.btn-outline-primary, .btn.btn-sm.btn-outline-primary {
                background-color: #fff !important;
                color: #D10024 !important;
            }
            .btn.btn-outline-primary:hover, .btn.btn-sm.btn-outline-primary:hover {
                background-color: #D10024 !important;
                color: #fff !important;
            }
            .btn[disabled], .btn:disabled {
                background-color: #f8d7da !important;
                color: #fff !important;
                border-color: #f8d7da !important;
            }
        </style>
    </head>
    <body>
        <div class="main-container">
            <!-- Sidebar for Selected Components -->
            <aside class="sidebar">
                <h2 class="h4">Cấu hình của bạn</h2>
                <p class="text-secondary mb-3">Các linh kiện bạn đã chọn.</p>
                <div class="selected-items-list">
                    <c:choose>
                        <c:when test="${empty selectedComponents}">
                            <div class="d-flex flex-column align-items-center justify-content-center h-100 text-secondary">
                                <i class="fas fa-microchip fa-3x mb-3"></i>
                                <p>Cấu hình của bạn đang trống.</p>
                                <p>Hãy thêm linh kiện từ danh sách.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${selectedComponents}" varStatus="status">
                                <div class="selected-item">
                                    <img src="${item.mainImage.image_url}" class="selected-item-img" alt="${item.name}">
                                    <div class="flex-grow-1">
                                        <div class="small fw-bold">${item.name}</div>
                                        <div class="small text-primary fw-bold">
                                            <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                        </div>
                                    </div>
                                    <form action="pc-config" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="index" value="${status.index}">
                                        <button type="submit" class="btn-remove" title="Xóa"><i class="fas fa-trash-alt"></i></button>
                                    </form>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="summary">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <span class="h5 mb-0">Tổng cộng:</span>
                        <span class="h4 mb-0 text-primary">
                            <fmt:formatNumber value="${totalPrice}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                        </span>
                    </div>
                    <button class="btn btn-primary w-100 fw-bold" ${empty selectedComponents ? 'disabled' : ''}>
                        <i class="fas fa-shopping-cart me-2"></i> Thêm vào giỏ hàng
                    </button>
                </div>
            </aside>

            <!-- Main Content Area for Available Components -->
            <main class="content-area">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="h4 mb-0">Chọn linh kiện cho PC của bạn</h1>
                    <a href="HomePage.jsp" class="btn btn-danger" style="background-color: #D10024; border:none; font-weight:600;">
                        <i class="fa fa-arrow-left me-2"></i> Về trang chủ
                    </a>
                </div>
                <form class="row g-2 mb-3" method="get" action="pc-config">
                    <div class="col-md-3">
                        <select class="form-select" name="sort">
                            <option value="" ${empty sort ? 'selected' : ''}>Sắp xếp</option>
                            <option value="price_asc" ${sort == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
                            <option value="price_desc" ${sort == 'price_desc' ? 'selected' : ''}>Giá giảm dần</option>
                            <option value="name_az" ${sort == 'name_az' ? 'selected' : ''}>Tên A-Z</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <input type="number" class="form-control" name="minPrice" placeholder="Giá tối thiểu" value="${minPrice != null ? minPrice : ''}">
                    </div>
                    <div class="col-md-3">
                        <input type="number" class="form-control" name="maxPrice" placeholder="Giá tối đa" value="${maxPrice != null ? maxPrice : ''}">
                    </div>
                    <div class="col-md-3">
                        <button type="submit" class="btn btn-primary w-100">Lọc</button>
                    </div>
                </form>
                <p class="text-secondary">Chọn sản phẩm từ danh mục để xây dựng PC của bạn.</p>
                <div class="search-bar">
                     <input type="text" id="searchInput" class="form-control" placeholder="Tìm kiếm linh kiện...">
                </div>
               
                <div class="product-grid mt-4">
                    <c:choose>
                        <c:when test="${empty availableComponents}">
                            <p class="text-secondary">Không có linh kiện nào trong danh mục này.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="product" items="${availableComponents}">
                                <div class="product-card">
                                    <div class="product-card-img">
                                        <img src="${product.mainImage.image_url}" alt="${product.name}">
                                    </div>
                                    <div class="product-card-body d-flex flex-column">
                                        <div class="product-card-name" title="${product.name}">${product.name}</div>
                                        <div class="mt-auto">
                                            <div class="product-card-price mb-3">
                                                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                            </div>
                                            <form action="pc-config" method="post">
                                                <input type="hidden" name="action" value="add">
                                                <input type="hidden" name="productId" value="${product.product_id}">
                                                <button type="submit" class="btn btn-sm btn-outline-primary w-100">
                                                    <i class="fas fa-plus"></i> Thêm vào cấu hình
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </main>
        </div>

        <script>
            document.getElementById('searchInput').addEventListener('keyup', function() {
                let filter = this.value.toUpperCase();
                let cards = document.querySelectorAll('.product-card');
                cards.forEach(card => {
                    let name = card.querySelector('.product-card-name').textContent.toUpperCase();
                    if (name.includes(filter)) {
                        card.style.display = "";
                    } else {
                        card.style.display = "none";
                    }
                });
            });
        </script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 