<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Quản lý sản phẩm theo Banner</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
                <style>
                    .container-flex {
                        display: flex;
                        gap: 32px;
                        margin-top: 32px;
                    }

                    .banner-info {
                        flex: 1;
                        background: #fff;
                        border-radius: 16px;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                        padding: 32px;
                    }

                    .product-list {
                        flex: 2;
                        background: #fff;
                        border-radius: 16px;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                        padding: 32px;
                    }

                    .product-img {
                        width: 80px;
                        height: 80px;
                        object-fit: cover;
                        border-radius: 8px;
                        border: 1px solid #e2e8f0;
                    }
                </style>
            </head>

            <body style="background: #f8fafc;">
                <div class="container container-flex">
                    <!-- Banner Info -->
                    <div class="banner-info">
                        <h3><i class="fas fa-flag"></i> Thông tin Banner</h3>
                        <hr>
                        <c:if test="${not empty banner}">
                            <div class="mb-3">
                                <strong>Tên banner:</strong> ${banner.name}
                            </div>
                            <div class="mb-3">
                                <strong>Ảnh:</strong><br>
                                <img src="${pageContext.request.contextPath}/${banner.image_url}" alt="Banner Image"
                                    style="max-width: 200px; border-radius: 8px; border: 1px solid #e2e8f0;" />
                            </div>
                            <div class="mb-3">
                                <strong>Đường dẫn:</strong> <a href="${banner.target_url}"
                                    target="_blank">${banner.target_url}</a>
                            </div>
                            <div class="mb-3">
                                <strong>Vị trí:</strong> ${banner.position}
                            </div>
                            <div class="mb-3">
                                <strong>Thời gian:</strong>
                                <fmt:formatDate value="${banner.start_date}" pattern="dd/MM/yyyy HH:mm" /> -
                                <fmt:formatDate value="${banner.end_date}" pattern="dd/MM/yyyy HH:mm" />
                            </div>
                            <div class="mb-3">
                                <strong>Trạng thái:</strong>
                                <c:choose>
                                    <c:when test="${banner.is_active}">
                                        <span class="badge bg-success">Đang hoạt động</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">Tạm ngừng</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </c:if>
                    </div>
                    <!-- Product List -->
                    <div class="product-list">
                        <h3><i class="fas fa-box"></i> Sản phẩm gán với banner</h3>
                        <hr>
                        <c:if test="${not empty bannerProducts}">
                            <table class="table table-bordered align-middle">
                                <thead>
                                    <tr>
                                        <th>Ảnh</th>
                                        <th>Tên sản phẩm</th>
                                        <th>Giá</th>
                                        <th>Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="product" items="${bannerProducts}">
                                        <tr>
                                            <td><img class="product-img" src="${product.mainImage.image_url}"
                                                    alt="${product.name}" /></td>
                                            <td>${product.name}</td>
                                            <td>
                                                <fmt:formatNumber value="${product.price}" type="number"
                                                    minFractionDigits="0" /> đ
                                            </td>
                                            <td>
                                                <form action="remove-banner-product" method="post"
                                                    style="display:inline;">
                                                    <input type="hidden" name="banner_id" value="${banner.banner_id}" />
                                                    <input type="hidden" name="product_id"
                                                        value="${product.product_id}" />
                                                    <button type="submit" class="btn btn-danger btn-sm"><i
                                                            class="fas fa-trash"></i> Xóa</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:if>
                        <c:if test="${empty bannerProducts}">
                            <div class="alert alert-info">Chưa có sản phẩm nào được gán với banner này.</div>
                        </c:if>
                        <hr>
                        <h5>Lọc sản phẩm</h5>
                        <form method="get" action="manage-banner-products" class="row g-2 mb-3">
                            <input type="hidden" name="banner_id" value="${banner.banner_id}" />
                            <div class="col-md-4">
                                <select name="brand_id" class="form-select">
                                    <option value="">-- Chọn hãng --</option>
                                    <c:forEach var="brand" items="${brands}">
                                        <option value="${brand.brand_id}" <c:if
                                            test="${selectedBrandId == brand.brand_id}">selected</c:if>>${brand.name}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <select name="supplier_id" class="form-select">
                                    <option value="">-- Chọn nhà cung cấp --</option>
                                    <c:forEach var="supplier" items="${suppliers}">
                                        <option value="${supplier.supplierID}" <c:if
                                            test="${selectedSupplierId == supplier.supplierID}">selected</c:if>
                                            >${supplier.supplierName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <input type="text" name="product_name" class="form-control" placeholder="Tìm theo tên"
                                    value="${productName != null ? productName : ''}" />
                            </div>
                            <div class="col-md-1">
                                <button type="submit" class="btn btn-primary w-100"><i
                                        class="fas fa-search"></i></button>
                            </div>
                        </form>
                        <h5>Chọn sản phẩm để gán vào banner</h5>
                        <form action="add-multi-banner-product" method="post">
                            <input type="hidden" name="banner_id" value="${banner.banner_id}" />
                            <div class="row">
                                <c:forEach var="product" items="${allProducts}">
                                    <div class="col-md-3 mb-4">
                                        <div class="card h-100 ${bannerProductIds.contains(product.product_id) ? 'border-danger' : ''}"
                                            style="border-width:2px;">
                                            <img src="${product.mainImage.image_url}" class="card-img-top"
                                                alt="${product.name}" style="height:180px;object-fit:cover;">
                                            <div class="card-body">
                                                <h6 class="card-title">${product.name}</h6>
                                                <div>
                                                    <span class="text-danger fw-bold">
                                                        <fmt:formatNumber value="${product.price}" type="number"
                                                            minFractionDigits="0" /> đ
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="card-footer bg-white border-0 text-center">
                                                <input type="checkbox" name="product_id"
                                                    value="${product.product_id}" />
                                                <label>Chọn</label>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <div class="text-end">
                                <button type="submit" class="btn btn-primary">Lưu các sản phẩm đã chọn</button>
                            </div>
                        </form>
                    </div>
                </div>
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>