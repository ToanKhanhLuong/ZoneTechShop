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
                    <button id="addToCartPCConfig" class="btn btn-primary w-100 fw-bold" ${empty selectedComponents ? 'disabled' : ''}>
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
                    <div class="col-md-3">
                        <select class="form-select" name="brandId">
                            <option value="">Tất cả thương hiệu</option>
                            <c:forEach var="brand" items="${brands}">
                                <option value="${brand.brand_id}" ${brandId == brand.brand_id ? 'selected' : ''}> ${brand.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <input type="text" class="form-control" name="minPrice" id="minPrice" placeholder="Giá tối thiểu" value="${minPrice != null ? minPrice : ''}" oninput="formatNumberInput(this)">
                    </div>
                    <div class="col-md-2">
                        <input type="text" class="form-control" name="maxPrice" id="maxPrice" placeholder="Giá tối đa" value="${maxPrice != null ? maxPrice : ''}" oninput="formatNumberInput(this)">
                    </div>
                    <div class="col-md-2">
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
                                                            <div class="product-card-brand text-secondary small mb-1">Nhãn hiệu: ${product.brand.name}</div>
                                                            <div class="mt-auto">
                                                                <div class="product-card-price mb-3">
                                                                    <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                                                </div>
                                                                <form action="pc-config" method="post">
                                                                    <input type="hidden" name="action" value="add">
                                                                    <input type="hidden" name="productId" value="${product.product_id}">
                                                                    <a href="DetailProductControl?product_id=${product.product_id}" class="btn btn-outline-primary">Xem chi tiết</a>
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
                                                <div class="product-card-brand text-secondary small mb-1">Nhãn hiệu: ${product.brand.name}</div>
                                                <div class="mt-auto">
                                                    <div class="product-card-price mb-3">
                                                        <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                                                    </div>
                                                    <form action="pc-config" method="post">
                                                        <input type="hidden" name="action" value="add">
                                                        <input type="hidden" name="productId" value="${product.product_id}">
                                                        <a href="DetailProductControl?product_id=${product.product_id}" class="btn btn-outline-primary">Xem chi tiết</a>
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
            function formatNumberInput(input) {
                let value = input.value.replace(/,/g, '');
                if (!isNaN(value) && value !== '') {
                    input.value = Number(value).toLocaleString('en-US');
                } else if (value === '') {
                    input.value = '';
                } else {
                    input.value = input.value.replace(/[^\d,]/g, '');
                }
            }
            // Khi submit form, loại bỏ dấu phẩy trước khi gửi
            const filterForm = document.querySelector('form.row.g-2.mb-3');
            if (filterForm) {
                filterForm.addEventListener('submit', function(e) {
                    const minPriceInput = document.getElementById('minPrice');
                    const maxPriceInput = document.getElementById('maxPrice');
                    if (minPriceInput) {
                        minPriceInput.value = minPriceInput.value.replace(/,/g, '');
                    }
                    if (maxPriceInput) {
                        maxPriceInput.value = maxPriceInput.value.replace(/,/g, '');
                    }
                });
            }


// Xử lý sự kiện thêm sản phẩm vào giỏ hàng
            var addToCartBtn = document.getElementById('addToCartPCConfig');
            if (addToCartBtn) {
                addToCartBtn.addEventListener('click', function (e) {
                    e.preventDefault(); // Ngừng hành động mặc định của nút

                    // Tạo mảng selectedIds từ các linh kiện được chọn
                    var selectedIds = [
            <c:forEach var="item" items="${selectedComponents}" varStatus="status">
                ${item.product_id}<c:if test="${!status.last}">,</c:if>
            </c:forEach>
                    ];

                    // Kiểm tra xem người dùng đã chọn linh kiện chưa
                    if (selectedIds.length === 0 || (selectedIds.length === 1 && !selectedIds[0])) {
                        Swal.fire({
                            title: "Chưa có linh kiện!",
                            text: "Vui lòng chọn linh kiện trước khi thêm vào giỏ hàng.",
                            icon: "warning"
                        });
                        return;
                    }

                    // Gửi yêu cầu AJAX cho từng sản phẩm được chọn
                    var successCount = 0;
                    var errorCount = 0;
                    var requests = selectedIds.map(function (productId) {
                        return $.ajax({
                            url: 'CartControl', // URL của servlet CartControl
                            type: 'POST',
                            data: {
                                action: 'add',
                                productId: productId,
                                quantity: 1 // Số lượng mặc định là 1
                            },
                            dataType: 'json',
                            success: function (response) {
                                if (response.status === "success") {
                                    successCount++; // Đếm số lần thêm thành công
                                } else {
                                    errorCount++; // Đếm số lần xảy ra lỗi
                                }
                            },
                            error: function (xhr, status, error) {
                                // Xử lý lỗi đăng nhập nếu người dùng chưa đăng nhập
                                if (xhr.status === 401 || xhr.status === 403) {
                                    Swal.fire({
                                        title: "Bạn cần đăng nhập!",
                                        text: "Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.",
                                        icon: "warning",
                                        confirmButtonText: "Đăng nhập",
                                        showCancelButton: true,
                                        cancelButtonText: "Hủy"
                                    }).then((result) => {
                                        if (result.isConfirmed) {
                                            window.location.href = "Login.jsp"; // Chuyển hướng đến trang đăng nhập
                                        }
                                    });
                                } else {
                                    errorCount++; // Đếm số lỗi ngoài lỗi đăng nhập
                                }
                            }
                        });
                    });

                    // Sau khi tất cả các yêu cầu AJAX hoàn tất
                    $.when.apply($, requests).then(function () {
                        // Hiển thị thông báo sau khi hoàn tất
                        if (successCount > 0) {
                            Swal.fire({
                                title: "Thành công!",
                                text: "Đã thêm cấu hình vào giỏ hàng.",
                                icon: "success",
                                timer: 2000,
                                showConfirmButton: false
                            });
                        } else if (errorCount > 0) {
                            Swal.fire({
                                title: "Lỗi!",
                                text: "Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.",
                                icon: "error"
                            });
                        }
                    });
                });
            }

        </script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 