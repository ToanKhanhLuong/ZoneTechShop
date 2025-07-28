<%-- Document : Header Created on : May 29, 2025, 4:41:46 PM Author : admin --%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

            <head>

            </head>
            <!-- HEADER -->
            <header>
                <!-- TOP HEADER -->
                <div id="top-header">
                    <div class="container">
                        <ul class="header-links pull-left">
                            <li><a href="ContactUs.jsp"><i class="fa fa-phone"></i> 0337152569</a></li>
                            <li><a href="ContactUs.jsp"><i class="fa fa-envelope-o"></i> zonetech@.com</a></li>
                            <li><a href="ContactUs.jsp"><i class="fa fa-map-marker"></i> FPT</a></li>
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 1}">
                                <li class="nav-item">
                                    <a class="nav-link" href="FeedbackWeb.jsp">Feedback</a>
                                </li>
                            </c:if>
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 5}">
                                <li class="nav-item">
                                    <a class="nav-link" href="FeedbackWebControl?service=viewFeedback">Feedback
                                        Console</a>
                                </li>
                            </c:if>
                        </ul>
                        <ul class="header-links pull-right">
                            <!--                1. Quyền admin-->
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 5}">
                                <li class="nav-item">
                                    <a class="nav-link" href="AdminConsole.jsp">Admin Console</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>

                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 6}">
                                <li class="nav-item">
                                    <a class="nav-link" href="manager-product">Warehouse Console</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>

                            <!--                    2.Quyền Manager-->
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 4}">
                                <li class="nav-item">
                                    <a class="nav-link" href="manager">Manager Console</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>

                            <!--                    Quyền Customer-->
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 1}">
                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>
                            <!--                    Quyền Shipper-->
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 2}">
                                <li class="nav-item">
                                    <a class="nav-link" href="ShipperConsole.jsp">Shipper Console</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>
                            <!--                    Quyền Sale Console-->
                            <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 3}">
                                <li class="nav-item">
                                    <a class="nav-link" href="DiscountManagement.jsp">Sale Console</a>
                                </li>

                                <li class="nav-item">
                                    <a class="nav-link" href="Profile.jsp">Hello ${sessionScope.acc.name}</a>
                                </li>

                            </c:if>
                            <c:if test="${sessionScope.acc == null}">
                                <li class="nav-item">
                                    <a class="nav-link" href="Login.jsp">Login</a>
                                </li>
                            </c:if>
                            <c:if test="${sessionScope.acc != null}">
                                <li class="nav-item">
                                    <a class="nav-link" href="LoginControl?service=logout">Logout</a>
                                </li>
                            </c:if>

                        </ul>
                    </div>
                </div>
                <!-- /TOP HEADER -->

                <!-- MAIN HEADER -->
                <div id="header">
                    <!-- container -->
                    <div class="container">
                        <!-- row -->
                        <div class="row">

                            <!-- LOGO (mới, bên trái cạnh search) -->
                            <div class="col-md-1">
                                <div class="header-logo"
                                    style="display: flex; align-items: center; gap: 15px; padding-top: 5px">
                                    <a href="productList" class="logo">
                                        <img src="img/logoWebsite.jpg" alt="ZoneTech Logo"
                                            style="height:60px; width:auto; padding-top: 10px">
                                    </a>

                                </div>
                            </div>
                            <!-- /LOGO -->

                            <!-- SEARCH BAR (dịch sang trái, sát logo) -->
                            <div class="col-md-5">
                                <div class="header-search" style="padding-top: 22px">
                                    <form action="search" method="post">
                                        <input name="txt" type="text" class="input" placeholder="Search here">
                                        <button type="submit" class="search-btn">Tìm kiếm</button>
                                    </form>
                                </div>

                            </div>
                            <!-- /SEARCH BAR -->




                            <!-- ACCOUNT (các nút sang phải) -->
                            <div class="col-md-6 clearfix">
                                <div class="header-ctn">

                                    <!-- Filter -->
                                    <div>
                                        <a href="home-filter" class="btn btn-outline-danger btn-sm"
                                            style="min-width: 120px;">
                                            <i class="fa fa-sliders" style="margin-right: 3px;"></i> Bộ lọc
                                        </a>
                                    </div>
                                    <!-- /Filter -->

                                    <!-- Wishlist -->
                                    <div>
                                        <a href="WishlistControl">
                                            <i class="fa fa-heart-o"></i>
                                            <span>Yêu thích</span>
                                            <div class="qty">2</div>
                                        </a>
                                    </div>
                                    <!-- /Wishlist -->

                                    <!-- My Orders (only show if logged in) -->
                                    <c:if test="${sessionScope.acc != null}">
                                        <div>
                                            <a href="orderView">
                                                <i class="fa fa-list-alt"></i>
                                                <span>Đơn hàng của bạn</span>
                                            </a>
                                        </div>
                                    </c:if>
                                    <!-- /My Orders -->

                                    <!-- Build PC -->
                                    <div>
                                        <a href="pc-config">
                                            <i class="fa fa-wrench"></i>
                                            <span>Xây dựng cấu hình</span>
                                        </a>
                                    </div>
                                    <!-- /Build PC -->


                                    <!-- Order Lookup -->
                                    <div>
                                        <a href="#">
                                            <i class="fa fa-search"></i>
                                            <span>Tra cứu đơn hàng</span>
                                        </a>
                                    </div>
                                    <!-- /Order Lookup -->

                                    <!-- Cart -->
                                    <div class="dropdown">
                                        <a class="dropdown-toggle" data-toggle="dropdown" aria-expanded="true">
                                            <i class="fa fa-shopping-cart"></i>
                                            <span>Giỏ hàng</span>
                                            <div class="qty">
                                                <c:out value="${sessionScope.cartItems != null ? sessionScope.cartItems.size() : 0}"/>
                                            </div>
                                        </a>
                                        <div class="cart-dropdown">
                                            <div class="cart-list">
                                                <c:forEach var="item" items="${sessionScope.cartItems}">
                                                    <div class="product-widget">
                                                        <div class="product-img">
                                                            <img src="<c:out value='${item.product.mainImage.image_url}'/>" alt="">
                                                        </div>
                                                        <div class="product-body">
                                                            <h3 class="product-name">
                                                                <a href="DetailProductControl?product_id=${item.product.product_id}">
                                                                    <c:out value="${item.product.name}"/>
                                                                </a>
                                                            </h3>
                                                            <h4 class="product-price">
                                                                <span class="qty"><c:out value="${item.quantity}"/>x</span>
                                                                <c:choose>
                                                                    <c:when test="${item.productVariant != null}">
                                                                        <fmt:formatNumber value="${item.productVariant.price}" type="number" pattern="#.###"/>đ
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <fmt:formatNumber value="${item.product.price}" type="number" pattern="#.###"/>đ
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </h4>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                            <div class="cart-summary">
                                                <small>
                                                    <c:out value="${sessionScope.cartItems != null ? sessionScope.cartItems.size() : 0}"/> sản phẩm
                                                </small>
                                                <h5>
                                                    TỔNG: 
                                                    <fmt:formatNumber value="${sessionScope.cartTotal}" type="number" pattern="#.###"/>đ
                                                </h5>
                                            </div>
                                            <div class="cart-btns">
                                                <a href="CartControl?action=view">Xem giỏ hàng</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- /Cart -->

                                    <!-- Menu Toogle -->
                                    <div class="menu-toggle">
                                        <a href="#">
                                            <i class="fa fa-bars"></i>
                                            <span>Menu</span>
                                        </a>
                                    </div>
                                    <!-- /Menu Toogle -->
                                </div>
                            </div>
                            <!-- /ACCOUNT -->
                        </div>
                        <!-- row -->
                    </div>
                    <!-- container -->
                </div>
                <!-- /MAIN HEADER -->
            </header>
            <!-- /HEADER -->

            

            <style>
                .header-ctn {
                    display: flex;
                    align-items: center;
                    justify-content: flex-end;
                    gap: 4px;
                }

                .header-ctn>div {
                    margin: 0;
                }

                .header-ctn a {
                    display: flex;
                    align-items: center;
                    padding: 6px 6px;
                    font-size: 14px;
                    color: #333;
                    text-decoration: none;
                    min-width: 80px;
                    justify-content: center;
                }

                .header-ctn a i {
                    font-size: 18px;
                    margin-right: 4px;
                }

                .header-ctn .qty {
                    background: #D10024;
                    color: #fff;
                    border-radius: 50%;
                    padding: 2px 6px;
                    font-size: 12px;
                    margin-left: 4px;
                }

                .dropdown-menu.cart-preview {
                    min-width: 300px;
                    padding: 15px;
                    right: 0;
                    left: auto;
                }

                .cart-items {
                    max-height: 300px;
                    overflow-y: auto;
                }

                .cart-item {
                    display: flex;
                    padding: 10px 0;
                    border-bottom: 1px solid #eee;
                }

                .cart-item img {
                    width: 50px;
                    height: 50px;
                    object-fit: cover;
                    margin-right: 10px;
                }

                .item-details {
                    flex: 1;
                }

                .item-name {
                    font-weight: bold;
                    margin-bottom: 5px;
                }

                .cart-footer {
                    margin-top: 15px;
                    padding-top: 15px;
                    border-top: 1px solid #eee;
                }

                .total {
                    display: flex;
                    justify-content: space-between;
                    margin-bottom: 10px;
                }
            </style>