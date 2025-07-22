<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Quản Lý Khuyến Mãi</title>
                <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
                <style>
                    .error-message {
                        color: red;
                        margin-bottom: 10px;
                    }
                </style>
            </head>

            <body>
                <div class="container mt-5">
                    <h1 class="mb-4">Quản lý Khuyến Mãi</h1>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                            ${error}
                        </div>
                    </c:if>

                    <c:if test="${not empty sessionScope.success_message}">
                        <div class="alert alert-success">
                            ${sessionScope.success_message}
                            <% session.removeAttribute("success_message"); %>
                        </div>
                    </c:if>

                    <!-- Form thêm/sửa khuyến mãi -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h2 class="card-title">${empty discount ? 'Thêm mới' : 'Cập nhật'} khuyến mãi</h2>
                        </div>
                        <div class="card-body">
                            <form
                                action="${pageContext.request.contextPath}/discount${empty discount ? '/add' : '/update'}"
                                method="POST">
                                <c:if test="${not empty discount}">
                                    <input type="hidden" name="id" value="${discount.discount_id}">
                                </c:if>

                                <div class="form-group">
                                    <label for="startDate">Ngày bắt đầu:</label>
                                    <input type="date" class="form-control" id="startDate" name="startDate"
                                        value="${discount.startDate}" required>
                                </div>

                                <div class="form-group">
                                    <label for="endDate">Ngày kết thúc:</label>
                                    <input type="date" class="form-control" id="endDate" name="endDate"
                                        value="${discount.endDate}" required>
                                </div>

                                <div class="form-group">
                                    <label for="discountType">Loại khuyến mãi:</label>
                                    <select class="form-control" id="discountType" name="discountType" required>
                                        <option value="Percentage" ${discount.discountType=='Percentage' ? 'selected'
                                            : '' }>Phần trăm</option>
                                        <option value="Fixed" ${discount.discountType=='Fixed' ? 'selected' : '' }>Số
                                            tiền cố định</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="condition">Điều kiện áp dụng:</label>
                                    <input type="text" class="form-control" id="condition" name="condition"
                                        value="${discount.condition}" required>
                                </div>

                                <div class="form-group">
                                    <label for="amount">Giá trị khuyến mãi:</label>
                                    <input type="number" step="0.01" class="form-control" id="amount" name="amount"
                                        value="${discount.amount}" required>
                                </div>

                                <div class="form-group">
                                    <label for="promotionId">Mã chương trình khuyến mãi:</label>
                                    <input type="number" class="form-control" id="promotionId" name="promotionId"
                                        value="${discount.promotion_id}" required>
                                </div>

                                <div class="form-group mt-3">
                                    <button type="submit" class="btn btn-primary">${empty discount ? 'Thêm mới' : 'Cập
                                        nhật'}</button>
                                    <a href="${pageContext.request.contextPath}/discount"
                                        class="btn btn-secondary">Hủy</a>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Danh sách khuyến mãi -->
                    <div class="card">
                        <div class="card-header">
                            <h2 class="card-title">Danh sách khuyến mãi</h2>
                        </div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Ngày bắt đầu</th>
                                        <th>Ngày kết thúc</th>
                                        <th>Loại</th>
                                        <th>Điều kiện</th>
                                        <th>Giá trị</th>
                                        <th>Mã KM</th>
                                        <th>Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${discounts}" var="d">
                                        <tr>
                                            <td>${d.discount_id}</td>
                                            <td>
                                                <fmt:formatDate value="${d.startDate}" pattern="dd/MM/yyyy" />
                                            </td>
                                            <td>
                                                <fmt:formatDate value="${d.endDate}" pattern="dd/MM/yyyy" />
                                            </td>
                                            <td>${d.discountType}</td>
                                            <td>${d.condition}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${d.discountType == 'Percentage'}">
                                                        ${d.amount}%
                                                    </c:when>
                                                    <c:otherwise>
                                                        <fmt:formatNumber value="${d.amount}" type="currency"
                                                            currencySymbol="₫" />
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>${d.promotion_id}</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/discount/edit?id=${d.discount_id}"
                                                    class="btn btn-sm btn-primary">Sửa</a>
                                                <a href="${pageContext.request.contextPath}/discount/delete?id=${d.discount_id}"
                                                    class="btn btn-sm btn-danger"
                                                    onclick="return confirm('Bạn có chắc muốn xóa khuyến mãi này?')">Xóa</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
                <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
                <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
            </body>

            </html>