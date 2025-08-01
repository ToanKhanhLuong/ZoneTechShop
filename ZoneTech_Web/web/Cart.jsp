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
                                    <form id="checkoutForm" action="CartControl" method="get" novalidate>
                                        <input type="hidden" name="action" value="checkout"/>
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
                                                        <td>
                                                            <input type="checkbox" id="selectedItems_${item.cart_item_id}" name="selectedItems" value="${item.cart_item_id}" <c:if test="${item.outOfStock}">disabled</c:if> />
                                                        </td>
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
                                                            <button type="button" class="text-muted btn btn-link" style="padding: 0; border: none; background: none;" onclick="deleteCartItem(${item.cart_item_id})"><i class="fa fa-trash"></i> Xóa</button>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <fmt:formatNumber value="${itemPrice}" type="number" pattern="#,###"/>đ
                                                    </td>
                                                    <td width="120">
                                                        <div class="quantity-controls" style="display: flex; align-items: center; gap: 5px;">
                                                            <button type="button" class="btn btn-sm btn-outline-secondary quantity-btn quantity-decrease" data-cart-item-id="${item.cart_item_id}" style="width: 35px; height: 35px; padding: 0; font-size: 16px; ${item.outOfStock ? 'opacity: 0.5; pointer-events: none;' : ''}">
                                                                <i class="fa fa-minus"></i>
                                                            </button>
                                                            <input type="number" name="quantity" class="form-control quantity-input" value="<c:out value="${item.quantity}"/>" min="1" onchange="updateCartItem(${item.cart_item_id}, this.value)" style="width: 60px; font-size: 1.15rem; text-align: center; ${item.outOfStock ? 'opacity: 0.5; pointer-events: none;' : ''}" data-product-stock="${item.product.stock}" data-cart-item-id="${item.cart_item_id}" />
                                                            <button type="button" class="btn btn-sm btn-outline-secondary quantity-btn quantity-increase" data-cart-item-id="${item.cart_item_id}" style="width: 35px; height: 35px; padding: 0; font-size: 16px; ${item.outOfStock ? 'opacity: 0.5; pointer-events: none;' : ''}">
                                                                <i class="fa fa-plus"></i>
                                                            </button>
                                                        </div>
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
                                    <button type="submit" class="btn btn-primary pull-right"><i class="fa fa-shopping-cart"></i> Thanh toán</button>
                                </form>
                                </div>
                            </div>
                            <div class="ibox-content">
                                <a href="productList" class="btn btn-white"><i class="fa fa-arrow-left"></i> Tiếp tục mua sắm</a>
                                <div class="mt-3">
                                    <small class="text-muted">
                                        <i class="fa fa-info-circle"></i> 
                                        <strong>Mẹo:</strong> Sử dụng Ctrl+Enter để thanh toán nhanh, ESC để bỏ chọn tất cả
                                    </small>
                                </div>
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
        // ========================================
        // LOGIC TĂNG GIẢM VÀ VALIDATE SỐ LƯỢNG
        // ========================================
        $(document).ready(function() {
            
            // Lưu giá trị ban đầu của mỗi input để có thể khôi phục khi cần
            $(".quantity-input").each(function() {
                var originalValue = $(this).val();
                $(this).attr('data-original-value', originalValue);
            });
            
            // ========================================
            // 1. EVENT LISTENERS CHO NÚT TĂNG/GIẢM
            // ========================================
            
            // Bắt sự kiện click nút giảm (-)
            $(document).on('click', '.quantity-decrease', function() {
                var cartItemId = $(this).data('cart-item-id'); // Lấy ID sản phẩm từ data attribute
                changeQuantity(cartItemId, -1); // Gọi hàm thay đổi số lượng với change = -1
            });
            
            // Bắt sự kiện click nút tăng (+)
            $(document).on('click', '.quantity-increase', function() {
                var cartItemId = $(this).data('cart-item-id'); // Lấy ID sản phẩm từ data attribute
                changeQuantity(cartItemId, 1); // Gọi hàm thay đổi số lượng với change = 1
            });
            
            // ========================================
            // 2. VALIDATION KHI NHẬP TRỰC TIẾP VÀO INPUT
            // ========================================
            
            var updateTimeout; // Biến để debounce (tránh gửi quá nhiều request)
            
            // Bắt sự kiện khi user nhập vào input
            $(".quantity-input").on('input', function(e) {
                var cartItemId = $(this).data('cart-item-id'); // Lấy ID sản phẩm
                var newQty = parseInt($(this).val()) || 1; // Lấy giá trị mới, nếu không hợp lệ thì = 1
                var currentQty = parseInt($(this).attr('data-original-value')) || 1; // Lưu giá trị ban đầu
                
                // VALIDATION: Đảm bảo số lượng >= 1
                if (newQty < 1) {
                    $(this).val(1); // Reset về 1 nếu nhập số âm hoặc 0
                    newQty = 1;
                }
                
                // KIỂM TRA STOCK: Lấy stock từ data attribute
                var productStock = parseInt($(this).data('product-stock')) || 0;
                
                // Nếu vượt quá stock (bao gồm cả trường hợp hết hàng)
                if (newQty > productStock) {
                    // Giữ nguyên số lượng cũ
                    $(this).val(currentQty);
                    
                    // Hiển thị cảnh báo tùy theo trường hợp
                    if (productStock <= 0) {
                        // Trường hợp hết hàng
                        Swal.fire({
                            title: 'Sản phẩm hết hàng!',
                            text: 'Sản phẩm này hiện đã hết hàng. Vui lòng chọn sản phẩm khác.',
                            icon: 'error',
                            confirmButtonText: 'OK',
                            confirmButtonColor: '#dc3545'
                        });
                    } else {
                        // Trường hợp không đủ số lượng
                        Swal.fire({
                            title: 'Số lượng không đủ!',
                            text: 'Số lượng trong kho chỉ còn ' + productStock + '. Vui lòng chọn số lượng nhỏ hơn hoặc bằng ' + productStock + '.',
                            icon: 'warning',
                            confirmButtonText: 'OK',
                            confirmButtonColor: '#ff6b6b'
                        });
                    }
                    return; // Không update
                }
                
                // DEBOUNCE: Tránh gửi quá nhiều request khi user đang nhập
                clearTimeout(updateTimeout); // Xóa timeout cũ
                updateTimeout = setTimeout(function() {
                    updateCartItem(cartItemId, newQty); // Gửi request sau 500ms
                }, 500); // Chờ 500ms sau khi user ngừng nhập
            });
            
            // ========================================
            // 3. UPDATE NGAY KHI BLUR (RỜI KHỎI INPUT)
            // ========================================
            
            // Bắt sự kiện khi user rời khỏi input (blur)
            $(".quantity-input").on('blur', function(e) {
                clearTimeout(updateTimeout); // Hủy debounce nếu có
                var cartItemId = $(this).data('cart-item-id'); // Lấy ID sản phẩm
                var newQty = parseInt($(this).val()) || 1; // Lấy giá trị cuối cùng
                var currentQty = parseInt($(this).attr('data-original-value')) || 1; // Lưu giá trị ban đầu
                
                // KIỂM TRA STOCK: Lấy stock từ data attribute
                var productStock = parseInt($(this).data('product-stock')) || 0;
                
                // Nếu vượt quá stock (bao gồm cả trường hợp hết hàng)
                if (newQty > productStock) {
                    // Giữ nguyên số lượng cũ
                    $(this).val(currentQty);
                    
                    // Hiển thị cảnh báo tùy theo trường hợp
                    if (productStock <= 0) {
                        // Trường hợp hết hàng
                        Swal.fire({
                            title: 'Sản phẩm hết hàng!',
                            text: 'Sản phẩm này hiện đã hết hàng. Vui lòng chọn sản phẩm khác.',
                            icon: 'error',
                            confirmButtonText: 'OK',
                            confirmButtonColor: '#dc3545'
                        });
                    } else {
                        // Trường hợp không đủ số lượng
                        Swal.fire({
                            title: 'Số lượng không đủ!',
                            text: 'Số lượng trong kho chỉ còn ' + productStock + '. Vui lòng chọn số lượng nhỏ hơn hoặc bằng ' + productStock + '.',
                            icon: 'warning',
                            confirmButtonText: 'OK',
                            confirmButtonColor: '#ff6b6b'
                        });
                    }
                    return; // Không update
                }
                
                updateCartItem(cartItemId, newQty); // Update ngay lập tức
            });
        });
        
        // ========================================
        // HÀM CẬP NHẬT SỐ LƯỢNG LÊN SERVER
        // ========================================
        function updateCartItem(cartItemId, quantity) {
            // VALIDATION: Kiểm tra và parse quantity
            var parsedQuantity = parseInt(quantity);
            
            // Nếu quantity không hợp lệ hoặc <= 0 thì xóa sản phẩm
            if (isNaN(parsedQuantity) || parsedQuantity <= 0) {
                deleteCartItem(cartItemId); // Gọi hàm xóa sản phẩm
                return;
            }
            
            // Tạo form để submit lên server
            var form = document.createElement('form');
            form.method = 'POST'; // Sử dụng POST method
            form.action = 'CartControl'; // Submit đến CartControl servlet
            
            // Thêm input action = 'update'
            var actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'update';
            form.appendChild(actionInput);
            
            // Thêm input cartItemId
            var cartItemIdInput = document.createElement('input');
            cartItemIdInput.type = 'hidden';
            cartItemIdInput.name = 'cartItemId';
            cartItemIdInput.value = cartItemId;
            form.appendChild(cartItemIdInput);
            
            // Thêm input quantity
            var quantityInput = document.createElement('input');
            quantityInput.type = 'hidden';
            quantityInput.name = 'quantity';
            quantityInput.value = parsedQuantity; // Sử dụng quantity đã validate
            form.appendChild(quantityInput);
            
            // Thêm form vào body và submit
            document.body.appendChild(form);
            form.submit(); // Gửi request lên server
        }
        
        // ========================================
        // HÀM THAY ĐỔI SỐ LƯỢNG BẰNG NÚT +/-
        // ========================================
        function changeQuantity(cartItemId, change) {
            // Tìm input field tương ứng với cartItemId
            var input = $('input[data-cart-item-id="' + cartItemId + '"]');
            
            // Kiểm tra xem có tìm thấy input không
            if (input.length === 0) {
                console.error('Input not found for cartItemId:', cartItemId);
                return;
            }
            
            // Lấy số lượng hiện tại từ input
            var currentQty = parseInt(input.val()) || 1; // Nếu không parse được thì = 1
            var newQty = currentQty + change; // Tính số lượng mới
            
            // VALIDATION: Đảm bảo số lượng >= 1
            if (newQty < 1) {
                newQty = 1; // Nếu giảm xuống dưới 1 thì set về 1
            }
            
            // KIỂM TRA STOCK: Lấy stock từ data attribute
            var productStock = parseInt(input.data('product-stock')) || 0;
            
            // Nếu tăng số lượng và vượt quá stock (bao gồm cả hết hàng)
            if (change > 0 && newQty > productStock) {
                // Giữ nguyên số lượng cũ
                input.val(currentQty);
                
                // Hiển thị cảnh báo tùy theo trường hợp
                if (productStock <= 0) {
                    // Trường hợp hết hàng
                    Swal.fire({
                        title: 'Sản phẩm hết hàng!',
                        text: 'Sản phẩm này hiện đã hết hàng. Vui lòng chọn sản phẩm khác.',
                        icon: 'error',
                        confirmButtonText: 'OK',
                        confirmButtonColor: '#dc3545'
                    });
                } else {
                    // Trường hợp không đủ số lượng
                    Swal.fire({
                        title: 'Số lượng không đủ!',
                        text: 'Số lượng trong kho chỉ còn ' + productStock + '. Vui lòng chọn số lượng nhỏ hơn hoặc bằng ' + productStock + '.',
                        icon: 'warning',
                        confirmButtonText: 'OK',
                        confirmButtonColor: '#ff6b6b'
                    });
                }
                return; // Không update lên server
            }
            
            // Cập nhật giá trị hiển thị trong input
            input.val(newQty);
            
            // Cập nhật giá trị ban đầu để lưu trạng thái mới
            input.attr('data-original-value', newQty);
            
            // Gửi request cập nhật lên server
            updateCartItem(cartItemId, newQty);
        }
        
        // ========================================
        // HÀM XÓA SẢN PHẨM KHỎI GIỎ HÀNG
        // ========================================
        function deleteCartItem(cartItemId) {
            // Hiển thị dialog xác nhận xóa
            Swal.fire({
                title: 'Xác nhận xóa',
                text: 'Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng?',
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#d33', // Màu đỏ cho nút xóa
                cancelButtonColor: '#3085d6', // Màu xanh cho nút hủy
                confirmButtonText: 'Xóa',
                cancelButtonText: 'Hủy'
            }).then((result) => {
                // Chỉ xóa nếu user xác nhận
                if (result.isConfirmed) {
                    // Tạo form để submit lên server
                    var form = document.createElement('form');
                    form.method = 'POST';
                    form.action = 'CartControl';
                    
                    // Thêm input action = 'delete'
                    var actionInput = document.createElement('input');
                    actionInput.type = 'hidden';
                    actionInput.name = 'action';
                    actionInput.value = 'delete';
                    form.appendChild(actionInput);
                    
                    // Thêm input cart_item_id
                    var cartItemIdInput = document.createElement('input');
                    cartItemIdInput.type = 'hidden';
                    cartItemIdInput.name = 'cart_item_id';
                    cartItemIdInput.value = cartItemId;
                    form.appendChild(cartItemIdInput);
                    
                    // Thêm form vào body và submit
                    document.body.appendChild(form);
                    form.submit(); // Gửi request xóa lên server
                }
            });
        }
        
        // Handle checkout form submission
        $(document).ready(function() {
            $('#checkoutForm').on('submit', function(e) {
                // Check if at least one item is selected
                var selectedItems = $('input[name="selectedItems"]:checked');
                if (selectedItems.length === 0) {
                    e.preventDefault();
                    Swal.fire({
                        title: 'Lỗi!',
                        text: 'Vui lòng chọn ít nhất một sản phẩm để thanh toán.',
                        icon: 'error',
                        confirmButtonText: 'OK'
                    });
                    return false;
                }
                
                // Disable HTML5 validation for quantity inputs
                $('.quantity-input').each(function() {
                    $(this).removeAttr('min');
                    $(this).removeAttr('max');
                });
            });
            
            // Add visual feedback for selected items
            $('input[name="selectedItems"]').on('change', function() {
                var cartItem = $(this).closest('tr');
                if (this.checked) {
                    cartItem.addClass('selected');
                } else {
                    cartItem.removeClass('selected');
                }
            });
            
            // Add keyboard shortcuts
            $(document).on('keydown', function(e) {
                // Ctrl + Enter to checkout
                if (e.ctrlKey && e.keyCode === 13) {
                    e.preventDefault();
                    $('#checkoutForm').submit();
                }
                
                // Escape to deselect all
                if (e.keyCode === 27) {
                    $('input[name="selectedItems"]').prop('checked', false).trigger('change');
                }
            });
            
            // Add tooltips
            $('[data-toggle="tooltip"]').tooltip();
            

        });
        </script>
    </body>
</html>
