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


        <style>
            #chatbot-toggle {
                position: fixed;
                bottom: 20px;
                right: 20px;
                background: #2B3A55;
                color: white;
                border: none;
                border-radius: 50%;
                width: 50px;
                height: 50px;
                font-size: 24px;
                z-index: 9998;
                cursor: pointer;
            }

            #chatbot-container {
                position: fixed;
                bottom: 80px;
                right: 20px;
                width: 340px;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 0 12px rgba(0,0,0,0.2);
                font-family: 'Poppins', sans-serif;
                display: none;
                flex-direction: column;
                z-index: 9999;
            }

            #chatbot-header {
                background: #2B3A55;
                color: white;
                padding: 12px;
                font-weight: bold;
                border-top-left-radius: 12px;
                border-top-right-radius: 12px;
                text-align: center;
            }

            #chatbot-messages {
                max-height: 280px;
                overflow-y: auto;
                padding: 10px;
                font-size: 14px;
            }

            .chat-bubble {
                margin: 6px 0;
                display: flex;
                align-items: flex-start;
            }

            .chat-bubble.bot {
                justify-content: flex-start;
            }

            .chat-bubble.user {
                justify-content: flex-end;
            }

            .chat-avatar {
                width: 30px;
                height: 30px;
                border-radius: 50%;
                margin: 0 8px;
            }

            .chat-text {
                background: #f1f1f1;
                padding: 8px 12px;
                border-radius: 10px;
                max-width: 70%;
            }

            .chat-bubble.bot .chat-text {
                background: #e2e6f3;
            }

            .chat-bubble.user .chat-text {
                background: #d1ffd6;
            }

            #chatbot-form {
                display: flex;
                border-top: 1px solid #ddd;
            }

            #chatbot-input {
                flex: 1;
                padding: 10px;
                border: none;
                border-bottom-left-radius: 12px;
            }

            #chatbot-send {
                background: #2B3A55;
                color: white;
                border: none;
                padding: 10px 15px;
                font-weight: bold;
                border-bottom-right-radius: 12px;
                cursor: pointer;
            }

            .quick-questions {
                padding: 8px;
                border-top: 1px solid #eee;
                display: flex;
                flex-wrap: wrap;
                gap: 6px;
                background: #f8f8f8;
            }

            .quick-questions button {
                background: #e6ecff;
                border: none;
                padding: 6px 10px;
                border-radius: 8px;
                font-size: 12px;
                cursor: pointer;
            }
        </style>

        <!-- Toggle button -->
        <button id="chatbot-toggle">💬</button>

        <!-- Chatbot UI -->
        <div id="chatbot-container">
            <div id="chatbot-header">Tư vấn cùng ZoneTech</div>
            <div id="chatbot-messages"></div>
            <div class="quick-questions">
                <button data-q="Tôi cần mua laptop để học lập trình">Laptop học lập trình</button>
                <button data-q="PC nào chơi game tốt dưới 20 triệu?">PC Gaming < 20tr</button>
                <button data-q="ZoneTech có chương trình khuyến mãi nào không?">Khuyến mãi</button>
            </div>
            <form id="chatbot-form">
                <input type="text" id="chatbot-input" placeholder="Nhập câu hỏi..." required />
                <button type="submit" id="chatbot-send">Gửi</button>
            </form>
        </div>

        <script>
            const chatbotToggle = document.getElementById("chatbot-toggle");
            const chatbotContainer = document.getElementById("chatbot-container");
            const chatbotForm = document.getElementById("chatbot-form");
            const chatbotInput = document.getElementById("chatbot-input");
            const chatbotMessages = document.getElementById("chatbot-messages");

            chatbotToggle.onclick = () => {
                chatbotContainer.style.display = chatbotContainer.style.display === "none" ? "flex" : "none";
            };

            function appendMessage(sender, text) {
                const bubble = document.createElement("div");
                bubble.className = `chat-bubble ${sender}`;

                const avatar = document.createElement("img");
                avatar.className = "chat-avatar";
                avatar.src = sender === "user" ? "https://cdn-icons-png.flaticon.com/512/1144/1144760.png" : "https://cdn-icons-png.flaticon.com/512/4712/4712107.png";

                const msg = document.createElement("div");
                msg.className = "chat-text";
                msg.textContent = text;

                if (sender === "user") {
                    bubble.appendChild(msg);
                    bubble.appendChild(avatar);
                } else {
                    bubble.appendChild(avatar);
                    bubble.appendChild(msg);
                }

                chatbotMessages.appendChild(bubble);
                chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
            }

            async function sendMessage(message) {
                appendMessage("user", message);
                appendMessage("bot", "Đang trả lời...");

                try {
                    const res = await fetch("chatbot", {
                        method: "POST",
                        headers: {
                            "Content-Type": "application/x-www-form-urlencoded"
                        },
                        body: "message=" + encodeURIComponent(message)
                    });

                    const data = await res.json();
                    // Xóa "Đang trả lời..."
                    const bubbles = document.querySelectorAll(".chat-bubble.bot");
                    if (bubbles.length > 0) {
                        const last = bubbles[bubbles.length - 1];
                        last.remove();
                    }

                    appendMessage("bot", data.reply);
                } catch (err) {
                    appendMessage("bot", "Xin lỗi, có lỗi xảy ra.");
                    console.error(err);
                }
            }

            chatbotForm.onsubmit = function (e) {
                e.preventDefault();
                const msg = chatbotInput.value.trim();
                if (!msg)
                    return;
                chatbotInput.value = "";
                sendMessage(msg);
            };

            document.querySelectorAll(".quick-questions button").forEach(btn => {
                btn.onclick = () => sendMessage(btn.dataset.q);
            });
        </script>

    </body>
</html>
