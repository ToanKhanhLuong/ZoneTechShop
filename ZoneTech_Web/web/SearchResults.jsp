<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<<<<<<< HEAD
=======
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Kết quả tìm kiếm - ZoneTech</title>

        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- NAVIGATION -->
        <jsp:include page="HomePage/Navigation.jsp"/>
        <!-- /NAVIGATION -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <!-- SEARCH RESULTS -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">Kết quả tìm kiếm cho "${txtSearch}"</h3>
                            <p>Tìm thấy ${searchCount} sản phẩm</p>
                        </div>
                    </div>

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <!-- Products -->
                            <c:forEach var="product" items="${searchResults}">
                                <div class="col-md-4 col-xs-6">
                                    <div class="product">
                                        <div class="product-img">
                                            <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "#"}'/>" alt="<c:out value='${product.name}'/>">
                                        </div>
                                        <div class="product-body">
                                            <p class="product-category"><c:out value='${product.category.name}'/></p>
                                            <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
<<<<<<< HEAD
                                            <h4 class="product-price"><c:out value='${product.price}'/> VNĐ</h4>
=======
                                            <h4 class="product-price"><fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/> ₫</h4>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
                                            <div class="product-rating">
                                                <i class="fa fa-star"></i>
                                                <i class="fa fa-star"></i>
                                                <i class="fa fa-star"></i>
                                                <i class="fa fa-star"></i>
                                                <i class="fa fa-star"></i>
                                            </div>
                                            <div class="product-btns">
                                                <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">Yêu thích</span></button>
                                                <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">So sánh</span></button>
                                                <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">Xem nhanh</span></button>
                                            </div>
                                        </div>
                                        <div class="add-to-cart">
                                            <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i>Thêm vào giỏ</button>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                            
                            <c:if test="${empty searchResults}">
                                <div class="col-md-12">
                                    <div class="alert alert-info text-center">
                                        <h4>Không tìm thấy sản phẩm nào phù hợp.</h4>
<<<<<<< HEAD
                                        <p>Vui lòng thử lại với từ khóa khác hoặc xem các sản phẩm của chúng tôi <a href="productList">tại đây</a>.</p>
=======
                                        <p>Vui lòng thử lại với từ khóa khác hoặc xem các sản phẩm của chúng tôi <a href="HomePage.jsp">tại đây</a>.</p>
>>>>>>> 53a6731797939c104f323970e1723902713a3828
                                    </div>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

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
    </body>
</html> 
