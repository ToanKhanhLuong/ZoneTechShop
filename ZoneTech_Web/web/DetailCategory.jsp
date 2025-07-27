<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <title>${categoryName}</title>
     <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
  

        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/category-product.css"/>
        <style>
            .add-to-cart-btn[data-stock="0"] {
                background-color: #ccc !important;
                cursor: not-allowed;
            }
            .add-to-cart-btn[data-stock="0"]:hover {
                background-color: #ccc !important;
            }
            .add-to-cart-btn span {
                font-weight: bold;
            }
        </style>
</head>
<body>

    <jsp:include page="HomePage/Header.jsp"/>
    
    <div class="container">
        <h2 style="margin: 30px 0 20px 0;">${categoryName}</h2>
        <div class="row">
            <c:forEach var="prod" items="${productList}">
    <div class="col-md-3 col-sm-6 mb-4">
                    <div class="product">
                        <div class="product-img">
                            <img src="<c:out value='${(prod.mainImage.image_url != null) ? prod.mainImage.image_url : "#"}'/>" alt="<c:out value='${prod.name}'/>">
                            <div class="product-label">
                                <span class="new">NEW</span>
                            </div>
                        </div>
                        <div class="product-body">
                            <p class="product-category"><c:out value='${prod.category.name}'/></p>
                            <h3 class="product-name">
                                <a href="DetailProductControl?product_id=${prod.product_id}">
                                    <c:choose>
                                        <c:when test="${fn:length(prod.name) > 50}">
                                            <c:out value='${fn:substring(prod.name, 0, 50)}'/>...
                                        </c:when>
                                        <c:otherwise>
                                            <c:out value='${prod.name}'/>
                                        </c:otherwise>
                                    </c:choose>
                                </a>
                            </h3>
                            <h4 class="product-price">
                                <fmt:formatNumber value="${prod.price}" type="number" pattern="#,#00"/> VNĐ
                                <del class="product-old-price"></del>
                            </h4>
                            <div class="product-rating">
                                <i class="fa fa-star"></i>
                                <i class="fa fa-star"></i>
                                <i class="fa fa-star"></i>
                                <i class="fa fa-star"></i>
                                <i class="fa fa-star"></i>
        </div>
                            <div class="product-btns">
                                <button class="add-to-wishlist" data-variant-id="<c:out value='${prod.product_id}'/>"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                            </div>
                        </div>
                        <div class="add-to-cart">
                            <c:choose>
                                <c:when test="${prod.stock > 0}">
                                    <button class="add-to-cart-btn" data-product-id="<c:out value='${prod.product_id}'/>" data-stock="<c:out value='${prod.stock}'/>">
                                        <i class="fa fa-shopping-cart"></i> add to cart
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <button class="add-to-cart-btn" disabled style="background-color: #ccc; cursor: not-allowed;">
                                        <i class="fa fa-ban"></i> Hết hàng
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </c:forEach>
    </div>
</div>

    <jsp:include page="HomePage/Footer.jsp"/>
    
    <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            $(document).ready(function () {
                $('.add-to-cart-btn').on('click', function (e) {
                    e.preventDefault();
                    var $button = $(this);
                    var productId = $button.data('product-id');
                    var stock = $button.data('stock');
                    var quantity = 1;

                    // Kiểm tra stock trước khi thêm vào giỏ hàng
                    if (stock <= 0) {
                        Swal.fire({
                            title: "Hết hàng!",
                            text: "Không thể thêm sản phẩm vì đã hết hàng",
                            icon: "warning",
                            confirmButtonText: "OK"
                        });
                        return;
                    }
                    $.ajax({
                        url: 'CartControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            productId: productId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        success: function (response) {
                            if (response.status === "success") {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.';
                                Swal.fire({
                                    title: "Cần đăng nhập!",
                                    text: errorMessage,
                                    icon: "warning",
                                    confirmButtonText: "Đăng nhập",
                                    showCancelButton: true,
                                    cancelButtonText: "Hủy"
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = "Login.jsp";
                                    }
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        }
                    });
                });
                $('.add-to-wishlist').on('click', function (e) {
                    e.preventDefault();
                    var variantId = $(this).data('variant-id');
                    var quantity = 1; // Default quantity
                    
                    // Debug log
                    console.log("Debug - variantId from data attribute:", variantId);
                    
                    // Check if variantId exists
                    if (!variantId) {
                        showNotification('Không tìm thấy thông tin sản phẩm. Vui lòng thử lại.', 'error', 3000);
                        return;
                    }
                
                //Gửi AJAX đến serlvet WishlistControl
                    $.ajax({
                        url: 'WishlistControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            variant_id: variantId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        //JS xử lý kết quả
                        success: function (response) {
                            console.log("Parsed response: ", response); // kiểm tra
                            if (response.status === "success") {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
                                    icon: "error"
                                });
                            }
                        },

                        error: function (xhr, status, error) {
                            console.error("Error adding product to wishlist: ", error);
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào wishlist.';
                                Swal.fire({
                                    title: "Cần đăng nhập!",
                                    text: errorMessage,
                                    icon: "warning",
                                    confirmButtonText: "Đăng nhập",
                                    showCancelButton: true,
                                    cancelButtonText: "Hủy"
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = "Login.jsp";
                                    }
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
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