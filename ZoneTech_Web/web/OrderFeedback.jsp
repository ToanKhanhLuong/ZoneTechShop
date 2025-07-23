<%-- 
    Document   : OrderFeedback
    Created on : Jul 23, 2025, 10:44:09 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Đánh giá đơn hàng!</title>
    </head>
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

    
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        
        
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
        
        <%-- Hiển thị form đánh giá nếu có danh sách sản phẩm --%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <c:if test="${not empty products && not empty order_id}">
            <div class="container mt-5 mb-5">
                <h2 class="text-center mb-4">Đánh giá sản phẩm trong đơn hàng #${order_id}</h2>
                <form action="OrderFeedbackServlet" method="post">
                    <input type="hidden" name="order_id" value="${order_id}"/>
                    <c:forEach var="product" items="${products}">
                        <div class="card mb-4">
                            <div class="card-body">
                                <div class="row align-items-center">
                                    <div class="col-md-2 text-center">
                                        <img src="${product.mainImage != null ? product.mainImage.image_url : 'img/default-product.jpg'}" alt="${product.name}" class="img-thumbnail" style="max-width: 80px;">
                                    </div>
                                    <div class="col-md-4">
                                        <h5>${product.name}</h5>
                                    </div>
                                    <div class="col-md-3">
                                        <label>Đánh giá:</label>
                                        <select name="rating_${product.product_id}" class="form-control" required>
                                            <option value="">Chọn</option>
                                            <option value="1">1 ⭐</option>
                                            <option value="2">2 ⭐</option>
                                            <option value="3">3 ⭐</option>
                                            <option value="4">4 ⭐</option>
                                            <option value="5">5 ⭐</option>
                                        </select>
                                    </div>
                                    <div class="col-md-3">
                                        <label>Nhận xét:</label>
                                        <textarea name="comment_${product.product_id}" class="form-control" rows="2" placeholder="Nhận xét về sản phẩm..."></textarea>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <div class="text-center">
                        <button type="submit" class="btn btn-success btn-lg">Gửi đánh giá</button>
                    </div>
                </form>
            </div>
        </c:if>
        
    </body>
</html>
