<%-- 
    Document   : GamingGear
    Created on : May 29, 2025, 4:56:46 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gaming Gear</title>
        <style>
            .btn-sm {
                padding: 2px 5px;
                font-size: 12px;
                margin-top: 5px;
                background: #D10024;
                color: #fff;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            .btn-sm:hover {
                background: #a8001a;
            }
            .btn-sm[data-stock="0"] {
                background: #ccc;
                cursor: not-allowed;
            }
            .product-widget {
                margin-bottom: 10px;
            }
        </style>
    </head>
    <body>
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">Gaming Gear</h4>
                            <div class="section-nav">
                                <div id="slick-nav-3" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-3">
                            <div>
                                <c:forEach var="product" items="${gamingGearProducts}" varStatus="status">
                                    <c:if test="${status.index < 3}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product07.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>

                            <div>
                                <c:forEach var="product" items="${gamingGearProducts}" varStatus="status">
                                    <c:if test="${status.index >= 3 && status.index < 6}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product01.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">Linh kiện điện tử</h4>
                            <div class="section-nav">
                                <div id="slick-nav-4" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-4">
                            <div>
                                <c:forEach var="product" items="${linhKienProducts}" varStatus="status">
                                    <c:if test="${status.index < 3}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product04.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>

                            <div>
                                <c:forEach var="product" items="${linhKienProducts}" varStatus="status">
                                    <c:if test="${status.index >= 3 && status.index < 6}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product07.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>
                    </div>

                    <div class="clearfix visible-sm visible-xs"></div>

                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">PC Workstation</h4>
                            <div class="section-nav">
                                <div id="slick-nav-5" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-5">
                            <div>
                                <c:forEach var="product" items="${pcWorkstationProducts}" varStatus="status">
                                    <c:if test="${status.index < 3}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product01.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>

                            <div>
                                <c:forEach var="product" items="${pcWorkstationProducts}" varStatus="status">
                                    <c:if test="${status.index >= 3 && status.index < 6}">
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                                <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "./img/product04.png"}'/>" alt="<c:out value='${product.name}'/>" style="width: 60px; height: 60px; object-fit: cover;">
                                    </div>
                                    <div class="product-body">
                                                <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                <h4 class="product-price">
                                                    <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/> VNĐ
                                                </h4>
                                                <button class="add-to-cart-btn btn-sm" data-product-id="<c:out value='${product.product_id}'/>" data-stock="<c:out value='${product.stock}'/>">
                                                    <i class="fa fa-shopping-cart"></i> 
                                                    <c:choose>
                                                        <c:when test="${product.stock > 0}">
                                                            add to cart
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span style="color: #ff0000;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </button>
                                    </div>
                                </div>
                                <!-- /product widget -->
                                    </c:if>
                                </c:forEach>
                            </div>
                        </div>
                    </div>

                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
    </body>
</html>
