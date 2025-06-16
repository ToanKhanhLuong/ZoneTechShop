<%-- 
    Document   : PcGaming
    Created on : May 29, 2025, 4:53:58 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="dao.BrandDAO" %>
<%@ page import="entity.Brand" %>
<%@ page import="java.util.List" %>

<%
    BrandDAO brandDAO = new BrandDAO();
    List<Brand> brands = brandDAO.getAllBrands();
    request.setAttribute("brands", brands);

    String brand = request.getParameter("brand");
    String brandId = request.getParameter("brand_id");
    String brandToFilter = (brandId != null && !brandId.isEmpty()) ? brandId : brand;

    if (brandToFilter != null && !brandToFilter.isEmpty()) {
        request.setAttribute("selectedBrand", brandToFilter);
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            .brand-filter {
                margin: 10px auto; /* Căn giữa theo chiều ngang */
                padding: 10px;
                background-color: #f0f4f8; /* Màu nền nhẹ nhàng */
                border-radius: 5px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                max-width: 300px; /* Giới hạn chiều rộng tối đa */
                transition: all 0.3s ease; /* Hiệu ứng chuyển động mượt mà */
            }
            .brand-filter:hover {
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Hiệu ứng hover */
            }
            .brand-filter h4 {
                margin-bottom: 5px;
                color: #2c3e50; /* Màu chữ đậm hơn */
                font-size: 14px;
            }
            #brand-select {
                width: 100%;
                padding: 8px;
                border: 1px solid #bdc3c7;
                border-radius: 4px;
                background-color: white;
                font-size: 14px;
                transition: border-color 0.3s ease; /* Hiệu ứng chuyển động cho border */
            }
            #brand-select:focus {
                outline: none;
                border-color: #3498db; /* Màu viền khi focus */
            }
        </style>
    </head>
    <body>
        <div class="brand-filter">
            <h4>Lọc theo thương hiệu:</h4>
            <select id="brand-select" onchange="filterByBrand(this.value)">
                <option value="">Tất cả thương hiệu</option>
                <c:forEach var="brand" items="${brands}">
                    <option value="${brand.brand_id}">${brand.name}</option>
                </c:forEach>
            </select>
        </div>

        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">

                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">PC Gaming</h3>

                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab2" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-2\t">
                                        <c:forEach var="product" items="${pcGamingProducts}">
                                            <!-- product -->
                                            <div class="product">
                                                <div class="product-img">
                                                    <img src="<c:out value='${(product.mainImage.image_url != null) ? product.mainImage.image_url : "#"}'/>" alt="<c:out value='${product.name}'/>" style="width: 250px; height: 250px; object-fit: cover;">
                                                    <div class="product-label">
                                                        <%-- Add sale/new labels based on product data if available --%>
                                                    </div>
                                                </div>
                                                <div class="product-body">
                                                    <p class="product-category"><c:out value='${product.category.name}'/></p>
                                                    <h3 class="product-name"><a href="DetailProductControl?product_id=${product.product_id}"><c:out value='${product.name}'/></a></h3>
                                                    <h4 class="product-price"><c:out value='${product.price}'/> <del class="product-old-price"></del></h4>
                                                    <div class="product-rating">
                                                        <%-- Add product rating based on feedback data if available --%>
                                                    </div>
                                                    <div class="product-btns">
                                                        <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                        <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                        <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                    </div>
                                                </div>
                                                <div class="add-to-cart">
                                                    <button class="add-to-cart-btn" data-product-id="<c:out value='${product.product_id}'/>"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                                </div>
                                            </div>
                                            <!-- /product -->
                                        </c:forEach>
                                    </div>
                                    <div id="slick-nav-2" class="products-slick-nav"></div>
                                </div>
                                <!-- /tab -->
                            </div>
                        </div>
                    </div>
                    <!-- /Products tab & slick -->
                </div>
                <!-- /row -->
            </div>
        </div>

        <script>
            function filterByBrand(brandId) {
                window.location.href = 'home-filter?brand_id=' + brandId;
            }
        </script>
    </body>
</html>
