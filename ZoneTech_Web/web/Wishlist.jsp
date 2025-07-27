<%-- 
    Document   : Whistlist
    Created on : Jun 17, 2025, 5:26:15 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My Wishlist</title>

        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>

        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
        <link rel="stylesheet" href="css/wishlist.css">

        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <style>
            .wishlist-table {
                border: 1px solid #dee2e6;
                border-radius: 8px;
                overflow: hidden;
                background: white;
            }
            
            .wishlist-header {
                background-color: #f8f9fa;
                border-bottom: 2px solid #dee2e6;
                padding: 15px;
                font-weight: 600;
            }
            
            .wishlist-item {
                border-bottom: 1px solid #eee;
                padding: 15px;
                transition: background-color 0.2s;
            }
            
            .wishlist-item:hover {
                background-color: #f8f9fa;
            }
            
            .wishlist-item:last-child {
                border-bottom: none;
            }
            
            .product-image {
                width: 80px;
                height: 80px;
                object-fit: cover;
                border-radius: 8px;
                border: 1px solid #dee2e6;
            }
            
            .product-info {
                margin-left: 15px;
                flex: 1;
            }
            
            .product-name {
                font-weight: 600;
                color: #2c3e50;
                text-decoration: none;
                margin-bottom: 5px;
                display: block;
            }
            
            .product-name:hover {
                color: #3498db;
            }
            
            .product-specs {
                list-style: none;
                padding: 0;
                margin: 5px 0;
                font-size: 0.875rem;
                color: #6c757d;
            }
            
            .product-specs li {
                margin-bottom: 2px;
            }
            
            .price-label {
                font-size: 1.1rem;
                font-weight: 600;
                color: #e74c3c;
            }
            
            .btn-action {
                min-width: 100px;
            }
            
            @media (max-width: 768px) {
                .wishlist-header {
                    display: none;
                }
                
                .wishlist-item {
                    padding: 20px 15px;
                }
                
                .mobile-label {
                    font-weight: 600;
                    color: #495057;
                    margin-bottom: 5px;
                    display: block;
                }
                
                .product-image {
                    width: 60px;
                    height: 60px;
                }
                
                .product-info {
                    margin-left: 10px;
                }
            }
        </style>
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <div class="py-3 py-md-5 bg-light">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <div class="shopping-cart">
                            <h2 class="mb-4">My Wishlist</h2>
                            
                            <c:if test="${empty wishlistItems}">
                                <div class="text-center py-5">
                                    <i class="fa fa-heart-o fa-3x text-muted mb-3"></i>
                                    <h4 class="text-muted">Your wishlist is empty</h4>
                                    <p class="text-muted">Start adding products to your wishlist to see them here.</p>
                                    <a href="productList" class="btn btn-primary">Continue Shopping</a>
                                </div>
                            </c:if>

                            <c:if test="${not empty wishlistItems}">
                                <div class="wishlist-table">
                                    <!-- Header -->
                                    <div class="wishlist-header d-none d-md-block">
                                        <div class="row">
                                            <div class="col-md-5"><h5 class="mb-0">Products</h5></div>
                                            <div class="col-md-2 text-center"><h5 class="mb-0">Price</h5></div>
                                            <div class="col-md-3 text-center"><h5 class="mb-0">Add to Cart</h5></div>
                                            <div class="col-md-2 text-center"><h5 class="mb-0">Remove</h5></div>
                                        </div>
                                    </div>

                                    <!-- Wishlist Items -->
                                    <c:forEach var="item" items="${wishlistItems}">
                                        <div class="wishlist-item" id="wishlist-item-${item.wishlist_item_id}">
                                            <div class="row align-items-center">
                                                <!-- Product Info Column -->
                                                <div class="col-md-5">
                                                    <div class="d-flex align-items-center">
                                                        <img src="${item.product.mainImage.image_url}" 
                                                             alt="${item.product.name}" 
                                                             class="product-image">
                                                        <div class="product-info">
                                                            <a href="DetailProductControl?product_id=${item.product.product_id}" 
                                                               class="product-name">
                                                                ${item.product.name}
                                                            </a>
                                                            <ul class="product-specs">
                                                                <c:forEach var="spec" items="${item.productVariant.specs}">
                                                                    <c:if test="${spec.displayName == 'CPU' || spec.displayName == 'RAM' || spec.displayName == 'VGA'}">
                                                                        <li>${spec.displayName}: ${spec.specValue}</li>
                                                                    </c:if>
                                                                </c:forEach>
                                                            </ul>
                                                            <small class="text-muted">
                                                                Đã thêm: <fmt:formatDate value="${item.added_at}" pattern="dd/MM/yyyy"/>
                                                            </small>
                                                        </div>
                                                    </div>
                                                </div>
                                                
                                                <!-- Price Column -->
                                                <div class="col-md-2 text-center">
                                                    <div class="d-md-none mobile-label">Price:</div>
                                                    <div class="price-label">
                                                        <fmt:formatNumber value="${item.productVariant.price}" type="currency" currencySymbol="$"/>
                                                    </div>
                                                </div>
                                                
                                                <!-- Add to Cart Column -->
                                                <div class="col-md-3 text-center">
                                                    <div class="d-md-none mobile-label mt-3">Add to Cart:</div>
                                                                                                         <button class="btn btn-outline-success btn-action" 
                                                             onclick="addToCart(${item.product.product_id}, 1)">
                                                         <i class="fa fa-cart-plus"></i>
                                                         <span class="d-none d-lg-inline"> Add to Cart</span>
                                                     </button>
                                                </div>
                                                
                                                <!-- Remove Column -->
                                                <div class="col-md-2 text-center">
                                                    <div class="d-md-none mobile-label mt-3">Remove:</div>
                                                    <button class="btn btn-danger btn-action" 
                                                            onclick="removeFromWishlist(${item.wishlist_item_id})">
                                                        <i class="fa fa-trash"></i>
                                                        <span class="d-none d-lg-inline"> Remove</span>
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>

        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        
        <script>
            function updateWishlistItem(wishlistItemId, field, value) {
                $.ajax({
                    url: 'WishlistControl',
                    type: 'POST',
                    data: {
                        action: 'update',
                        wishlist_item_id: wishlistItemId,
                        [field]: value
                    },
                    success: function(response) {
                        try {
                            var data = typeof response === 'string' ? JSON.parse(response) : response;
                            if (data.status === 'success') {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: data.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: data.message || 'Có lỗi xảy ra',
                                    icon: "error"
                                });
                            }
                        } catch (e) {
                            console.error("Error parsing response:", e);
                            Swal.fire({
                                title: "Lỗi!",
                                text: "Có lỗi xảy ra khi xử lý phản hồi từ server",
                                icon: "error"
                            });
                        }
                    },
                    error: function() {
                        Swal.fire({
                            title: "Lỗi!",
                            text: "Có lỗi xảy ra khi cập nhật sản phẩm.",
                            icon: "error"
                        });
                    }
                });
            }
            
            function removeFromWishlist(wishlistItemId) {
                Swal.fire({
                    title: "Bạn có chắc chắn?",
                    text: "Sản phẩm sẽ bị xóa khỏi wishlist và không thể hoàn tác!",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonColor: "#d33",
                    cancelButtonColor: "#3085d6",
                    confirmButtonText: "Có, xóa nó!",
                    cancelButtonText: "Hủy"
                }).then((result) => {
                    if (result.isConfirmed) {
                        $.ajax({
                            url: 'WishlistControl',
                            type: 'POST',
                            data: {
                                action: 'delete',
                                wishlist_item_id: wishlistItemId
                            },
                            success: function(response) {
                                var data = JSON.parse(response);
                                if (data.status === 'success') {
                                    $('#wishlist-item-' + wishlistItemId).fadeOut(300, function() {
                                        $(this).remove();
                                        // Check if no items left
                                        if ($('.wishlist-item').length === 0) {
                                            location.reload();
                                        }
                                    });
                                    
                                    Swal.fire({
                                        title: "Đã xóa!",
                                        text: "Sản phẩm đã được xóa khỏi wishlist.",
                                        icon: "success",
                                        timer: 2000,
                                        showConfirmButton: false
                                    });
                                } else {
                                    Swal.fire({
                                        title: "Lỗi!",
                                        text: data.message,
                                        icon: "error"
                                    });
                                }
                            },
                            error: function() {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: "Có lỗi xảy ra khi xóa sản phẩm.",
                                    icon: "error"
                                });
                            }
                        });
                    }
                });
            }
            
            function addToCart(variantId, quantity) {
                $.ajax({
                    url: 'CartControl',
                    type: 'POST',
                    data: {
                        action: 'add',
                        productId: variantId,
                        quantity: quantity
                    },
                    dataType: 'json',
                    success: function(response) {
                        try {
                            var data = typeof response === 'string' ? JSON.parse(response) : response;
                            if (data.status === 'success') {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: "Sản phẩm đã được thêm vào giỏ hàng!",
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: data.message || 'Có lỗi xảy ra',
                                    icon: "error"
                                });
                            }
                        } catch (e) {
                            console.error("Error parsing response:", e);
                            Swal.fire({
                                title: "Lỗi!",
                                text: "Có lỗi xảy ra khi xử lý phản hồi từ server",
                                icon: "error"
                            });
                        }
                    },
                    error: function(xhr, status, error) {
                        console.error("AJAX Error:", status, error);
                        if (xhr.status === 401) {
                            window.location.href = "Login.jsp";
                        } else {
                            Swal.fire({
                                title: "Lỗi!",
                                text: "Có lỗi xảy ra khi thêm vào giỏ hàng.",
                                icon: "error"
                            });
                        }
                    }
                });
            }
        </script>
    </body>
</html>