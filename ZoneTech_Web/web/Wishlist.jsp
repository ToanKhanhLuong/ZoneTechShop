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
                                    <a href="HomePage.jsp" class="btn btn-primary">Continue Shopping</a>
                                </div>
                            </c:if>

                            <c:if test="${not empty wishlistItems}">
                                <!-- Header -->
                                <div class="cart-header d-none d-sm-none d-md-block d-lg-block">
                                    <div class="row">
                                        <div class="col-md-5"><h4>Products</h4></div>
                                        <div class="col-md-2"><h4>Price</h4></div>
                                        <div class="col-md-1"><h4>Qty</h4></div>
                                        <div class="col-md-2"><h4>Note</h4></div>
                                        <div class="col-md-1"><h4>Add</h4></div>
                                        <div class="col-md-1"><h4>Remove</h4></div>
                                    </div>
                                </div>

                                <!-- Wishlist Items -->
                                <c:forEach var="item" items="${wishlistItems}">
                                    <div class="cart-item" id="wishlist-item-${item.wishlist_item_id}">
                                        <div class="row align-items-center">
                                            <div class="col-md-5 my-auto d-flex align-items-center">
                                                <img src="${item.product.mainImage.image_url}" alt="${item.product.name}" style="width: 80px; height: 80px; object-fit: cover;">
                                                <div style="margin-left: 15px;">
                                                    <h6 class="product-name mb-0">
                                                        <a href="DetailProductControl?product_id=${item.product.product_id}" class="text-navy">
                                                            ${item.product.name}
                                                        </a>
                                                    </h6>
                                                    <ul class="text-muted small">
                                                        <c:forEach var="spec" items="${item.productVariant.specs}">
                                                            <c:if test="${spec.displayName == 'CPU' || spec.displayName == 'RAM' || spec.displayName == 'VGA'}">
                                                                <li>${spec.displayName}: ${spec.specValue}</li>
                                                            </c:if>
                                                        </c:forEach>
                                                    </ul>
                                                    <small class="text-muted">Đã thêm: <fmt:formatDate value="${item.added_at}" pattern="dd/MM/yyyy"/></small>
                                                </div>
                                            </div>
                                            <div class="col-md-2 my-auto">
                                                <label class="price">
                                                    <fmt:formatNumber value="${item.productVariant.price}" type="currency" currencySymbol="$"/>
                                                </label>
                                            </div>
                                            <div class="col-md-1 col-6 my-auto">
                                                <input type="number" value="${item.quantity}" class="form-control input-quantity" 
                                                       min="1" max="99" 
                                                       onchange="updateWishlistItem(${item.wishlist_item_id}, 'quantity', this.value)"/>
                                            </div>
                                            <div class="col-md-2 my-auto">
                                                <input type="text" value="${item.note}" class="form-control input-note" 
                                                       placeholder="Add note..." 
                                                       onchange="updateWishlistItem(${item.wishlist_item_id}, 'note', this.value)"/>
                                            </div>
                                            <div class="col-md-1 col-6 my-auto">
                                                <button class="btn btn-sm btn-outline-success w-100" 
                                                        onclick="addToCart(${item.variant_id}, ${item.quantity})">
                                                    <i class="fa fa-cart-plus"></i> Add
                                                </button>
                                            </div>
                                            <div class="col-md-1 my-auto d-flex justify-content-center">
                                                <button class="btn btn-danger btn-sm w-100" 
                                                        onclick="removeFromWishlist(${item.wishlist_item_id})">
                                                    <i class="fa fa-trash"></i> Remove
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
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
                        var data = JSON.parse(response);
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
                                text: data.message,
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
                                        if ($('.cart-item').length === 0) {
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
                        variant_id: variantId,
                        quantity: quantity
                    },
                    success: function(response) {
                        var data = JSON.parse(response);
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
                                text: data.message,
                                icon: "error"
                            });
                        }
                    },
                    error: function() {
                        Swal.fire({
                            title: "Lỗi!",
                            text: "Có lỗi xảy ra khi thêm vào giỏ hàng.",
                            icon: "error"
                        });
                    }
                });
            }
        </script>
    </body>
</html>
