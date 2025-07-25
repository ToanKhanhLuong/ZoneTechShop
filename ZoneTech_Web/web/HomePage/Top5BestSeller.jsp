<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Top 5 Sản phẩm bán chạy nhất</title>
    </head>
    <body>
        <div class="section">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">TOP 5 SẢN PHẨM BÁN CHẠY NHẤT</h3>
                        </div>
                    </div>
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <div id="tab-bestseller" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-bestseller">
                                        <c:forEach var="product" items="${bestSellerProducts}">
                                            <div class="product">
                                                <div class="product-img">
                                                    <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "#"}'/>" alt="<c:out value='${product.name}'/>" style="width: 250px; height: 250px; object-fit: cover;">
                                                </div>
                                                <div class="product-body">
                                                    <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                    <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                    <h4 class="product-price">
                                                        <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                    </h4>
                                                    <div class="product-rating">
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                    </div>
                                                    <div class="product-btns">
                                                        <button class="add-to-wishlist" data-variant-id="<c:out value='${product.product_id}'/>"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                        <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                        <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                    </div>
                                                    <div style="margin-top:8px;font-weight:bold;color:#D10024;">Đã bán: ${product.soldQuantity}</div>
                                                </div>
                                                <div class="add-to-cart">
                                                    <button class="add-to-cart-btn" data-product-id="<c:out value='${product.product_id}'/>"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                    <div id="slick-nav-bestseller" class="products-slick-nav"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html> 