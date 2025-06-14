<%-- 
    Document   : HomePage
    Created on : May 29, 2025, 4:38:25 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="dao.CategoryDAO" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="entity.Category" %>
<%@ page import="entity.Product" %>
<%@ page import="java.util.List" %>

<% 
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> categoryList = categoryDAO.getAllCategories();
    request.setAttribute("categoryList", categoryList);
    
    // Load PC GAMING products
    ProductDAO productDAO = new ProductDAO();
    List<Product> pcGamingProducts = productDAO.getProductsByCategoryId(1); // Assuming 1 is the category ID for PC GAMING
    request.setAttribute("pcGamingProducts", pcGamingProducts);
    
    // Load PC VĂN PHÒNG products
    List<Product> pcVanPhongProducts = productDAO.getProductsByCategoryId(2); // Category ID 2 for PC VĂN PHÒNG
    request.setAttribute("pcVanPhongProducts", pcVanPhongProducts);
    
    // Load LAPTOP GAMING products
    List<Product> laptopGamingProducts = productDAO.getProductsByCategoryId(5); // Category ID 5 for LAPTOP GAMING
    request.setAttribute("laptopGamingProducts", laptopGamingProducts);
    
    // Load top 5 newest products
    List<Product> newestProducts = productDAO.getTop5NewestProducts();
    request.setAttribute("newestProducts", newestProducts);
    
    // Debug logging
    System.out.println("Number of PC GAMING products loaded: " + pcGamingProducts.size());
    for (Product product : pcGamingProducts) {
        System.out.println("Product: " + product.getName() + ", Price: " + product.getPrice());
    }
%>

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
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- Cart Notification -->
        <div id="cart-notification" style="display: none; position: fixed; top: 20px; right: 20px; background-color: #4CAF50; color: white; padding: 15px; border-radius: 5px; z-index: 1000; overflow: hidden;">
            <span id="notification-message"></span>
            <div id="notification-progress-bar" style="height: 4px; background-color: rgba(255,255,255,0.5); width: 100%; position: absolute; bottom: 0; left: 0;"></div>

        </div>
        <!-- /Cart Notification -->

        <!-- Rest of your content -->

        <!-- SECTION -->
        <jsp:include page="HomePage/Section.jsp"/>
        <!-- /SECTION -->
        <jsp:include page="HomePage/NewProduct.jsp"/>
        <!-- /SECTION -->

        <!-- HOT DEAL SECTION -->
        <jsp:include page="HomePage/HotDeal.jsp"/>
        <!-- /HOT DEAL SECTION -->


        <!--        PC gaming-->
        <jsp:include page="HomePage/PcGaming.jsp"/>

        <!--        PC Văn Phòng-->
        <jsp:include page="HomePage/PcVanPhong.jsp"/>

        <!--        Laptop Gaming-->
        <jsp:include page="HomePage/LaptopGaming.jsp"/>

        <!-- Section Gaming Gear -->
        <jsp:include page="HomePage/GamingGear.jsp"/>
        <!-- /SECTION -->

        <!-- NEWSLETTER -->
        <jsp:include page="HomePage/NewSletter.jsp"/>
        <!-- /NEWSLETTER -->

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

        <script>
            //JS lắng nghe click từ Add to Cart
            $(document).ready(function () {
                $('.add-to-cart-btn').on('click', function (e) {
                    e.preventDefault();
                    var productId = $(this).data('product-id');
                    var quantity = 1; // Default quantity

                    //Gửi AJAX đến serlvet CartControl
                    $.ajax({
                        url: 'CartControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            productId: productId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        //JS xử lý kết quả
                        success: function (response) {
                            console.log("Parsed response: ", response); // kiểm tra
                            if (response.status === "success") {
                                showNotification(response.message, 'success', 3000);
                            } else {
                                showNotification(response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.', 'error', 3000);
                            }
                        },

                        error: function (xhr, status, error) {
                            console.error("Error adding product to cart: ", error);
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.';
                                showNotification(errorMessage, 'error', 3000);
                                setTimeout(function () {
                                    window.location.href = "Login.jsp"; // Redirect to login page after 5 seconds
                                }, 3000);
                            } else {
                                showNotification('Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.', 'error', 3000);
                            }
                        }
                    });
                });

                function showNotification(message, type, duration = 3000) {
                    var notification = $('#cart-notification');
                    var notificationMessage = $('#notification-message');
                    var progressBar = $('#notification-progress-bar');

                    notificationMessage.text(message);
                    notification.css('background-color', type === 'success' ? '#4CAF50' : '#f44336');

                    // Reset and animate progress bar
                    progressBar.stop(true, true).css('width', '100%'); // Stop any previous animation and reset width
                    notification.fadeIn();

                    // Animate the progress bar fading out
                    progressBar.animate({
                        width: '0%'
                    }, duration, 'linear');

                    // Set timeout for fading out the notification itself
                    setTimeout(function () {
                        notification.fadeOut();
                    }, duration);
                }
            });
        </script>

    </body>
</html>
