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

            .main-content {
                margin-left: 280px;
                padding: 24px;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                min-height: 100vh;
            }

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

    <body>
        <!-- Sidebar -->
        <div class="sidebar" id="sidebar">
            <div class="sidebar-header">
                <h3>
                    <div class="header-icon">
                        <i class="fas fa-cog"></i>
                    </div>
                    Sale Manager
                </h3>
            </div>
            <nav class="sidebar-nav">
                <a href="discount-management">
                    <i class="fas fa-percentage"></i>
                    Quản Lí Discount
                </a>
                <a href="banner-management">
                    <i class="fas fa-image"></i>
                    Quản lí Banner
                </a>
                <a href="manage-banner-products" class="active">
                    <i class="fas fa-box"></i>
                    Quản lý sản phẩm theo Banner
                </a>
                <a href="manager-news"><i class="fas fa-list"></i> Danh sách tin tức</a>
                <a href="category-list"><i class="fas fa-list"></i> Danh sách danh mục</a>
            </nav>
        </div>
        <!-- Main Content -->
        <div class="main-content" id="main-content">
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
                                                <input type="hidden" name="banner_id"
                                                       value="${banner.banner_id}" />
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
                                                test="${selectedBrandId == brand.brand_id}">selected</c:if>
                                            >${brand.name}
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
                            <input type="text" name="product_name" class="form-control"
                                   placeholder="Tìm theo tên" value="${productName != null ? productName : ''}" />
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
                                    <div class="card h-100 <c:if test="
                                          ${allProductIdsInAnyBanner.contains(product.product_id)}">border-danger
                                         </c:if>" style="border-width:2px;">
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
                                        <c:if test="${allProductIdsInAnyBanner.contains(product.product_id)}">
                                            <div class="text-danger small mt-2">Đã thuộc một banner khác</div>
                                        </c:if>
                                        <div class="card-footer bg-white border-0 text-center">
                                            <input type="checkbox" name="product_id"
                                                   value="${product.product_id}" <c:if
                                                       test="${allProductIdsInAnyBanner.contains(product.product_id)}">disabled
                                                       onclick="alert('Sản phẩm đã được thêm vào một banner khác!')"</c:if>
                                                       />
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
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>

</html>