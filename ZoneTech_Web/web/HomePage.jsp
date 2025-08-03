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

        <!-- Chat Widget CSS -->
        <link type="text/css" rel="stylesheet" href="css/chat-widget.css"/>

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

        <!-- Hidden inputs for chat -->
        <input type="hidden" name="userId" value="${sessionScope.acc.user_id}" />
        
        <!-- Chat Widget -->
        <div id="chat-widget">
            <!-- Chat Button -->
            <div id="chat-button">
                <i class="fa fa-comments"></i>
            </div>
            
            <!-- Chat Popup -->
            <div id="chat-popup">
                <!-- Chat Header -->
                <div class="chat-header">
                    <div>
                        <h4>Chat với Sales</h4>
                        <small>Hỗ trợ trực tuyến</small>
                    </div>
                    <button id="close-chat-btn">×</button>
                </div>
                
                <!-- Chat Content -->
                <div id="chat-content">
                    <!-- Messages will be loaded here -->
                </div>
                
                <!-- Chat Input -->
                <form id="chat-form">
                    <input type="text" id="chat-input" placeholder="Nhập tin nhắn..." required>
                    <button type="submit">Gửi</button>
                </form>
            </div>
        </div>

        <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script src="js/chat-widget.js"></script>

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
                    }).then(() => {
                        location.reload();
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
                    window.location.href = "Login.jsp";
                    },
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
                    }).then(() => {
                        location.reload();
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
                    window.location.href = "Login.jsp";
                    },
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
            avatar.src = sender === "user" ? "https://www.pikpng.com/pngl/m/243-2439658_customer-service-icon-png-transparent-customer-icon-png.png" : "https://img.freepik.com/free-vector/chatbot-chat-message-vectorart_78370-4104.jpg";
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
            // Get current user ID from session - DISABLED: Using chat-widget.js instead
            /*
            const currentUserId = ${sessionScope.acc != null ? sessionScope.acc.user_id : 'null'};
            const adminUserId = 1; // Admin user ID - adjust as needed

            async function loadChatHistory() {
                try {
                    if (!currentUserId) {
                        document.getElementById('chat-content').innerHTML = `
                            <div class="empty-chat">
                                <i class="fa fa-lock"></i>
                                <h3>Bạn cần đăng nhập</h3>
                                <p>Vui lòng đăng nhập để sử dụng chat</p>
                            </div>
                        `;
                        return;
                    }

                    const res = await fetch(`customer-chat/`);
                    console.log("Chat API Response status:", res.status);
                    
                    if (res.status === 401) {
                        document.getElementById('chat-content').innerHTML = `
                            <div class="empty-chat">
                                <i class="fa fa-lock"></i>
                                <h3>Bạn cần đăng nhập</h3>
                                <p>Vui lòng đăng nhập để sử dụng chat</p>
                            </div>
                        `;
                        return;
                    }
                    
                    if (!res.ok) {
                        console.error("Chat API Error:", res.statusText);
                        document.getElementById('chat-content').innerHTML = `
                            <div class="empty-chat">
                                <i class="fa fa-exclamation-triangle"></i>
                                <h3>Lỗi kết nối</h3>
                                <p>Không thể tải lịch sử chat</p>
                            </div>
                        `;
                        return;
                    }

                    const messages = await res.json();
                    console.log("Chat messages received:", messages);

                    const chatContent = document.getElementById('chat-content');
                    chatContent.innerHTML = "";
                    
                    if (!messages || messages.length === 0) {
                        chatContent.innerHTML = `
                            <div class="empty-chat">
                                <i class="fa fa-comments"></i>
                                <h3>Chưa có tin nhắn nào</h3>
                                <p>Bắt đầu cuộc trò chuyện với sales</p>
                            </div>
                        `;
                        return;
                    }

                    messages.forEach(msg => {
                        console.log("Processing message:", msg);
                        const isCustomer = msg.senderId === currentUserId;
                        const align = isCustomer ? "right" : "left";
                        const bubbleColor = isCustomer ? "#007bff" : "#e9ecef";
                        const color = isCustomer ? "white" : "black";
                        const timestamp = new Date(msg.sendAt).toLocaleString();

                        const messageClass = isCustomer ? 'customer' : 'admin';
                        chatContent.innerHTML += `
                            <div class="message-bubble ${messageClass}">
                                <div class="bubble">
                                    <div>${msg.message}</div>
                                    <div class="timestamp">${timestamp}</div>
                                </div>
                            </div>
                        `;
                    });
                    chatContent.scrollTop = chatContent.scrollHeight;
                } catch (error) {
                    console.error("Error loading chat history:", error);
                    document.getElementById('chat-content').innerHTML = `
                        <div class="empty-chat">
                            <i class="fa fa-exclamation-triangle"></i>
                            <h3>Lỗi hệ thống</h3>
                            <p>Không thể tải tin nhắn: ${error.message}</p>
                        </div>
                    `;
                }
            }

            async function sendChatMessage(message) {
                try {
                    if (!currentUserId) {
                        alert('Bạn cần đăng nhập để sử dụng chat!');
                        return;
                    }

                    const res = await fetch("customer-chat/", {
                        method: "POST",
                        headers: {"Content-Type": "application/json"},
                        body: JSON.stringify({
                            message: message
                        })
                    });
                    
                    if (res.status === 401) {
                        document.getElementById('chat-content').innerHTML = `
                            <div class="empty-chat">
                                <i class="fa fa-lock"></i>
                                <h3>Bạn cần đăng nhập</h3>
                                <p>Vui lòng đăng nhập để sử dụng chat</p>
                            </div>
                        `;
                        return;
                    }
                    
                    if (res.ok) {
                        const result = await res.json();
                        if (result.success) {
                            loadChatHistory();
                        } else {
                            alert('Không thể gửi tin nhắn. Vui lòng thử lại.');
                        }
                    } else {
                        alert('Không thể gửi tin nhắn. Vui lòng thử lại.');
                    }
                } catch (error) {
                    console.error("Error sending message:", error);
                    alert('Không thể gửi tin nhắn. Vui lòng thử lại.');
                }
            }
            */

            // Chat Widget Events - DISABLED: Using chat-widget.js instead
            /*
            document.addEventListener('DOMContentLoaded', function() {
                // Chat button click event
                const chatButton = document.getElementById('chat-button');
                const chatPopup = document.getElementById('chat-popup');
                const closeBtn = document.getElementById('close-chat-btn');
                const chatForm = document.getElementById('chat-form');
                const chatInput = document.getElementById('chat-input');

                // Open chat popup
                chatButton.onclick = function() {
                    chatPopup.style.display = 'block';
                    loadChatHistory();
                    // Start auto-refresh when chat is open
                    startChatRefresh();
                };

                // Close chat popup
                closeBtn.onclick = function() {
                    chatPopup.style.display = 'none';
                    stopChatRefresh();
                };

                // Send message form
                chatForm.onsubmit = function(e) {
                    e.preventDefault();
                    const message = chatInput.value.trim();
                    if (!message) return;
                    
                    chatInput.value = '';
                    sendChatMessage(message);
                };

                // Typing indicator
                let typingTimeout;
                chatInput.addEventListener('input', function() {
                    if (typingTimeout) {
                        clearTimeout(typingTimeout);
                    }
                    
                    // Show typing indicator
                    showTypingIndicator();
                    
                    // Hide typing indicator after 2 seconds of no input
                    typingTimeout = setTimeout(() => {
                        hideTypingIndicator();
                    }, 2000);
                });
            */

                /*
                function showTypingIndicator() {
                    const chatContent = document.getElementById('chat-content');
                    let typingDiv = document.getElementById('typing-indicator');
                    
                    if (!typingDiv) {
                        typingDiv = document.createElement('div');
                        typingDiv.id = 'typing-indicator';
                        typingDiv.style.cssText = `
                            text-align: left;
                            margin-bottom: 12px;
                        `;
                        typingDiv.innerHTML = `
                            <div style="background: #e9ecef; color: #333; border-radius: 8px; padding: 8px 12px; display: inline-block; max-width: 80%;">
                                <div style="display: flex; align-items: center; gap: 4px;">
                                    <span style="font-size: 12px; opacity: 0.7;">Sales đang nhập</span>
                                    <div class="typing-dots">
                                        <span></span>
                                        <span></span>
                                        <span></span>
                                    </div>
                                </div>
                            </div>
                        `;
                        chatContent.appendChild(typingDiv);
                    }
                    
                    chatContent.scrollTop = chatContent.scrollHeight;
                }

                function hideTypingIndicator() {
                    const typingDiv = document.getElementById('typing-indicator');
                    if (typingDiv) {
                        typingDiv.remove();
                    }
                }

                // Enter key to send message
                chatInput.onkeypress = function(e) {
                    if (e.key === 'Enter' && !e.shiftKey) {
                        e.preventDefault();
                        chatForm.dispatchEvent(new Event('submit'));
                    }
                };
            });

            // Auto-refresh functions
            let chatRefreshInterval;
            function startChatRefresh() {
                // Refresh every 5 seconds
                chatRefreshInterval = setInterval(loadChatHistory, 5000);
            }

            function stopChatRefresh() {
                if (chatRefreshInterval) {
                    clearInterval(chatRefreshInterval);
                }
            }
            */

        </script>

    </body>
</html>
