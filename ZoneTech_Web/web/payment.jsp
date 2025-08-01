<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Thanh Toán Đơn Hàng</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <link rel="stylesheet" href="css/bootstrap.min.css"/>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">

        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>

        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background-color: #f5f5f5; /* Light grey background, typical for Shopee */
            }
            .payment-container {
                margin-top: 30px;
                margin-bottom: 50px;
                background: #f5f5f5; /* Match body background for continuity */
                padding: 0; /* Remove padding from container, sections will have it */
            }
            .checkout-section {
                background: #fff;
                border-radius: 4px;
                box-shadow: 0 1px 1px 0 rgba(0,0,0,.05);
                margin-bottom: 20px;
                padding: 24px 30px;
            }
            .checkout-section h2, .checkout-section h4 {
                font-size: 1.25rem; /* Larger headings */
                font-weight: 500;
                color: #ee4d2d; /* Shopee's brand color */
                margin-bottom: 20px;
                display: flex;
                align-items: center;
            }
            .checkout-section h2 i, .checkout-section h4 i {
                margin-right: 10px;
                font-size: 1.5rem;
            }
            .table th, .table td {
                vertical-align: middle;
                border-top: none; /* Remove default table borders */
                padding: 15px 0; /* More vertical spacing for table cells */
            }
            .table thead th {
                border-bottom: 1px solid #dee2e6; /* Only bottom border for header */
                color: #888;
                font-weight: 400;
            }
            .table tbody tr {
                border-bottom: 1px solid #eee; /* Separator for rows */
            }
            .table tbody tr:last-child {
                border-bottom: none;
            }
            .img-thumb {
                width: 80px;
                height: 80px;
                object-fit: contain; /* Use contain to ensure full image is visible */
                border: 1px solid #eee;
                border-radius: 4px;
            }
            .product-name {
                font-weight: 500;
            }
            .btn-quantity {
                width: 32px; /* Slightly larger buttons */
                height: 32px;
                padding: 0;
                font-size: 18px; /* Larger font for +/- */
                border-radius: 2px;
                background-color: #f0f0f0;
                border-color: #e0e0e0;
                color: #555;
            }
            .btn-quantity:hover:not(:disabled) {
                background-color: #e0e0e0;
            }
            .btn-quantity:disabled {
                opacity: 0.6;
                cursor: not-allowed;
            }
            .quantity-group {
                display: flex;
                justify-content: center; /* Center the quantity controls */
                align-items: center;
                gap: 8px; /* Space between buttons and quantity number */
            }
            .total-row {
                font-size: 1.1rem;
            }
            .total-row td {
                padding-top: 20px;
            }
            .total-price {
                color: #ee4d2d;
                font-weight: 600;
                font-size: 1.5rem;
            }
            .form-group label {
                font-weight: 500;
                color: #555;
                margin-bottom: 8px;
            }
            .form-control {
                border-radius: 2px;
                border: 1px solid #ddd;
                padding: 10px 12px;
                height: auto; /* Allow height to adjust based on padding */
            }
            .form-control:focus {
                border-color: #ee4d2d;
                box-shadow: 0 0 0 0.2rem rgba(238, 77, 45, 0.25);
            }
            .btn-success {
                background-color: #ee4d2d;
                border-color: #ee4d2d;
                font-size: 1.1rem;
                padding: 12px 30px;
                border-radius: 4px;
                transition: background-color 0.2s ease;
            }
            .btn-success:hover {
                background-color: #d13d21; /* Darker red on hover */
                border-color: #d13d21;
            }
            .btn-outline-primary {
                border-color: #ee4d2d;
                color: #ee4d2d;
                background-color: #fff;
                transition: all 0.2s ease;
            }
            .btn-outline-primary:hover {
                background-color: #fff5f2;
                color: #ee4d2d;
                border-color: #ee4d2d;
            }
            .text-right {
                text-align: right;
            }
            /* Style for the total payment display input */
            .total-price-display {
                font-size: 1.5rem !important; /* Make it large and prominent */
                font-weight: 600 !important;
                color: #ee4d2d !important;
                background-color: #fff !important; /* Ensure white background */
                border: 1px solid #ddd !important;
            }
            .price-summary {
                border: 1px solid #ddd;
                padding: 15px;
                border-radius: 8px;
                background: #f9f9f9;
            }
            .summary-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 10px;
                padding: 5px 0;
            }
            .summary-item:not(:last-child) {
                border-bottom: 1px dashed #ddd;
            }
            .summary-item.discount {
                color: #D10024;
            }
            .summary-item.total {
                border-top: 2px solid #ddd;
                margin-top: 10px;
                padding-top: 10px;
                font-weight: bold;
                font-size: 1.2em;
            }
            .price {
                font-weight: 600;
            }
            #totalPayment {
                font-size: 1.2em;
                font-weight: bold;
                color: #D10024;
                text-align: right;
                border: none;
                background: transparent;
                width: auto;
                padding: 0;
            }
            #shipFee {
                text-align: right;
                border: none;
                background: transparent;
                width: auto;
                padding: 0;
            }
        </style>
    </head>
    <body>

        <jsp:include page="HomePage/Header.jsp"/>

        <div class="container payment-container">
            <div class="checkout-section">
                <h2><i class="fas fa-shopping-cart"></i> Danh Sách Sản Phẩm Thanh Toán</h2>
                <div class="table-responsive">
                    <table class="table text-center">
                        <thead class="thead-light">
                            <tr>
                                <th>Ảnh</th>
                                <th>Mã sản phẩm</th>
                                <th>Tên Sản Phẩm</th>
                                <th>Số lượng</th>
                                <th>Giá</th>
                                <th>Thành tiền</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${hasOutOfStockItems}">
                                    <!-- Hiển thị thông báo sản phẩm hết hàng -->
                                    <c:if test="${not empty outOfStockProducts}">
                                        <tr style="background-color: #fff3cd; border-left: 4px solid #ffc107;">
                                            <td colspan="7" style="padding: 15px;">
                                                <div style="display: flex; align-items: center;">
                                                    <i class="fas fa-exclamation-triangle" style="color: #856404; margin-right: 10px;"></i>
                                                    <div>
                                                        <strong style="color: #856404;">Sản phẩm hết hàng đã được loại bỏ:</strong>
                                                        <ul style="margin: 5px 0 0 20px; color: #856404;">
                                                            <c:forEach var="productName" items="${outOfStockProducts}">
                                                                <li>${productName}</li>
                                                            </c:forEach>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:if>
                                    
                                    <!-- Hiển thị sản phẩm còn hàng -->
                                    <c:forEach var="item" items="${availableItems}">
                                        <tr>
                                            <td><img class="img-thumb" src="${item.product.mainImage.image_url}" alt="${item.product.name}"/></td>
                                            <td>${item.product.product_id}</td>
                                            <td class="product-name">${item.product.name}</td>
                                            <td>
                                                <form action="CartControl?action=updateCheckout" method="post" class="quantity-group">
                                                    <input type="hidden" name="cartItemId" value="${item.cart_item_id}"/>
                                                    <input type="hidden" name="currentQuantity" value="${item.quantity}"/>
                                                    <button type="submit" name="updateType" value="decrease" class="btn btn-sm btn-quantity" <c:if test="${item.quantity == 1}">disabled</c:if>><i class="fas fa-minus"></i></button>
                                                    <span>${item.quantity}</span>
                                                    <button type="submit" name="updateType" value="increase" class="btn btn-sm btn-quantity"><i class="fas fa-plus"></i></button>
                                                </form>
                                            </td>
                                            <td><fmt:formatNumber value="${item.productVariant != null ? item.productVariant.price : item.product.price}" type="number" minFractionDigits="0"/> đ</td>
                                            <td><fmt:formatNumber value="${(item.productVariant != null ? item.productVariant.price : item.product.price) * item.quantity}" type="number" minFractionDigits="0"/> đ</td>
                                            <td>
                                                <a href="DetailProductControl?product_id=${item.product.product_id}" class="btn btn-info btn-sm">Xem sản phẩm</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <!-- Hiển thị tất cả sản phẩm nếu không có sản phẩm hết hàng -->
                                    <c:forEach var="item" items="${selectedItems}">
                                        <tr>
                                            <td><img class="img-thumb" src="${item.product.mainImage.image_url}" alt="${item.product.name}"/></td>
                                            <td>${item.product.product_id}</td>
                                            <td class="product-name">${item.product.name}</td>
                                            <td>
                                                <form action="CartControl?action=updateCheckout" method="post" class="quantity-group">
                                                    <input type="hidden" name="cartItemId" value="${item.cart_item_id}"/>
                                                    <input type="hidden" name="currentQuantity" value="${item.quantity}"/>
                                                    <button type="submit" name="updateType" value="decrease" class="btn btn-sm btn-quantity" <c:if test="${item.quantity == 1}">disabled</c:if>><i class="fas fa-minus"></i></button>
                                                    <span>${item.quantity}</span>
                                                    <button type="submit" name="updateType" value="increase" class="btn btn-sm btn-quantity"><i class="fas fa-plus"></i></button>
                                                </form>
                                            </td>
                                            <td><fmt:formatNumber value="${item.productVariant != null ? item.productVariant.price : item.product.price}" type="number" minFractionDigits="0"/> đ</td>
                                            <td><fmt:formatNumber value="${(item.productVariant != null ? item.productVariant.price : item.product.price) * item.quantity}" type="number" minFractionDigits="0"/> đ</td>
                                            <td>
                                                <a href="DetailProductControl?product_id=${item.product.product_id}" class="btn btn-info btn-sm">Xem sản phẩm</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                        <tfoot>
                            <tr class="total-row">
                                <td colspan="5" class="text-right font-weight-bold">Tổng tiền sản phẩm:</td>
                                <td colspan="2" class="total-price"><fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="0"/> đ</td>
                            </tr>
                        </tfoot>
                    </table>
                </div>

                <div class="text-right mt-4">
                    <a href="home" class="btn btn-outline-primary">
                        <i class="fas fa-plus-circle"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </div>

            <div class="row">
                <form action="payment" id="frmCreateOrder" method="post">
                    <!-- Phần Thông Tin Giao Hàng -->
                    <div class="col-md-8">
                        <div class="checkout-section">
                            <h4><i class="fas fa-map-marker-alt"></i> Thông Tin Giao Hàng</h4>
                            <input type="hidden" name="totalBill" value="${totalPayment}">
                            
                            <!-- Thêm danh sách sản phẩm được chọn -->
                            <c:choose>
                                <c:when test="${hasOutOfStockItems}">
                                    <c:forEach var="item" items="${availableItems}">
                                        <input type="hidden" name="selectedItems" value="${item.cart_item_id}">
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="item" items="${selectedItems}">
                                        <input type="hidden" name="selectedItems" value="${item.cart_item_id}">
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label for="fullname">Họ tên</label>
                                    <input type="text" id="fullname" name="fullname" class="form-control" required value="${sessionScope.acc != null ? sessionScope.acc.name : ''}">
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="email">Email</label>
                                    <input type="email" id="email" name="email" class="form-control" required value="${sessionScope.acc != null ? sessionScope.acc.email : ''}">
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="phone">Số điện thoại</label>
                                    <input type="text" id="phone" name="phone" class="form-control" required value="${sessionScope.acc != null ? sessionScope.acc.phone : ''}">
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="address">Địa chỉ chi tiết</label>
                                    <input type="text" id="address" name="address" class="form-control" required value="${sessionScope.acc != null ? sessionScope.acc.address : ''}">
                                </div>
                                <div class="form-group col-md-4">
                                    <label for="province">Tỉnh/Thành phố</label>
                                    <select id="province" name="province" class="form-control" required></select>
                                </div>
                                <div class="form-group col-md-4">
                                    <label for="district">Quận/Huyện</label>
                                    <select id="district" name="district" class="form-control" required></select>
                                </div>
                                <div class="form-group col-md-4">
                                    <label for="ward">Phường/Xã</label>
                                    <select id="ward" name="ward" class="form-control" required></select>
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="paymentMethod">Phương thức thanh toán</label>
                                    <select id="paymentMethod" name="paymentMethodId" class="form-control" required>
                                        <c:forEach var="pm" items="${paymentMethods}">
                                            <option value="${pm.paymentMethodId}">${pm.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="form-group col-md-6">
                                    <label for="voucher">Chọn Voucher</label>
                                    <select id="voucher" name="discountId" class="form-control">
                                        <option value="">-- Chọn voucher --</option>
                                        <c:forEach var="voucher" items="${activeVouchers}">
                                            <option value="${voucher.discount_id}" 
                                                    <c:if test="${voucher.discount_id == selectedDiscountId}">selected</c:if>>
                                                ${voucher.name} - 
                                                <c:choose>
                                                    <c:when test="${voucher.discount_type == 'percentage'}">
                                                        Giảm ${voucher.discount_value}%
                                                    </c:when>
                                                    <c:otherwise>
                                                        Giảm ${voucher.discount_value}đ
                                                    </c:otherwise>
                                                </c:choose>
                                            </option>
                                        </c:forEach>
                                    </select>
                                    <c:if test="${appliedDiscount != null}">
                                        <small class="text-success">
                                            <i class="fas fa-check-circle"></i>
                                            Đã áp dụng mã giảm giá: ${appliedDiscount.name}
                                        </small>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Phần Chi Tiết Thanh Toán -->
                    <div class="col-md-4">
                        <div class="price-summary">
                            <h4><i class="fas fa-money-bill"></i> Chi Tiết Thanh Toán</h4>
                            <div class="summary-item">
                                <label>Tổng tiền hàng:</label>
                                <span class="price"><fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="0"/> đ</span>
                            </div>
                            <c:if test="${appliedDiscount != null}">
                                <div class="summary-item discount">
                                    <label>Giảm giá (${appliedDiscount.name}):</label>
                                    <span class="price">-<fmt:formatNumber value="${discountAmount}" type="number" minFractionDigits="0"/> đ</span>
                                </div>
                            </c:if>
                            <div class="summary-item">
                                <label>Phí vận chuyển (GHN):</label>
                                <input type="text" id="shipFee" class="form-control" readonly value="Đang tính...">
                                <input type="hidden" name="shipFee" id="shipFeeHidden">
                            </div>
                            <div class="summary-item total">
                                <label>Tổng thanh toán:</label>
                                <input type="text" id="totalPayment" class="form-control form-control-lg total-price-display" readonly>
                            </div>

                            <div class="text-right mt-4">
                                <button type="submit" class="btn btn-primary btn-lg" id="payBtn" >
                                    <i class="fas fa-credit-card"></i> Thanh toán
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <jsp:include page="HomePage/Footer.jsp"/>

        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>

        <script>
            $(document).ready(function() {
                // Initial load of provinces
                loadProvinces();

                // Event listener for province change
                $('#province').on('change', function() {
                    const provinceId = $(this).val();
                    if (provinceId) {
                        loadDistricts(provinceId);
                        $('#district').val(''); // Clear district selection
                        $('#ward').val('');      // Clear ward selection
                        $('#ward').html('<option value="">-- Chọn Phường/Xã --</option>'); // Reset ward options
                    } else {
                        $('#district').html('<option value="">-- Chọn Quận/Huyện --</option>');
                        $('#ward').html('<option value="">-- Chọn Phường/Xã --</option>');
                        // Reset ship fee and total payment if no province selected
                        $('#shipFee').val('Đang tính...');
                        $('#shipFeeHidden').val('');
                        updateTotalPayment();
                    }
                });

                // Event listener for district change
                $('#district').on('change', function() {
                    const districtId = $(this).val();
                    if (districtId) {
                        loadWards(districtId);
                        $('#ward').val(''); // Clear ward selection
                    } else {
                        $('#ward').html('<option value="">-- Chọn Phường/Xã --</option>');
                    }
                    // Reset ship fee and total payment when district changes
                    $('#shipFee').val('Đang tính...');
                    $('#shipFeeHidden').val('');
                    updateTotalPayment();
                });

                // Event listener for ward change - this is where shipping fee is calculated
                $('#ward').on('change', function() {
                    calculateShippingFee();
                });

                // Initialize total payment on page load
                updateTotalPayment();

                // Xử lý khi người dùng chọn voucher
                $('#voucher').change(function() {
                    var selectedDiscountId = $(this).val();
                    console.log("Selected discount ID: " + selectedDiscountId);
                    
                    // Lấy danh sách selectedItems từ form hiện tại
                    var selectedItems = [];
                    $('input[name="selectedItems"]').each(function() {
                        selectedItems.push($(this).val());
                    });
                    
                    // Tạo form ẩn và submit
                    var form = $('<form></form>');
                    form.attr('method', 'get');
                    form.attr('action', 'CartControl');
                    
                    // Thêm action checkout
                    var actionInput = $('<input />');
                    actionInput.attr('type', 'hidden');
                    actionInput.attr('name', 'action');
                    actionInput.attr('value', 'checkout');
                    form.append(actionInput);
                    
                    // Thêm discountId
                    var discountInput = $('<input />');
                    discountInput.attr('type', 'hidden');
                    discountInput.attr('name', 'discountId');
                    discountInput.attr('value', selectedDiscountId);
                    form.append(discountInput);
                    
                    // Thêm lại tất cả selectedItems
                    selectedItems.forEach(function(itemId) {
                        var itemInput = $('<input />');
                        itemInput.attr('type', 'hidden');
                        itemInput.attr('name', 'selectedItems');
                        itemInput.attr('value', itemId);
                        form.append(itemInput);
                    });
                    
                    // Thêm shipFee nếu có
                    var shipFee = $('#shipFee').val();
                    if (shipFee) {
                        var shipFeeInput = $('<input />');
                        shipFeeInput.attr('type', 'hidden');
                        shipFeeInput.attr('name', 'shipFee');
                        shipFeeInput.attr('value', shipFee);
                        form.append(shipFeeInput);
                    }
                    
                    // Thêm form vào body và submit
                    $('body').append(form);
                    form.submit();
                });
            });

            // Function to decode UTF-8 for address names
            function decodeUtf8(str) {
                try {
                    return decodeURIComponent(escape(str));
                } catch {
                    return str;
                }
            }

            // Load Provinces from GHN API
            async function loadProvinces() {
                const res = await fetch('/ZoneTech_Web/api/address?type=province');
                const data = await res.json();
                const select = document.getElementById('province');
                select.innerHTML = '<option value="">-- Chọn Tỉnh/Thành phố --</option>';
                data.data.forEach(p => {
                    const opt = document.createElement('option');
                    opt.value = p.ProvinceID;
                    opt.text = decodeUtf8(p.ProvinceName);
                    select.appendChild(opt);
                });
            }

            // Load Districts based on selected Province ID
            async function loadDistricts(provinceIdParam) {
                if (!provinceIdParam) return;
                const fetchUrl = '/ZoneTech_Web/api/address?type=district&province_id=' + provinceIdParam;
                const res = await fetch(fetchUrl);
                if (!res.ok) {
                    console.error("Failed to fetch districts:", res.status, res.statusText);
                    return;
                }
                const data = await res.json();
                const select = document.getElementById('district');
                select.innerHTML = '<option value="">-- Chọn Quận/Huyện --</option>';
                data.data?.forEach(d => {
                    const opt = document.createElement('option');
                    opt.value = d.DistrictID;
                    opt.text = decodeUtf8(d.DistrictName);
                    select.appendChild(opt);
                });
            }

            // Load Wards based on selected District ID
            async function loadWards(districtIdParam) {
                if (!districtIdParam) return;
                const fetchUrl = '/ZoneTech_Web/api/address?type=ward&district_id=' + districtIdParam;
                const res = await fetch(fetchUrl);
                if (!res.ok) {
                    console.error("Failed to fetch wards:", res.status, res.statusText);
                    return;
                }
                const data = await res.json();
                const select = document.getElementById('ward');
                select.innerHTML = '<option value="">-- Chọn Phường/Xã --</option>';
                data.data?.forEach(w => {
                    const opt = document.createElement('option');
                    opt.value = w.WardCode;
                    opt.text = decodeUtf8(w.WardName);
                    select.appendChild(opt);
                });
            }

            // Calculate Shipping Fee using GHN API
            async function calculateShippingFee() {
                const provinceId = document.getElementById('province').value;
                const districtId = document.getElementById('district').value;
                const wardCode = document.getElementById('ward').value;

                const payBtn = document.querySelector('button[type="submit"].btn-success');

                if (!provinceId || !districtId || !wardCode) {
                    document.getElementById('shipFee').value = 'Vui lòng chọn đầy đủ địa chỉ';
                    document.getElementById('shipFeeHidden').value = '';
                    if (payBtn) payBtn.disabled = true;
                    updateTotalPayment();
                    return;
                }

                // Show "Calculating..." while waiting for API response
                document.getElementById('shipFee').value = 'Đang tính...';
                if (payBtn) payBtn.disabled = true; // Disable button during calculation

                // GHN API parameters (example values, adjust as needed)
                const from_district = 1542; // Example: Your shop's district ID
                const service_id = 53321;   // Example: Standard GHN service ID
                const weight = 1000;        // Example: 1000 grams (1kg) - you might need to calculate total cart weight
                const insurance_value = 500000; // Example: 500,000 VND insurance value
                const length = 15, width = 15, height = 15; // Example: Package dimensions

                try {
                    const res = await fetch('/ZoneTech_Web/ghn/fee', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body:
                            'from_district=' + from_district +
                            '&to_district=' + encodeURIComponent(districtId) +
                            '&to_ward_code=' + encodeURIComponent(wardCode) +
                            '&service_id=' + service_id +
                            '&weight=' + weight +
                            '&insurance_value=' + insurance_value +
                            '&length=' + length + '&width=' + width + '&height=' + height
                    });
                    const data = await res.json();

                    console.log('[DEBUG] Fee API response:', data);

                    let fee = data.shipFee || data.fee || (data.data && data.data.total);

                    if (fee !== undefined && fee !== null) {
                        document.getElementById('shipFee').value = fee.toLocaleString() + ' đ';
                        document.getElementById('shipFeeHidden').value = fee;
                        if (payBtn) payBtn.disabled = false;
                    } else if (data.code === 400 && data.message && data.message.includes('route not found service')) {
                        document.getElementById('shipFee').value = 'Khu vực này chưa hỗ trợ GHN';
                        document.getElementById('shipFeeHidden').value = '';
                        if (payBtn) payBtn.disabled = true;
                    } else {
                        document.getElementById('shipFee').value = 'Không thể tính phí vận chuyển';
                        document.getElementById('shipFeeHidden').value = '';
                        if (payBtn) payBtn.disabled = true;
                    }
                } catch (err) {
                    console.error("Error calculating shipping fee:", err);
                    document.getElementById('shipFee').value = 'Lỗi khi tính phí vận chuyển';
                    document.getElementById('shipFeeHidden').value = '';
                    if (payBtn) payBtn.disabled = true;
                } finally {
                    updateTotalPayment();
                }
            }

            // Lưu các giá trị từ server
            const initialCartTotal = parseFloat('${cartTotal}');
            const initialDiscountAmount = parseFloat('${discountAmount != null ? discountAmount : 0}');

            function updateTotalPayment() {
                const shipFeeStr = document.getElementById('shipFeeHidden').value;
                const shipFee = Number(shipFeeStr) || 0;
                
                // Tổng sau giảm giá
                const totalAfterDiscount = initialCartTotal - initialDiscountAmount;
                
                // Tổng cuối cùng = (Tổng hàng - Giảm giá) + Phí ship
                const finalTotal = totalAfterDiscount + shipFee;
                
                // Hiển thị tổng thanh toán
                document.getElementById('totalPayment').value = finalTotal.toLocaleString() + ' đ';
            }

            // Gọi hàm khi trang load và khi có thay đổi về ship fee
            document.addEventListener('DOMContentLoaded', updateTotalPayment);

            // Cập nhật khi phí ship thay đổi
            document.getElementById('shipFeeHidden').addEventListener('change', updateTotalPayment);

            // Cập nhật khi chọn voucher
            $('#voucher').change(function() {
                var selectedDiscountId = $(this).val();
                var form = $('<form></form>');
                form.attr('method', 'get').attr('action', 'CartControl');
                form.append($('<input />').attr('type', 'hidden').attr('name', 'action').attr('value', 'checkout'));
                form.append($('<input />').attr('type', 'hidden').attr('name', 'discountId').attr('value', selectedDiscountId));
                
                // Thêm shipFee vào form nếu có
                var shipFee = $('#shipFeeHidden').val();
                if (shipFee) {
                    form.append($('<input />').attr('type', 'hidden').attr('name', 'shipFee').attr('value', shipFee));
                }
                
                $('body').append(form);
                form.submit();
            });
        </script>
    </body>
</html>