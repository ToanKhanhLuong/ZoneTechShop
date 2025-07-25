<%-- 
    Document   : HomePage
    Created on : May 29, 2025, 4:38:25 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ page import="dao.CategoryDAO" %>
<%@ page import="dao.ProductDAO" %>
<%@ page import="entity.Category" %>
<%@ page import="entity.Product" %>
<%@ page import="java.util.List" %>


<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="icon" href="img/logoWebsite.jpg" type="img/x-icon">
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

        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
                <!--        Top 5 Best Seller-->
        <jsp:include page="HomePage/Top5BestSeller.jsp"/>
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

        <!--        Recently Viewed Products-->
        <jsp:include page="HomePage/RecentlyViewed.jsp"/>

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
            var $button = $(this);
            var stock = $button.data('stock');

            // Kiểm tra stock trước khi thêm vào giỏ hàng
            if (stock <= 0) {
                Swal.fire({
                    title: "Hết hàng!",
                    text: "Sản phẩm này hiện đã hết hàng",
                    icon: "warning",
                    confirmButtonText: "OK"
                });
                return;
            }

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
                    Swal.fire({
                    title: "Thành công!",
                            text: response.message,
                            icon: "success",
                            timer: 2000,
                            showConfirmButton: false
                    });
                    } else {
                    Swal.fire({
                    title: "Lỗi!",
                            text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                            icon: "error"
                    });
                    }
                    },
                    error: function (xhr, status, error) {
                    console.error("Error adding product to cart: ", error);
                    if (xhr.status === 401 || xhr.status === 403) {
                    var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.';
                    Swal.fire({
                    title: "Cần đăng nhập!",
                            text: errorMessage,
                            icon: "warning",
                            confirmButtonText: "Đăng nhập",
                            showCancelButton: true,
                            cancelButtonText: "Hủy"
                    }).then((result) => {
                    if (result.isConfirmed) {
                    window.location.href = "Login.jsp";
                    }
                    });
                    } else {
                    Swal.fire({
                    title: "Lỗi!",
                            text: 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                            icon: "error"
                    });
                    }
                    }
            });
            });
            $('.add-to-wishlist').on('click', function (e) {
            e.preventDefault();
            var variantId = $(this).data('variant-id');
            var quantity = 1; // Default quantity

            // Debug log
            console.log("Debug - variantId from data attribute:", variantId);
            // Check if variantId exists
            if (!variantId) {
            showNotification('Không tìm thấy thông tin sản phẩm. Vui lòng thử lại.', 'error', 3000);
            return;
            }

            //Gửi AJAX đến serlvet WishlistControl
            $.ajax({
            url: 'WishlistControl',
                    type: 'POST',
                    data: {
                    action: 'add',
                            variant_id: variantId,
                            quantity: quantity
                    },
                    dataType: 'json',
                    //JS xử lý kết quả
                    success: function (response) {
                    console.log("Parsed response: ", response); // kiểm tra
                    if (response.status === "success") {
                    Swal.fire({
                    title: "Thành công!",
                            text: response.message,
                            icon: "success",
                            timer: 2000,
                            showConfirmButton: false
                    });
                    } else {
                    Swal.fire({
                    title: "Lỗi!",
                            text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
                            icon: "error"
                    });
                    }
                    },
                    error: function (xhr, status, error) {
                    console.error("Error adding product to wishlist: ", error);
                    if (xhr.status === 401 || xhr.status === 403) {
                    var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào wishlist.';
                    Swal.fire({
                    title: "Cần đăng nhập!",
                            text: errorMessage,
                            icon: "warning",
                            confirmButtonText: "Đăng nhập",
                            showCancelButton: true,
                            cancelButtonText: "Hủy"
                    }).then((result) => {
                    if (result.isConfirmed) {
                    window.location.href = "Login.jsp";
                    }
                    });
                    } else {
                    Swal.fire({
                    title: "Lỗi!",
                            text: 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
                            icon: "error"
                    });
                    }
                    }
            });
            });
            });
        </script>


        <style>
            :root {
                --primary: #2B3A55;
                --secondary: #F0F4FF;
                --user-bg: #D6FFE2;
                --bot-bg: #E8EDFF;
                --text: #333;
            }

            #chatbot-toggle {
                position: fixed;
                bottom: 24px;
                right: 24px;
                background: var(--primary);
                color: white;
                border: none;
                border-radius: 50%;
                width: 56px;
                height: 56px;
                font-size: 26px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.15);
                z-index: 9998;
                cursor: pointer;
                transition: transform 0.2s;
            }

            #chatbot-toggle:hover {
                transform: scale(1.1);
            }

            #chatbot-container {
                position: fixed;
                bottom: 100px;
                right: 24px;
                width: 360px;
                background: white;
                border-radius: 16px;
                box-shadow: 0 8px 20px rgba(0,0,0,0.15);
                font-family: 'Segoe UI', sans-serif;
                display: none;
                flex-direction: column;
                z-index: 9999;
                overflow: hidden;
            }

            #chatbot-header {
                background: linear-gradient(to right, #2B3A55, #3C5C8C);
                color: white;
                padding: 16px;
                font-weight: bold;
                text-align: center;
            }

            #chatbot-messages {
                max-height: 320px;
                overflow-y: auto;
                padding: 12px;
                background: var(--secondary);
            }

            .chat-bubble {
                display: flex;
                align-items: flex-start;
                gap: 8px;
                margin: 10px 0;
            }

            .chat-bubble.user {
                flex-direction: row-reverse;
                justify-content: flex-end;
                margin-left: auto;
            }

            .chat-bubble.bot {
                justify-content: flex-start;
            }

            .chat-avatar {
                width: 30px;
                height: 30px;
                border-radius: 50%;
                flex-shrink: 0;
            }

            .chat-text {
                background: #fff;
                padding: 10px 14px;
                border-radius: 16px;
                max-width: 70%;
                font-size: 14px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                white-space: pre-wrap;
                word-break: break-word;
                line-height: 1.5;
            }

            .chat-bubble.bot .chat-text {
                background: #E8EDFF;
            }

            .chat-bubble.user .chat-text {
                background: #D6FFE2;
            }

            #chatbot-form {
                display: flex;
                border-top: 1px solid #ddd;
                background: white;
            }

            #chatbot-input {
                flex: 1;
                padding: 12px;
                border: none;
                font-size: 14px;
                outline: none;
            }

            #chatbot-send {
                background: var(--primary);
                color: white;
                border: none;
                padding: 0 20px;
                font-weight: bold;
                font-size: 14px;
                cursor: pointer;
            }

            .quick-questions {
                padding: 10px 12px;
                border-top: 1px solid #eee;
                background: #f9f9f9;
                display: flex;
                flex-wrap: wrap;
                gap: 8px;
            }

            .quick-questions button {
                background: #e0e9ff;
                border: none;
                padding: 6px 10px;
                border-radius: 10px;
                font-size: 13px;
                cursor: pointer;
                transition: background 0.2s;
            }

            .quick-questions button:hover {
                background: #c7d8ff;
            }
        </style>

        <!-- Chat Icon Floating Button -->
        <div id="chat-fab" style="position: fixed; bottom: 100px; right: 32px; z-index: 2000;">
            <button id="open-chat-btn" style="background: #007bff; color: white; border: none; border-radius: 50%; width: 60px; height: 60px; box-shadow: 0 4px 16px rgba(0,0,0,0.2); font-size: 28px; cursor: pointer;">
                <i class="fa fa-comments"></i>
            </button>
        </div>
        <!-- Toggle button -->
        <button id="chatbot-toggle" style="position: fixed; bottom: 32px; right: 32px; z-index: 2000;">💬</button>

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

        <!-- Chat Popup -->
        <div id="chat-popup" style="display:none; position: fixed; bottom: 100px; right: 40px; width: 350px; max-width: 95vw; background: #fff; border-radius: 12px; box-shadow: 0 8px 32px rgba(0,0,0,0.18); z-index: 2100; overflow: hidden;">
            <div style="background: #007bff; color: white; padding: 12px 16px; font-weight: 600; display: flex; align-items: center; justify-content: space-between;">
                <span><i class="fa fa-user-circle"></i> Chat với Sale</span>
                <button id="close-chat-btn" style="background: none; border: none; color: white; font-size: 20px; cursor: pointer;">&times;</button>
            </div>
            <div id="chat-content" style="padding: 16px; max-height: 300px; overflow-y: auto; background: #f8f9fa;">
                <!-- Nội dung chat mẫu -->
                <div style="margin-bottom: 12px;">
                    <div style="background: #e9ecef; border-radius: 8px; padding: 8px 12px; display: inline-block;">Xin chào! Tôi có thể giúp gì cho bạn?</div>
                </div>
                <div style="text-align: right; margin-bottom: 12px;">
                    <div style="background: #007bff; color: white; border-radius: 8px; padding: 8px 12px; display: inline-block;">Tôi muốn hỏi về sản phẩm laptop gaming.</div>
                </div>
                <div style="margin-bottom: 12px;">
                    <div style="background: #e9ecef; border-radius: 8px; padding: 8px 12px; display: inline-block;">Dạ, anh/chị quan tâm mẫu nào ạ? Em tư vấn chi tiết cho mình nhé!</div>
                </div>
            </div>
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
            async function loadChatHistory() {
            try {
            const res = await fetch("chat");
            console.log("Chat API Response status:", res.status);
            if (res.status === 401) {
            document.getElementById('chat-content').innerHTML = "<div style='padding:16px;'>Bạn cần đăng nhập để sử dụng chat!</div>";
            return;
            }
            if (!res.ok) {
            console.error("Chat API Error:", res.statusText);
            document.getElementById('chat-content').innerHTML = "<div style='padding:16px;'>Không thể tải lịch sử chat!</div>";
            return;
            }

            const messages = await res.json();
            console.log("Chat messages received:", messages); // Check data format

            const chatContent = document.getElementById('chat-content');
            chatContent.innerHTML = "";
            if (!messages || messages.length === 0) {
            chatContent.innerHTML = "<div style='padding:16px;'>Chưa có tin nhắn nào</div>";
            return;
            }

            const currentUserId = ${sessionScope.acc.user_id}; // Lấy ID user từ session

            messages.forEach(msg => {
            // Log để debug
            console.log("Processing message:", msg);
            const isSale = msg.senderId === currentUserId; // Kiểm tra người gửi có phải là sale không
            const align = isSale ? "right" : "left";
            const bubbleColor = isSale ? "#007bff" : "#e9ecef";
            const color = isSale ? "white" : "black";
            const timestamp = new Date(msg.sendAt).toLocaleString(); // Thêm thời gian gửi

            chatContent.innerHTML += `
                <div style="text-align: ${align}; margin-bottom: 12px;">
                    <div style="background: ${bubbleColor}; color: ${color}; border-radius: 8px; padding: 8px 12px; display: inline-block;">
                        <div>${msg.message}</div>
                        <div style="font-size: 0.8em; opacity: 0.7; margin-top: 4px;">${timestamp}</div>
                    </div>
                </div>
            `;
            });
            chatContent.scrollTop = chatContent.scrollHeight;
            } catch (error) {
            console.error("Error loading chat history:", error);
            document.getElementById('chat-content').innerHTML = "<div style='padding:16px; color: red;'>Lỗi khi tải tin nhắn: " + error.message + "</div>";
            }
            }

            async function sendChatMessage(message) {
            const res = await fetch("chat", {
            method: "POST",
                    headers: {"Content-Type": "application/x-www-form-urlencoded"},
                    body: "message=" + encodeURIComponent(message)
            });
            if (res.status === 401) {
            document.getElementById('chat-content').innerHTML = "<div style='padding:16px;'>Bạn cần đăng nhập để sử dụng chat!</div>";
            return;
            }
            loadChatHistory();
            }

            // Sự kiện mở popup chat
            const openBtn = document.getElementById('open-chat-btn');
            if (openBtn) {
            openBtn.onclick = function () {
            document.getElementById('chat-popup').style.display = 'block';
            loadChatHistory();
            };
            }
            // Đóng popup chat
            const closeBtn = document.getElementById('close-chat-btn');
            if (closeBtn) {
            closeBtn.onclick = function () {
            document.getElementById('chat-popup').style.display = 'none';
            };
            }
            // Thêm form gửi tin nhắn vào chat-popup nếu chưa có
            const chatPopup = document.getElementById('chat-popup');
            if (chatPopup && !document.getElementById('chat-popup-form')) {
            const form = document.createElement('form');
            form.id = 'chat-popup-form';
            form.innerHTML = `
                    <input type="text" id="chat-popup-input" placeholder="Nhập tin nhắn..." style="width:70%;" required />
                    <button type="submit">Gửi</button>
                `;
            chatPopup.appendChild(form);
            form.onsubmit = function (e) {
            e.preventDefault();
            const msg = document.getElementById('chat-popup-input').value.trim();
            if (!msg)
                    return;
            document.getElementById('chat-popup-input').value = "";
            sendChatMessage(msg);
            };
            }

            // Thêm vào cuối file
            let chatRefreshInterval;
            function startChatRefresh() {
            // Refresh mỗi 5 giây
            chatRefreshInterval = setInterval(loadChatHistory, 5000);
            }

            function stopChatRefresh() {
            if (chatRefreshInterval) {
            clearInterval(chatRefreshInterval);
            }
            }

        </script>

    </body>
</html>
