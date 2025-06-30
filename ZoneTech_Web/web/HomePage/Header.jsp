<%-- 
    Document   : Header
    Created on : May 29, 2025, 4:41:46 PM
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
                        <a class="nav-link" href="FeedbackWebControl?service=viewFeedback">Feedback Console</a>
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
                <!--                    2.Quyền Manager-->
                <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 4}">
                    <li class="nav-item">
                        <a class="nav-link" href="manager-product">Manager Console</a>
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
                        <a class="nav-link" href="SaleManagement.jsp">Sale Console</a>
                    </li>
                     <li class="nav-item">
                        <a class="nav-link" href="manager-product">Manager Console</a>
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
                <div class="col-md-2">
                    <div class="header-logo" style="display: flex; align-items: center; gap: 15px;">
                        <a href="HomePage.jsp" class="logo">
                            <img src="img/z6638697822633_7f3b2db3239572582b68859d818b283f.jpg" alt="ZoneTech Logo" style="height:60px; width:auto; padding-top: 10px">
                        </a>
                        <!-- Filter -->
                        <div>
                            <a href="home-filter" style="display: flex; align-items: center; color: #D10024; text-decoration: none;">
                                <i class="fa fa-filter" style="color: #D10024;"></i>
                                <span style="margin-left: 5px; color: #D10024;">Filter</span>
                            </a>
                        </div>
                        <!-- /Filter -->
                    </div>
                    
                </div>
                <!-- /LOGO -->

                <!-- SEARCH BAR (dịch sang trái, sát logo) -->
                <div class="col-md-6">
                    <div class="header-search">
                        <form action="search" method="post" >
                            <input name="txt" type="text" class="input" placeholder="Search here">
                            <button type="submit" class="search-btn">Tìm kiếm</button>
                        </form>
                    </div>
                </div>
                <!-- /SEARCH BAR -->

                <!-- ACCOUNT (các nút sang phải) -->
                <div class="col-md-4 clearfix">
                    <div class="header-ctn">
                        <!-- Wishlist -->
                        <div>
                            <a href="#">
                                <i class="fa fa-heart-o"></i>
                                <span>Yêu thích</span>
                                <div class="qty">2</div>
                            </a>
                        </div>
                        <!-- /Wishlist -->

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
                                <div class="qty">3</div>
                            </a>
                            <div class="cart-dropdown">
                                <div class="cart-list">
                                    <div class="product-widget">
                                        <div class="product-img">
                                            <img src="/img/product01.png" alt="">
                                        </div>
                                        <div class="product-body">
                                            <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                            <h4 class="product-price"><span class="qty">1x</span>$980.00</h4>
                                        </div>
                                        <button class="delete"><i class="fa fa-close"></i></button>
                                    </div>

                                    <div class="product-widget">
                                        <div class="product-img">
                                            <img src="/img/product02.png" alt="">
                                        </div>
                                        <div class="product-body">
                                            <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                            <h4 class="product-price"><span class="qty">3x</span>$980.00</h4>
                                        </div>
                                        <button class="delete"><i class="fa fa-close"></i></button>
                                    </div>
                                </div>
                                <div class="cart-summary">
                                    <small>3 Item(s) selected</small>
                                    <h5>SUBTOTAL: $2940.00</h5>
                                </div>
                                <div class="cart-btns">
                                    <a href="CartControl?action=view">View Cart</a>
                                    <a href="#">Checkout  <i class="fa fa-arrow-circle-right"></i></a>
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
    gap: 10px;
}
.header-ctn > div {
    margin: 0;
}
.header-ctn a {
    display: flex;
    align-items: center;
    padding: 8px 10px;
    font-size: 14px;
    color: #333;
    text-decoration: none;
    min-width: 120px;
    justify-content: center;
}
.header-ctn a i {
    font-size: 18px;
    margin-right: 6px;
}
.header-ctn .qty {
    background: #D10024;
    color: #fff;
    border-radius: 50%;
    padding: 2px 6px;
    font-size: 12px;
    margin-left: 4px;
}
</style>
