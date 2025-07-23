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
        <link rel="stylesheet" href="css/pcconfig.css">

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
                    <a href="productList" class="btn btn-danger" style="background-color: #D10024; border:none; font-weight:600;">
                        <i class="fa fa-arrow-left me-2"></i> Về trang chủ
                    </a>
                </div>
                <!-- Bộ lọc mới -->
                <form class="row g-2 mb-3" method="get" action="pc-config">
                    <div class="col-md-3">
                        <select class="form-select" name="specTypeId">
                            <option value="">Tất cả loại linh kiện</option>
                            <c:forEach var="type" items="${specTypes}">
                                <c:if test="${type.spec_type_id >= 1 && type.spec_type_id <= 9}">
                                    <option value="${type.spec_type_id}" ${specTypeId == type.spec_type_id ? 'selected' : ''}>${type.display_name}</option>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <input type="number" class="form-control" name="minPrice" placeholder="Giá tối thiểu" value="${minPrice != null ? minPrice : ''}">
                    </div>
                    <div class="col-md-2">
                        <input type="number" class="form-control" name="maxPrice" placeholder="Giá tối đa" value="${maxPrice != null ? maxPrice : ''}">
                    </div>
                    <div class="col-md-3">
                        <select class="form-select" name="sort">
                            <option value="" ${empty sort ? 'selected' : ''}>Sắp xếp</option>
                            <option value="price_asc" ${sort == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
                            <option value="price_desc" ${sort == 'price_desc' ? 'selected' : ''}>Giá giảm dần</option>
                            <option value="name_az" ${sort == 'name_az' ? 'selected' : ''}>Tên A-Z</option>
                        </select>
                    </div>
                    <div class="col-md-2 d-flex gap-2">
                        <button type="submit" class="btn btn-primary w-100">Lọc</button>
                        <a href="pc-config" class="btn btn-outline-secondary w-100">Xóa bộ lọc</a>
                    </div>
                </form>
                <!-- Hiển thị sản phẩm đã lọc -->
                <c:choose>
                    <c:when test="${isAll}">
                        <c:forEach var="type" items="${specTypes}">
                            <c:if test="${type.spec_type_id >= 1 && type.spec_type_id <= 9}">
                                <div class="spec-type-box mb-5">
                                    <h3 class="mb-3" style="color: #D10024;">${type.display_name}</h3>
                                    <div class="product-grid">
                                        <c:choose>
                                            <c:when test="${empty productsBySpecType[type.spec_type_id]}">
                                                <p class="text-secondary">Không có sản phẩm cho loại linh kiện này.</p>
                                            </c:when>
                                            <c:otherwise>
                                                <c:forEach var="product" items="${productsBySpecType[type.spec_type_id]}">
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
                                </div>
                            </c:if>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="product-grid mt-4">
                            <c:choose>
                                <c:when test="${empty filteredProducts}">
                                    <p class="text-secondary">Không có sản phẩm phù hợp.</p>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="product" items="${filteredProducts}">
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
                    </c:otherwise>
                </c:choose>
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