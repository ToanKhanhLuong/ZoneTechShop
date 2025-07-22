<%-- 
    Document   : HomePage
    Created on : May 29, 2025, 4:38:25 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title>ZoneTech</title>

        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>

        <!-- nouislider -->
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css"/>

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>


        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">



    </head>
    <body>
        <!-- HEADER -->
        <header>
            <!-- TOP HEADER -->
            <div id="top-header">
                <div class="container">
                    <ul class="header-links pull-left">
                        <li><a href="#"><i class="fa fa-phone"></i> 0337152569</a></li>
                        <li><a href="#"><i class="fa fa-envelope-o"></i> zonetech@.com</a></li>
                        <li><a href="#"><i class="fa fa-map-marker"></i> FPT</a></li>
                    </ul>
                    <ul class="header-links pull-right">

                        <li><a href="#"><i class="fa fa-user-o"></i> Tài khoản của tôi</a></li>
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
                        <!-- LOGO -->
                        <div class="col-md-3">
                            <div class="header-logo">
                                <a href="#" class="logo">
                                    <img src="./img/logo.png" alt="">
                                </a>
                            </div>
                        </div>
                        <!-- /LOGO -->

                        <!-- SEARCH BAR -->
                        <div class="col-md-6">
                            <div class="header-search">
                                <form>
                                    <input class="input" placeholder="Search here">
                                    <button class="search-btn">Tìm kiếm</button>
                                </form>
                            </div>
                        </div>
                        <!-- /SEARCH BAR -->

                        <!-- ACCOUNT -->
                        <div class="col-md-3 clearfix">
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
                                                    <img src="./img/product01.png" alt="">
                                                </div>
                                                <div class="product-body">
                                                    <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                    <h4 class="product-price"><span class="qty">1x</span>$980.00</h4>
                                                </div>
                                                <button class="delete"><i class="fa fa-close"></i></button>
                                            </div>

                                            <div class="product-widget">
                                                <div class="product-img">
                                                    <img src="./img/product02.png" alt="">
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
                                            <a href="#">View Cart</a>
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

        <!-- NAVIGATION -->
        <nav id="navigation">
    <div class="container">
        <ul class="main-nav nav navbar-nav">
            <li class="active"><a href="#">Home</a></li>

            <li class="dropdown">
                <a href="#">PC Gaming</a>
                <ul class="submenu">
                    <li class="dropdown">
                        <a href="#">PC Văn Phòng</a>
                        <ul class="submenu">
                            <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air</a></li>
                            <li><a href="#"><img src="images/macbook-pro-13.png" style="width:20px; margin-right:8px;">MacBook Pro 13"</a></li>
                            <li><a href="#"><img src="images/macbook-pro-16.png" style="width:20px; margin-right:8px;">MacBook Pro 16"</a></li>
                        </ul>
                    </li>
                    <li class="dropdown">
            <a href="#">Pc Core Ultra</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>
                    <li class="dropdown">
            <a href="#">PC AMD</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>
                    <li class="dropdown">
            <a href="#">PC Workstation</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>
                </ul>
            </li>

            <li class="dropdown">
    <a href="#">Laptop</a>
    <ul class="submenu">
        <li class="dropdown">
            <a href="#">MacBook</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Asus</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/asus-1.png" style="width:20px; margin-right:8px;">Asus Zenbook</a></li>
                <li><a href="#"><img src="images/asus-2.png" style="width:20px; margin-right:8px;">Asus ROG</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Dell</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/dell-1.png" style="width:20px; margin-right:8px;">Dell XPS 13</a></li>
                <li><a href="#"><img src="images/dell-2.png" style="width:20px; margin-right:8px;">Dell G15 Gaming</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Lenovo</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/lenovo-1.png" style="width:20px; margin-right:8px;">Lenovo ThinkPad</a></li>
                <li><a href="#"><img src="images/lenovo-2.png" style="width:20px; margin-right:8px;">Lenovo Legion 5</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Acer</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
    </ul>
</li>


<li class="dropdown">
    <a href="#">Buil PC Theo Yêu Cầu</a>
    <ul class="submenu">
        <li class="dropdown">
            <a href="#">CPU</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">RAM</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/asus-1.png" style="width:20px; margin-right:8px;">Asus Zenbook</a></li>
                <li><a href="#"><img src="images/asus-2.png" style="width:20px; margin-right:8px;">Asus ROG</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">VGA</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/dell-1.png" style="width:20px; margin-right:8px;">Dell XPS 13</a></li>
                <li><a href="#"><img src="images/dell-2.png" style="width:20px; margin-right:8px;">Dell G15 Gaming</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Tản Nhiệt</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/lenovo-1.png" style="width:20px; margin-right:8px;">Lenovo ThinkPad</a></li>
                <li><a href="#"><img src="images/lenovo-2.png" style="width:20px; margin-right:8px;">Lenovo Legion 5</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Nguồn</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
        
        <li class="dropdown">
            <a href="#">Màn Hình</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
        
        <li class="dropdown">
            <a href="#">Ổ Cứng</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
        
        <li class="dropdown">
            <a href="#">Main Board</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
        
        <li class="dropdown">
            <a href="#">Vỏ Case</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
    </ul>
</li>


            <li class="dropdown">
    <a href="#">Gear Gaming</a>
    <ul class="submenu">
        <li class="dropdown">
            <a href="#">Bàn Phím</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Chuột</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/asus-1.png" style="width:20px; margin-right:8px;">Asus Zenbook</a></li>
                <li><a href="#"><img src="images/asus-2.png" style="width:20px; margin-right:8px;">Asus ROG</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Tai Nghe</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/dell-1.png" style="width:20px; margin-right:8px;">Dell XPS 13</a></li>
                <li><a href="#"><img src="images/dell-2.png" style="width:20px; margin-right:8px;">Dell G15 Gaming</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Tay Cầm Chơi Game</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/lenovo-1.png" style="width:20px; margin-right:8px;">Lenovo ThinkPad</a></li>
                <li><a href="#"><img src="images/lenovo-2.png" style="width:20px; margin-right:8px;">Lenovo Legion 5</a></li>
            </ul>
        </li>

        
    </ul>
</li>


            <li class="dropdown">
    <a href="#">Máy chơi game</a>
    <ul class="submenu">
        <li class="dropdown">
            <a href="#">PlayStaytion</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Xbox</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/asus-1.png" style="width:20px; margin-right:8px;">Asus Zenbook</a></li>
                <li><a href="#"><img src="images/asus-2.png" style="width:20px; margin-right:8px;">Asus ROG</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Nintendo Switch</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/dell-1.png" style="width:20px; margin-right:8px;">Dell XPS 13</a></li>
                <li><a href="#"><img src="images/dell-2.png" style="width:20px; margin-right:8px;">Dell G15 Gaming</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Tay Cầm Chơi Game</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/lenovo-1.png" style="width:20px; margin-right:8px;">Lenovo ThinkPad</a></li>
                <li><a href="#"><img src="images/lenovo-2.png" style="width:20px; margin-right:8px;">Lenovo Legion 5</a></li>
            </ul>
        </li>

        <li class="dropdown">
    <a href="#">Laptop</a>
    <ul class="submenu">
        <li class="dropdown">
            <a href="#">MacBook</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/macbook-air-m1.png" style="width:20px; margin-right:8px;">MacBook Air M1 (2020)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2022.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2022)</a></li>
                <li><a href="#"><img src="images/macbook-air-m2-2023.png" style="width:20px; margin-right:8px;">MacBook Air M2 (2023)</a></li>
                <li><a href="#"><img src="images/macbook-air-m3.png" style="width:20px; margin-right:8px;">MacBook Air M3 (2024)</a></li>
                <li><a href="#"><img src="images/macbook-pro-13-m2.png" style="width:20px; margin-right:8px;">MacBook Pro 13" (M2 – 2022)</a></li>
                <li><a href="#"><img src="images/macbook-pro-16-m3.png" style="width:20px; margin-right:8px;">MacBook Pro 16" (M3 – 2024)</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Asus</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/asus-1.png" style="width:20px; margin-right:8px;">Asus Zenbook</a></li>
                <li><a href="#"><img src="images/asus-2.png" style="width:20px; margin-right:8px;">Asus ROG</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Dell</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/dell-1.png" style="width:20px; margin-right:8px;">Dell XPS 13</a></li>
                <li><a href="#"><img src="images/dell-2.png" style="width:20px; margin-right:8px;">Dell G15 Gaming</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Lenovo</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/lenovo-1.png" style="width:20px; margin-right:8px;">Lenovo ThinkPad</a></li>
                <li><a href="#"><img src="images/lenovo-2.png" style="width:20px; margin-right:8px;">Lenovo Legion 5</a></li>
            </ul>
        </li>

        <li class="dropdown">
            <a href="#">Acer</a>
            <ul class="submenu">
                <li><a href="#"><img src="images/acer-1.png" style="width:20px; margin-right:8px;">Acer Swift 3</a></li>
                <li><a href="#"><img src="images/acer-2.png" style="width:20px; margin-right:8px;">Acer Nitro 5</a></li>
            </ul>
        </li>
    </ul>
</li>
        
    </ul>
</li>
    
        

        </ul>
    </div>
</nav>

        <!-- /NAVIGATION -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <!-- shop -->
                    <div class="col-md-4 col-xs-6">
                        <div class="shop">
                            <div class="shop-img">
                                <img src="https://hanoicomputercdn.com/media/lib/06-01-2025/may-choi-game-sony-playstation-5-ps5-slim-console-30th-anniversary-limited-edition8.jpg" alt="">
                            </div>
                            <div class="shop-body">
                                <h3>Máy chơi game<br>PS5</h3>
                                <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>
                    </div>
                    <!-- /shop -->

                    <!-- shop -->
                    <div class="col-md-4 col-xs-6">
                        <div class="shop">
                            <div class="shop-img">
                                <img src="https://bizweb.dktcdn.net/100/329/122/files/switch-2-nang-tam-trai-nghiem-voi-loat-game-bom-tan.webp?v=1723792860446" alt="">
                            </div>
                            <div class="shop-body">
                                <h3>nintendo switch <br>2</h3>
                                <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>
                    </div>
                    <!-- /shop -->

                    <!-- shop -->
                    <div class="col-md-4 col-xs-6">
                        <div class="shop">
                            <div class="shop-img">
                                <img src="https://cdn.tgdd.vn/Files/2022/08/13/1456027/ramandromforpc_1280x720-800-resize.jpg" alt="">
                            </div>
                            <div class="shop-body">
                                <h3>RTX5090<br>i9 14900k</h3>
                                <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                            </div>
                        </div>
                    </div>
                    <!-- /shop -->
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">

                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">Sản phẩm mới</h3>

                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab1" class="tab-pane active">
                                    <div class="products-slick" data-nav="#slick-nav-1">
                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star-o"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->
                                    </div>
                                    <div id="slick-nav-1" class="products-slick-nav"></div>
                                </div>
                                <!-- /tab -->
                            </div>
                        </div>
                    </div>
                    <!-- Products tab & slick -->





                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

        <!-- HOT DEAL SECTION -->
        <div id="hot-deal" class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="hot-deal">
                            <ul class="hot-deal-countdown">
                                <li>
                                    <div>
                                        <h3>02</h3>
                                        <span>Ngày</span>
                                    </div>
                                </li>
                                <li>
                                    <div>
                                        <h3>10</h3>
                                        <span>Giờ</span>
                                    </div>
                                </li>
                                <li>
                                    <div>
                                        <h3>34</h3>
                                        <span>Phút</span>
                                    </div>
                                </li>
                                <li>
                                    <div>
                                        <h3>60</h3>
                                        <span>Giây</span>
                                    </div>
                                </li>
                            </ul>
                            <h2 class="text-uppercase">hot deal tuần này</h2>
                            <p>Sản phẩm mới giảm giá đến 50%</p>
                            <a class="primary-btn cta-btn" href="#">Mua ngay</a>
                        </div>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /HOT DEAL SECTION -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">

                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">Sản phẩm đang sale</h3>
                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab2" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-2-1">
                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star-o"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->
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
            <!-- /container -->

        </div>
        <!-- /SECTION -->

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
                                    <div class="products-slick" data-nav="#slick-nav-2	">
                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star-o"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->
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

        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">

                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">PC văn phòng</h3>

                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab2" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-23	">
                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star-o"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src=".https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->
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

        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">

                    <!-- section title -->
                    <div class="col-md-12">
                        <div class="section-title">
                            <h3 class="title">Laptop Gaming</h3>

                        </div>
                    </div>
                    <!-- /section title -->

                    <!-- Products tab & slick -->
                    <div class="col-md-12">
                        <div class="row">
                            <div class="products-tabs">
                                <!-- tab -->
                                <div id="tab2" class="tab-pane fade in active">
                                    <div class="products-slick" data-nav="#slick-nav-24	">
                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="new">NEW</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star-o"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                                <div class="product-label">
                                                    <span class="sale">-30%</span>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->

                                        <!-- product -->
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="https://vrlatech.com/wp-content/uploads/2021/12/Phoenix-BG-scaled.jpg" alt="">
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">Category</p>
                                                <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                                <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">add to wishlist</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">add to compare</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">quick view</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn"><i class="fa fa-shopping-cart"></i> add to cart</button>
                                            </div>
                                        </div>
                                        <!-- /product -->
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

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">Gear Gaming</h4>
                            <div class="section-nav">
                                <div id="slick-nav-3" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-3">
                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product07.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product08.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product09.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>

                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product01.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product02.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product03.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">Linh kiện</h4>
                            <div class="section-nav">
                                <div id="slick-nav-4" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-4">
                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product04.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product05.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product06.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>

                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product07.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product08.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product09.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>
                        </div>
                    </div>

                    <div class="clearfix visible-sm visible-xs"></div>

                    <div class="col-md-4 col-xs-6">
                        <div class="section-title">
                            <h4 class="title">Bàn phím</h4>
                            <div class="sectio sellingn-nav">
                                <div id="slick-nav-5" class="products-slick-nav"></div>
                            </div>
                        </div>

                        <div class="products-widget-slick" data-nav="#slick-nav-5">
                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product01.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product02.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product03.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>

                            <div>
                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product04.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product05.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- /product widget -->

                                <!-- product widget -->
                                <div class="product-widget">
                                    <div class="product-img">
                                        <img src="./img/product06.png" alt="">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">Category</p>
                                        <h3 class="product-name"><a href="#">product name goes here</a></h3>
                                        <h4 class="product-price">$980.00 <del class="product-old-price">$990.00</del></h4>
                                    </div>
                                </div>
                                <!-- product widget -->
                            </div>
                        </div>
                    </div>

                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

        <!-- NEWSLETTER -->
        <div id="newsletter" class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="newsletter">
                            <p>Đăng ký làm sale của chúng tôi <strong>Ngay</strong></p>
                            <form>
                                <input class="input" type="email" placeholder="Nhạp mail của bạn">
                                <button class="newsletter-btn"><i class="fa fa-envelope"></i> Đăng ký</button>
                            </form>
                            <ul class="newsletter-follow">
                                <li>
                                    <a href="#"><i class="fa fa-facebook"></i></a>
                                </li>
                                <li>
                                    <a href="#"><i class="fa fa-instagram"></i></a>
                                </li>

                            </ul>
                        </div>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /NEWSLETTER -->

        <!-- FOOTER -->
        <footer id="footer">
            <!-- top footer -->
            <div class="section">
                <!-- container -->
                <div class="container">
                    <!-- row -->
                    <div class="row">
                        <div class="col-md-3 col-xs-6">
                            <div class="footer">
                                <h3 class="footer-title">Về chúng tôi</h3>
                                <p>ZoneTech nơi cung cấp laptop, pc, phụ kiện và đồ công nghệ chính hãng</p>
                                <ul class="footer-links">
                                    <li><a href="#"><i class="fa fa-map-marker"></i>Đại Học FPT</a></li>
                                    <li><a href="#"><i class="fa fa-phone"></i>0337152569</a></li>
                                    <li><a href="#"><i class="fa fa-envelope-o"></i>zonetech@.com</a></li>
                                </ul>
                            </div>
                        </div>

                        <!-- <div class="col-md-3 col-xs-6">
                                <div class="footer">
                                        <h3 class="footer-title">Categories</h3>
                                        <ul class="footer-links">
                                                <li><a href="#">Hot deals</a></li>
                                                <li><a href="#">Laptops</a></li>
                                                <li><a href="#">Smartphones</a></li>
                                                <li><a href="#">Cameras</a></li>
                                                <li><a href="#">Accessories</a></li>
                                        </ul>
                                </div>
                        </div> -->

                        <div class="clearfix visible-xs"></div>

                        <div class="col-md-3 col-xs-6">
                            <div class="footer">
                                <h3 class="footer-title">Bảo hành</h3>
                                <ul class="footer-links">
                                    <li><a href="#">Bảo hàng 12 tháng</a></li>
                                    <li><a href="#">Đóng gói cẩn thận</a></li>
                                    <li><a href="#">Giao hàng tận nơi</a></li>
                                    <li><a href="#">Chu đáo nhiệt tình</a></li>
                                    <li><a href="#">Uy tín chất lượng</a></li>
                                </ul>
                            </div>
                        </div>


                    </div>
                    <!-- /row -->
                </div>
                <!-- /container -->
            </div>
            <!-- /top footer -->

            <!-- bottom footer -->
            <div id="bottom-footer" class="section">
                <div class="container">
                    <!-- row -->

                    <!-- /row -->
                </div>
                <!-- /container -->
            </div>
            <!-- /bottom footer -->
        </footer>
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
