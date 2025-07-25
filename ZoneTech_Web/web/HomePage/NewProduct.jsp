<%-- Document : NewProduct Created on : May 29, 2025, 4:53:16 PM Author : admin --%>

<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>

    <body>
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">SẢN PHẨM MỚI</h3>
                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab1" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-1">
                                        <c:forEach var="product" items="${newestProducts}">
                                            <!-- product -->
                                            <div class="product">
                                                <div class="product-img">
                                                    <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "
                                                                              #"}' />" alt="
                                                           <c:out value='${product.name}' />">
                                                    <div class="product-label">
                                                        <span class="new">NEW</span>
                                                    </div>
                                                </div>
                                                <div class="product-body">
                                                    <p class="product-category">
                                                        <c:out value='${product.category.name}' />
                                                    </p>
                                                    <h3 class="product-name">
                                                        <a
                                                            href="DetailProductControl?product_id=${product.product_id}">
                                                            <c:choose>
                                                                <c:when
                                                                    test="${fn:length(product.name) > 50}">
                                                                    <c:out
                                                                        value='${fn:substring(product.name, 0, 50)}' />
                                                                    ...
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <c:out value='${product.name}' />
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </a>
                                                    </h3>
                                                    <h4 class="product-price">
                                                        <fmt:formatNumber value="${product.price}"
                                                                          type="number" pattern="#,#00" /> VNĐ
                                                        <del class="product-old-price"></del>
                                                    </h4>
                                                    <div class="product-rating">
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                        <i class="fa fa-star"></i>
                                                    </div>
                                                    <div class="product-btns">
                                                        <button class="add-to-wishlist"
                                                                data-variant-id="<c:out value='${product.product_id}'/>"><i
                                                                class="fa fa-heart-o"></i><span
                                                                class="tooltipp">add to
                                                                wishlist</span></button>
                                                        <button class="add-to-compare"><i
                                                                class="fa fa-exchange"></i><span
                                                                class="tooltipp">add to
                                                                compare</span></button>
                                                        <button class="quick-view"><i
                                                                class="fa fa-eye"></i><span
                                                                class="tooltipp">quick
                                                                view</span></button>
                                                    </div>
                                                </div>
                                                <div class="add-to-cart">
                                                    <button class="add-to-cart-btn"
                                                            data-product-id="<c:out value='${product.product_id}'/>"><i
                                                            class="fa fa-shopping-cart"></i> add to
                                                        cart</button>
                                                </div>
                                            </div>
                                            <!-- /product -->
                                        </c:forEach>
                                    </div>
                                    <div id="slick-nav-1" class="products-slick-nav"></div>
                                </div>
                                <!-- /tab -->
                            </div>
                        </div>
                    </div>
                    <!-- /Products tab & slick -->
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
    </body>

</html>