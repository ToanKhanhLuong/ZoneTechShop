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
        <title>Cart</title>

        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <!--        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>-->

        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">
        <!--        Cart-->
        <link rel="stylesheet" href="css/cart.css" />
        <!------ Include the above in your HEAD tag ---------->


    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->
        <!--        cart card-->

        <div class="container">
            <div class="wrapper wrapper-content animated fadeInRight">
                <div class="row">
                    <div class="col-md-9">
                        <div class="ibox">
                            <div class="ibox-title">
                                <span class="pull-right">(<strong><c:out value="${cartItems.size()}"/></strong>) items</span>
                                <h5>Items in your cart</h5>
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
                                                <tr>
                                                    <td width="90">
                                                        <div class="cart-product-imitation">
                                                            <img src="<c:out value="${item.product.mainImage.image_url}"/>" alt="<c:out value="${item.product.name}"/>" style="width: 100%; height: auto; object-fit: cover;"/>
                                                        </div>
                                                    </td>
                                                    <td class="desc">
                                                        <h3>
                                                            <a href="DetailProductControl?product_id=<c:out value="${item.product.product_id}"/>" class="text-navy">
                                                                <c:out value="${item.product.name}"/>
                                                            </a>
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
                                                                <button type="submit" class="text-muted btn btn-link" style="padding: 0; border: none; background: none;"><i class="fa fa-trash"></i> Remove item</button>
                                                            </form>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        $<fmt:formatNumber value="${itemPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                                                    </td>
                                                    <td width="65">
                                                        <form action="CartControl" method="post">
                                                            <input type="hidden" name="action" value="update"/>
                                                            <input type="hidden" name="cartItemId" value="<c:out value="${item.cart_item_id}"/>"/>
                                                            <input type="number" name="quantity" class="form-control" value="<c:out value="${item.quantity}"/>" min="1" onchange="this.form.submit()" style="width: 80px; font-size: 1.15rem;" data-product-stock="${item.product.stock}" data-variant-stock="${item.productVariant != null ? item.productVariant.stock : item.product.stock}" />
                                                        </form>
                                                    </td>
                                                    <td>
                                                        <h4>
                                                            $<fmt:formatNumber value="${subtotal}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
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
                                    <button type="submit" class="btn btn-primary pull-right"><i class="fa fa-shopping-cart"></i> Checkout</button>
                                </form>
                                <button class="btn btn-white"><i class="fa fa-arrow-left"></i> Continue shopping</button>

                            </div>
                        </div>

                    </div>
                    <div class="col-md-3">
                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Cart Summary</h5>
                            </div>
                            <div class="ibox-content">
                                <span>
                                    Total
                                </span>
                                <h2 class="font-bold">
                                    $<fmt:formatNumber value="${totalCartPrice}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                                </h2>

                                <hr>
                                <span class="text-muted small">
                                    *For United States, Canada and Mexico service charges apply
                                </span>
                                <div class="m-t-sm">
                                    <div class="btn-group">
                                        <a href="Checkout.jsp" class="btn btn-primary btn-sm"><i class="fa fa-shopping-cart"></i> Checkout</a>
                                        <a href="./HomePageControl" class="btn btn-white btn-sm"> Cancel</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-title">
                                <h5>Support</h5>
                            </div>
                            <div class="ibox-content text-center">
                                <h3><i class="fa fa-phone"></i> +43 100 783 001</h3>
                                <span class="small">
                                    Please contact with us if you have any questions. We are confident that our 30 years experience in IT sector will help to find best solution for your needs.
                                </span>
                            </div>
                        </div>

                        <div class="ibox">
                            <div class="ibox-content">

                                <p class="font-bold">
                                    Other products you may be interested
                                </p>
                                <hr>
                                <div>
                                    <a href="#" class="product-name"> Product 1</a>
                                    <div class="small m-t-xs">
                                        Many desktop publishing packages and web page editors now.
                                    </div>
                                    <div class="m-t text-end">

                                        <a href="#" class="btn btn-xs btn-outline btn-primary">Info <i class="fa fa-long-arrow-right"></i> </a>
                                    </div>
                                </div>
                                <hr>
                                <div>
                                    <a href="#" class="product-name"> Product 2</a>
                                    <div class="small m-t-xs">
                                        Many desktop publishing packages and web page editors now.
                                    </div>
                                    <div class="m-t text-end">

                                        <a href="#" class="btn btn-xs btn-outline btn-primary">Info <i class="fa fa-long-arrow-right"></i> </a>
                                    </div>
                                </div>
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
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
