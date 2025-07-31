<%-- 
    Document   : Cart
    Created on : Jun 12, 2025, 6:50:48 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Giỏ hàng</title>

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
        <!--        Cart-->
        <link rel="stylesheet" href="css/cart.css" />
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <div class="container">
            <div class="wrapper wrapper-content animated fadeInRight">
                <div class="row">
                    <div class="col-md-9">
                        <div class="ibox">
                            <div class="ibox-title">
                                <span class="pull-right">(<strong><c:out value="${cartItems.size()}"/></strong>) sản phẩm</span>
                                <h5>Giỏ hàng của bạn</h5>
                            </div>
                            <div class="ibox-content">
                                <div class="table-responsive">
                                    <table class="table shoping-cart-table">
                                        <tbody>
                                            <c:set var="totalCartPrice" value="0" />
                                            <c:forEach var="item" items="${cartItems}">
                                                <c:set var="itemPrice" value="${item.product.price}" />
                                                <c:if test="${item.productVariant != null}">
                                                    <c:set var="itemPrice" value="${item.productVariant.price}" />
                                                </c:if>
                                                <c:set var="subtotal" value="${itemPrice * item.quantity}" />
                                                <c:set var="totalCartPrice" value="${totalCartPrice + subtotal}" />
                                                <tr class="${item.outOfStock ? 'out-of-stock' : ''}">
                                                    <td width="90">
                                                        <div class="cart-product-imitation">
                                                            <img src="<c:out value="${item.product.mainImage.image_url}"/>" alt="<c:out value="${item.product.name}"/>" style="width: 100%; height: auto; object-fit: cover; ${item.outOfStock ? 'opacity: 0.5;' : ''}"/>
                                                        </div>
                                                    </td>
                                                    <td class="desc">
                                                        <h3>
                                                            <a href="DetailProductControl?product_id=<c:out value="${item.product.product_id}"/>" class="text-navy">
                                                                <c:out value="${item.product.name}"/>
                                                            </a>
                                                            <c:if test="${item.outOfStock}">
                                                                <span class="badge badge-danger" style="margin-left: 10px;">Hết hàng</span>
                                                            </c:if>
                                                        </h3>
                                                        <ul class="text-muted small">
                                                            <c:forEach var="spec" items="${item.productVariant.specs}">
                                                                <c:if test="${spec.displayName == 'CPU' || spec.displayName == 'RAM' || spec.displayName == 'VGA'}">
                                                                    <li>${spec.displayName}: ${spec.specValue}</li>
                                                                </c:if>
                                                            </c:forEach>
                                                        </ul>
                                                        <div class="m-t-sm">
                                                            <form action="CartControl" method="post" style="display: inline;">
                                                                <input type="hidden" name="action" value="delete"/>
                                                                <input type="hidden" name="cart_item_id" value="<c:out value="${item.cart_item_id}"/>"/>
                                                                <button type="submit" class="text-muted btn btn-link" style="padding: 0; border: none; background: none;"><i class="fa fa-trash"></i> Xóa</button>
                                                            </form>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <fmt:formatNumber value="${itemPrice}" type="number" pattern="#,###"/>đ
                                                    </td>
                                                    <td width="65">
                                                        <form action="CartControl" method="post">
                                                            <input type="hidden" name="action" value="update"/>
                                                            <input type="hidden" name="cartItemId" value="<c:out value="${item.cart_item_id}"/>"/>
                                                            <input type="number" name="quantity" class="form-control" value="<c:out value="${item.quantity}"/>" min="1" onchange="this.form.submit()" style="width: 80px; font-size: 1.15rem; ${item.outOfStock ? 'opacity: 0.5; pointer-events: none;' : ''}" data-product-stock="${item.product.stock}" data-variant-stock="${item.productVariant != null ? item.productVariant.stock : item.product.stock}" />
                                                        </form>
                                                    </td>
                                                    <td>
                                                        <h4>
                                                            <fmt:formatNumber value="${subtotal}" type="number" pattern="#,###"/>đ
                                                        </h4>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                            <div class="ibox-content">
                                <form action="CartControl" method="get" style="display:inline;">
                                    <input type="hidden" name="action" value="checkout"/>
                                    <button type="submit" class="btn btn-primary pull-right"><i class="fa fa-shopping-cart"></i> Thanh toán</button>
                                </form>
                                <a href="productList" class="btn btn-white"><i class="fa fa-arrow-left"></i> Tiếp tục mua sắm</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Tổng giỏ hàng</h5>
                            </div>
                            <div class="ibox-content">
                                <span>
                                    Tổng tiền
                                </span>
                                <h2 class="font-bold">
                                    <fmt:formatNumber value="${totalCartPrice}" type="number" pattern="#,###"/>đ
                                </h2>

                                <hr>
                                <span class="text-muted small">
                                    *Giá đã bao gồm thuế VAT
                                </span>
                                <div class="m-t-sm">
                                    <div class="btn-group">
                                        <a href="Checkout.jsp" class="btn btn-primary btn-sm"><i class="fa fa-shopping-cart"></i> Thanh toán</a>
                                        <a href="./HomePageControl" class="btn btn-white btn-sm"> Hủy</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Hỗ trợ</h5>
                            </div>
                            <div class="ibox-content text-center">
                                <h3><i class="fa fa-phone"></i> +84 123 456 789</h3>
                                <span class="small">
                                    Vui lòng liên hệ với chúng tôi nếu bạn có bất kỳ câu hỏi nào. Chúng tôi sẽ hỗ trợ bạn trong thời gian sớm nhất.
                                </span>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-content">
                                <p class="font-bold">
                                    Sản phẩm trong danh sách yêu thích
                                </p>
                                <hr>
                                <c:choose>
                                    <c:when test="${not empty wishlistItems}">
                                        <c:forEach var="item" items="${wishlistItems}" begin="0" end="2">
                                            <div>
                                                <a href="DetailProductControl?product_id=${item.product.product_id}" class="product-name">
                                                    <c:out value="${item.product.name}"/>
                                                </a>
                                                <div class="small m-t-xs">
                                                    <fmt:formatNumber value="${item.productVariant != null ? item.productVariant.price : item.product.price}" type="number" pattern="#,###"/>đ
                                                </div>
                                                <div class="m-t text-end">
                                                    <a href="DetailProductControl?product_id=${item.product.product_id}" class="btn btn-xs btn-outline btn-primary">Chi tiết <i class="fa fa-long-arrow-right"></i> </a>
                                                </div>
                                            </div>
                                            <hr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="text-center text-muted py-3">
                                            <p>Chưa có sản phẩm nào trong danh sách yêu thích</p>
                                            <a href="productList" class="btn btn-sm btn-primary mt-2">Xem sản phẩm</a>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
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
        
        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        
        <script>
            // Hiển thị thông báo sản phẩm hết hàng nếu có
            <c:if test="${not empty outOfStockProducts}">
                var outOfStockProducts = [];
                <c:forEach var="productName" items="${outOfStockProducts}">
                    outOfStockProducts.push("${productName}");
                </c:forEach>
                
                var productList = outOfStockProducts.map(function(product) {
                    return '<li style="margin: 5px 0; color: #dc3545; font-weight: bold;">' + product + '</li>';
                }).join('');
                
                Swal.fire({
                    title: 'Một số sản phẩm hết hàng!',
                    html: '<div style="text-align: left;">' +
                           '<p>Sản phẩm bạn chọn:</p>' +
                           '<ul style="text-align: left; margin: 10px 0;">' + productList + '</ul>' +
                           '<p style="margin-top: 15px;">đã hết hàng và sẽ được loại bỏ khỏi đơn hàng.</p>' +
                           '<p style="color: #28a745; font-weight: bold;">Bạn vẫn có thể thanh toán các sản phẩm còn hàng!</p>' +
                           '</div>',
                    icon: 'warning',
                    confirmButtonText: 'Tiếp tục thanh toán',
                    confirmButtonColor: '#28a745',
                    showCancelButton: true,
                    cancelButtonText: 'Quay lại giỏ hàng',
                    cancelButtonColor: '#6c757d'
                }).then((result) => {
                    if (result.isConfirmed) {
                        // Tiếp tục thanh toán với sản phẩm còn hàng
                        window.location.href = 'CartControl?action=checkout';
                    } else if (result.dismiss === Swal.DismissReason.cancel) {
                        // Quay lại giỏ hàng
                        window.location.href = 'CartControl?action=view';
                    }
                });
            </c:if>
            
            // Hiển thị thông báo lỗi thông thường nếu có
            <c:if test="${not empty error}">
                Swal.fire({
                    title: 'Lỗi!',
                    text: '${error}',
                    icon: 'error',
                    confirmButtonText: 'OK'
                });
            </c:if>
        </script>
        <script>
        // Lưu thông tin tồn kho cho từng item vào JS object
        var cartStockInfo = {};
        $(document).ready(function() {
            $("input[name='quantity']").each(function() {
                var $form = $(this).closest('form');
                var cartItemId = $form.find("input[name='cartItemId']").val();
                var productStock = parseInt($(this).data('product-stock'));
                var variantStock = $(this).data('variant-stock');
                variantStock = (variantStock === undefined || variantStock === null || variantStock === "" || isNaN(parseInt(variantStock))) ? null : parseInt(variantStock);
                // Nếu có variantStock thì kiểm tra theo variant, không thì chỉ kiểm tra theo product
                var maxStock = (variantStock !== null) ? variantStock : productStock;
                cartStockInfo[cartItemId] = {
                    productStock: productStock,
                    variantStock: variantStock,
                    maxStock: maxStock
                };
                $(this).attr('max', maxStock);
            });
            $("input[name='quantity']").on('input', function(e) {
                var $form = $(this).closest('form');
                var cartItemId = $form.find("input[name='cartItemId']").val();
                var newQty = parseInt($(this).val()) || 1;
                var stockInfo = cartStockInfo[cartItemId];
                var maxStock = stockInfo.maxStock;
                if (newQty > maxStock) {
                    $(this).val(maxStock);
                    Swal.fire({
                        title: 'Vượt quá tồn kho!',
                        text: 'Số lượng bạn chọn vượt quá số lượng còn lại trong kho. Vui lòng chọn số lượng nhỏ hơn hoặc bằng ' + maxStock + '.',
                        icon: 'warning',
                        confirmButtonText: 'OK'
                    });
                    e.preventDefault();
                    return false;
                }
            });
            $("input[name='quantity']").on('change', function(e) {
                var $form = $(this).closest('form');
                var cartItemId = $form.find("input[name='cartItemId']").val();
                var newQty = parseInt($(this).val()) || 1;
                var stockInfo = cartStockInfo[cartItemId];
                var maxStock = stockInfo.maxStock;
                if (newQty > maxStock) {
                    $(this).val(maxStock);
                    e.preventDefault();
                    return false;
                }
                $form.submit();
            });
        });
        </script>
    </body>
</html>
