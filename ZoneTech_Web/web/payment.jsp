<%-- 
    Document   : payment.jsp
    Created on : 6 Mar 2025, 4:28:59 pm
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh Toán Đơn Hàng</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; border: 1px solid #ddd; text-align: center; }
        th { background-color: #f4f4f4; }
        .total { font-weight: bold; }
        button { padding: 10px 15px; background-color: #28a745; color: white; border: none; cursor: pointer; margin-top: 20px; }
        button:hover { background-color: #218838; }
    </style>
</head>
<body>
    <h2>Danh Sách Sản Phẩm Thanh Toán</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Tên Sản Phẩm</th>
                <th>Số lượng</th>
                <th>Giá</th>
                <th>Thành tiền</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${cartItems}">
                <tr>
                    <td>${item.product.product_id}</td>
                    <td>${item.product.name}</td>
                    <td>${item.quantity}</td>
                    <td><fmt:formatNumber value="${item.productVariant != null ? item.productVariant.price : item.product.price}" type="number" minFractionDigits="0"/> vnd</td>
                    <td><fmt:formatNumber value="${(item.productVariant != null ? item.productVariant.price : item.product.price) * item.quantity}" type="number" minFractionDigits="0"/> vnd</td>
                </tr>
            </c:forEach>
        </tbody>
        <tfoot>
            <tr>
                <td colspan="4" class="total">Tổng Tiền:</td>
                <td class="total"><fmt:formatNumber value="${cartTotal}" type="number" minFractionDigits="0"/> vnd</td>
            </tr>
        </tfoot>
    </table>

    <form action="payment" method="post">
        <input type="hidden" name="totalBill" value="${cartTotal}">
        <button type="submit">Đặt Mua</button>
    </form>
</body>
</html>
