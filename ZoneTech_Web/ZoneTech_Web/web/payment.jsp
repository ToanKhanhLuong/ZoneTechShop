<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Thanh Toán Đơn Hàng</title>

        <style>
            .payment-container {
                margin-top: 30px;
                margin-bottom: 50px;
                font-family: 'Poppins', sans-serif;
                background: #f9f9f9;
                padding: 20px;
            }
            .payment-container h2 {
                font-weight: 600;
                margin-bottom: 30px;
            }
            .payment-container .table td, .payment-container .table th {
                vertical-align: middle;
            }
            .payment-container .form-section {
                background: #fff;
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 0 8px rgba(0,0,0,0.05);
                margin-top: 30px;
            }
            .btn-quantity {
                width: 30px;
                height: 30px;
                padding: 0;
                font-size: 16px;
            }
            .img-thumb {
                width: 80px;
                height: auto;
                object-fit: cover;
            }
        </style>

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
    </head>
    <body>

        <jsp:include page="HomePage/Header.jsp"/>

        <div class="container payment-container">
            <h2>🧾 Danh Sách Sản Phẩm Thanh Toán</h2>
            <table class="table table-bordered text-center bg-white">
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
                    <c:forEach var="item" items="${cartItems}">
                        <tr>
                            <td><img class="img-thumb" src="${item.product.mainImage.image_url}" alt="${item.product.name}"/></td>
                            <td>${item.product.product_id}</td>
                            <td>${item.product.name}</td>
                            <td>
                                <form action="CartControl?action=updateCheckout" method="post" style="display: flex; justify-content: center; align-items: center; gap: 5px;">
                                    <input type="hidden" name="cartItemId" value="${item.cart_item_id}"/>
                                    <input type="hidden" name="currentQuantity" value="${item.quantity}"/>
                                    <button type="submit" name="updateType" value="decrease" class="btn btn-sm btn-secondary btn-quantity" <c:if test="${item.quantity == 1}">disabled</c:if>>-</button>
                                    <span>${item.quantity}</span>
                                    <button type="submit" name="updateType" value="increase" class="btn btn-sm btn-secondary btn-quantity">+</button>
                                </form>
                            </td>
                            <td><fmt:formatNumber value="${item.productVariant != null ? item.productVariant.price : item.product.price}" type="number" minFractionDigits="0"/> đ</td>
                            <td><fmt:formatNumber value="${(item.productVariant != null ? item.productVariant.price : item.product.price) * item.quantity}" type="number" minFractionDigits="0"/> đ</td>
                            <td>
                                <a href="DetailProductControl?product_id=${item.product.product_id}" class="btn btn-info btn-sm">Xem sản phẩm</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="5" class="text-right font-weight-bold">Tổng tiền:</td>
                        <td colspan="2" class="font-weight-bold text-danger"><fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="0"/> đ</td>
                    </tr>
                </tfoot>
            </table>

            <div class="text-right mb-3">
                <a href="home" class="btn btn-outline-primary">➕ Tiếp tục mua sắm</a>
            </div>

            <!-- Form Thông tin giao hàng -->
            <div class="form-section">
                <h4>📦 Thông Tin Giao Hàng</h4>
                <form action="payment" method="post">
                    <input type="hidden" name="totalBill" value="${cartTotal}">
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label>Họ tên</label>
                            <input type="text" name="fullname" class="form-control" required>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Số điện thoại</label>
                            <input type="text" name="phone" class="form-control" required>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Địa chỉ</label>
                            <input type="text" name="address" class="form-control" required>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Phương thức thanh toán</label>
                            <select name="paymentMethodId" class="form-control" required>
                                <c:forEach var="pm" items="${paymentMethods}">
                                    <option value="${pm.paymentMethodId}">${pm.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="text-right">
                        <button type="submit" class="btn btn-success btn-lg">✅ Thanh Toán Ngay</button>
                    </div>
                </form>
            </div>
        </div>

        <jsp:include page="HomePage/Footer.jsp"/>

        <!-- JS -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>

    </body>
</html>
