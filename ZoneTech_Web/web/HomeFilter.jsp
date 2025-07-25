<%-- 
    Document   : HomeFilter
    Created on : Jun 14, 2025, 10:33:44 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Product Filter - ZoneTech</title>

        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>

        <!-- nouislider -->
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css"/>

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>
        <link type="text/css" rel="stylesheet" href="css/homefilter.css"/>

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css"/>

        <link rel="stylesheet" href="css/homefilter.css">


    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- Page Title -->
                <div class="page-title">
                    <h2>Tìm Kiếm Sản Phẩm</h2>
                    <p>Lọc và tìm kiếm sản phẩm phù hợp với nhu cầu của bạn</p>
                </div>

                <!-- row -->
                <div class="row">
                    <!-- Left Sidebar - Filters -->
                    <div class="col-md-3">
                        <form action="home-filter" method="GET">
                            <div class="filter-section">
                                <h4>Danh Mục</h4>
                                <select class="form-select" name="category" id="categoryFilter">
                                    <option value="">Tất cả danh mục</option>
                                    <c:forEach items="${categories}" var="cat">
                                        <option value="${cat.category_id}" ${selectedCategory == cat.category_id ? 'selected' : ''}>
                                            ${cat.name}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Thương Hiệu</h4>
                                <select class="form-select" name="brand" id="brandFilter">
                                    <option value="">Tất cả thương hiệu</option>
                                    <c:forEach items="${brands}" var="brand">
                                        <option value="${brand.brand_id}" ${selectedBrand == brand.brand_id ? 'selected' : ''}>
                                            ${brand.name}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Nhà Cung Cấp</h4>
                                <select class="form-select" name="supplier" id="supplierFilter">
                                    <option value="">Tất cả nhà cung cấp</option>
                                    <c:forEach items="${suppliers}" var="supplier">
                                        <option value="${supplier.supplierID}" ${selectedSupplier == supplier.supplierID ? 'selected' : ''}>
                                            ${supplier.supplierName}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Khoảng Giá</h4>
                                <div class="price-range">
                                    <select class="form-select" name="price" id="priceFilter">
                                        <option value="">Tất cả mức giá</option>
                                        <option value="0-10000000" ${selectedPrice == '0-10000000' ? 'selected' : ''}>Dưới 10 triệu</option>
                                        <option value="10000000-20000000" ${selectedPrice == '10000000-20000000' ? 'selected' : ''}>10 - 20 triệu</option>
                                        <option value="20000000-30000000" ${selectedPrice == '20000000-30000000' ? 'selected' : ''}>20 - 30 triệu</option>
                                        <option value="30000000-999999999" ${selectedPrice == '30000000-999999999' ? 'selected' : ''}>Trên 30 triệu</option>
                                    </select>
                                </div>

                                <button type="submit" class="btn btn-primary mt-3">Áp Dụng Bộ Lọc</button>

                                <div class="reset-filters">
                                    <a href="home-filter">Xóa Tất Cả Bộ Lọc</a>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Right Content - Products -->
                    <div class="col-md-9">
                        <!-- Search Box -->
                        <form action="home-filter" method="get" style="position: relative; margin-bottom: 20px;">
                            <input type="text" id="searchInput" name="txt" value="${param.txt}" placeholder="Tìm kiếm sản phẩm..." class="form-control" style="padding-right: 40px;">
                            <button type="submit" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); border: none; background: none;">
                                <i class="fa fa-search" style="color: #D10024;"></i>
                            </button>
                        </form>
                        <form action="home-filter" method="GET" id="sortForm">
                            <div class="sort-section mb-3">
                                <select class="form-select" name="sort" id="sortFilter" onchange="submitSortForm()">
                                    <option value="">Sắp xếp theo</option>
                                    <option value="price_asc" ${selectedSort == 'price_asc' ? 'selected' : ''}>Giá: Thấp đến cao</option>
                                    <option value="price_desc" ${selectedSort == 'price_desc' ? 'selected' : ''}>Giá: Cao đến thấp</option>
                                    <option value="name_asc" ${selectedSort == 'name_asc' ? 'selected' : ''}>Tên: A-Z</option>
                                    <option value="name_desc" ${selectedSort == 'name_desc' ? 'selected' : ''}>Tên: Z-A</option>
                                </select>
                            </div>
                            <!-- Hidden fields to maintain other filter values -->
                            <input type="hidden" name="category" value="${selectedCategory}">
                            <input type="hidden" name="brand" value="${selectedBrand}">
                            <input type="hidden" name="supplier" value="${selectedSupplier}">
                            <input type="hidden" name="price" value="${selectedPrice}">
                        </form>
                        <c:choose>
                            <c:when test="${not empty listProducts}">
                                <div class="product-grid">
                                    <c:forEach items="${listProducts}" var="product">
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="${product.mainImage.image_url}" alt="${product.name}">
                                                <div class="product-label">
                                                    <%-- Add sale/new labels based on product data if available --%>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">${product.category.name}</p>
                                                <h3 class="product-name">${product.name}</h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/> ₫
                                                </h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <form action="compare" method="post" style="display:inline;">
                                                        <input type="hidden" name="productId" value="${product.product_id}" />
                                                        <button type="submit" class="btn btn-warning btn-sm">So sánh</button>
                                                    </form>
                                                </div>
                                            </div>
                                            <div class="product-actions">
                                                <a href="DetailProductControl?product_id=${product.product_id}" class="btn btn-outline-primary">Xem chi tiết</a>
                                                <button class="add-to-cart-btn btn btn-danger" data-product-id="${product.product_id}">
                                                    <i class="fa fa-shopping-cart"></i> Thêm vào giỏ
                                                </button>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="no-products">
                                    <div class="no-products-icon">🔍</div>
                                    <h3>Không tìm thấy sản phẩm nào</h3>
                                    <p>Rất tiếc, không có sản phẩm nào phù hợp với bộ lọc của bạn.</p>
                                    <p>Vui lòng thử:</p>
                                    <ul style="list-style: none; padding: 0; margin-bottom: 20px;">
                                        <li>• Điều chỉnh lại các bộ lọc</li>
                                        <li>• Xóa bớt điều kiện tìm kiếm</li>
                                        <li>• Thử tìm kiếm với từ khóa khác</li>
                                    </ul>
                                    <a href="home-filter" class="btn-back">Xóa Tất Cả Bộ Lọc</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <!-- PHÂN TRANG -->
                        <div class="d-flex justify-content-center my-4">
                            <nav aria-label="Page navigation">
                                <ul class="pagination">
                                    <c:if test="${page > 1}">
                                        <li class="page-item">
                                            <a class="page-link" href="?category=${param.category}&brand=${param.brand}&supplier=${param.supplier}&price=${param.price}&sort=${param.sort}&txt=${param.txt}&page=${page-1}" aria-label="Previous">
                                                <span aria-hidden="true">&laquo;</span>
                                            </a>
                                        </li>
                                    </c:if>
                                    <c:forEach begin="1" end="${totalPage}" var="i">
                                        <li class="page-item ${i == page ? 'active' : ''}">
                                            <a class="page-link" href="?category=${param.category}&brand=${param.brand}&supplier=${param.supplier}&price=${param.price}&sort=${param.sort}&txt=${param.txt}&page=${i}">${i}</a>
                                        </li>
                                    </c:forEach>
                                    <c:if test="${page < totalPage}">
                                        <li class="page-item">
                                            <a class="page-link" href="?category=${param.category}&brand=${param.brand}&supplier=${param.supplier}&price=${param.price}&sort=${param.sort}&txt=${param.txt}&page=${page+1}" aria-label="Next">
                                                <span aria-hidden="true">&raquo;</span>
                                            </a>
                                        </li>
                                    </c:if>
                                </ul>
                            </nav>
                        </div>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->

        <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
                                    // Khởi tạo Choices cho các select form
                                    document.querySelectorAll('.form-select').forEach(function (select) {
                                        new Choices(select, {
                                            searchEnabled: false, // Tắt tính năng tìm kiếm
                                            shouldSort: false, // Tắt tính năng sắp xếp
                                            position: 'bottom', // Hiển thị các lựa chọn ở dưới
                                            classNames: {
                                                containerOuter: 'choices sort-choices',
                                                containerInner: 'choices__inner',
                                                input: 'choices__input',
                                                inputCloned: 'choices__input--cloned',
                                                list: 'choices__list',
                                                listItems: 'choices__list--multiple',
                                                listSingle: 'choices__list--single',
                                                listDropdown: 'choices__list--dropdown',
                                                item: 'choices__item',
                                                itemSelectable: 'choices__item--selectable',
                                                itemDisabled: 'choices__item--disabled',
                                                itemChoice: 'choices__item--choice',
                                                placeholder: 'choices__placeholder',
                                                group: 'choices__group',
                                                groupHeading: 'choices__heading',
                                                button: 'choices__button',
                                                activeState: 'is-active',
                                                focusState: 'is-focused',
                                                openState: 'is-open',
                                                disabledState: 'is-disabled',
                                                highlightedState: 'is-highlighted',
                                                selectedState: 'is-selected'
                                            }
                                        });
                                    });

// Hàm gửi form khi sắp xếp
                                    function submitSortForm() {
                                        const sortSelect = document.getElementById('sortFilter');

                                        // Thêm hiệu ứng loading khi gửi form
                                        sortSelect.style.opacity = '0.7';
                                        sortSelect.style.pointerEvents = 'none';

                                        // Gửi form
                                        document.getElementById('sortForm').submit();

                                        // Đặt lại hiệu ứng sau 1 giây nếu việc gửi form không thành công
                                        setTimeout(() => {
                                            sortSelect.style.opacity = '1';
                                            sortSelect.style.pointerEvents = 'auto';
                                        }, 1000);
                                    }

// Thêm hiệu ứng hoạt hình khi trang tải xong
                                    document.addEventListener('DOMContentLoaded', function () {
                                        const sortSection = document.querySelector('.sort-section');

                                        // Đặt ban đầu opacity và vị trí
                                        sortSection.style.opacity = '0';
                                        sortSection.style.transform = 'translateY(-10px)';

                                        // Thêm hiệu ứng khi trang được tải
                                        setTimeout(() => {
                                            sortSection.style.transition = 'all 0.3s ease';
                                            sortSection.style.opacity = '1';
                                            sortSection.style.transform = 'translateY(0)';
                                        }, 100);
                                    });


        </script>

        <script>
            // Lắng nghe sự kiện click của nút "Add to Cart"
            $(document).ready(function () {
                $('.add-to-cart-btn').on('click', function (e) {
                    e.preventDefault();  // Ngừng hành động mặc định của nút
                    var productId = $(this).data('product-id');  // Lấy ID sản phẩm
                    var quantity = 1;  // Số lượng mặc định là 1

                    // Gửi yêu cầu AJAX tới servlet CartControl
                    $.ajax({
                        url: 'CartControl',
                        type: 'POST',
                        data: {
                            action: 'add', // Thực hiện hành động 'add' (thêm vào giỏ hàng)
                            productId: productId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        success: function (response) {
                            console.log("Parsed response: ", response); // Kiểm tra kết quả trả về

                            if (response.status === "success") {
                                // Hiển thị thông báo thành công
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000, // Tự động đóng thông báo sau 2 giây
                                    showConfirmButton: false  // Ẩn nút xác nhận
                                });
                            } else {
                                // Hiển thị thông báo lỗi khi không thành công
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error("Error adding product to cart: ", error); // In ra lỗi nếu có

                            // Kiểm tra mã lỗi HTTP và hiển thị thông báo phù hợp
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ?
                                        xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.';

                                // Hiển thị thông báo yêu cầu đăng nhập
                                Swal.fire({
                                    title: "Cần đăng nhập!",
                                    text: errorMessage,
                                    icon: "warning",
                                    confirmButtonText: "Đăng nhập",
                                    showCancelButton: true,
                                    cancelButtonText: "Hủy"
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = "Login.jsp";  // Chuyển hướng tới trang đăng nhập
                                    }
                                });
                            } else {
                                // Hiển thị thông báo lỗi chung nếu có lỗi khác
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        }
                    });
                });
            });

        </script>

    </body>
</html>
