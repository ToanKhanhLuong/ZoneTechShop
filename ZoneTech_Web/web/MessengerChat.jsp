<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giao tiếp với khách hàng - ZoneTech</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <link rel="stylesheet" href="css/messenger-chat.css" />
</head>
<body>
    <div class="messenger-container">
        <div class="messenger-sidebar">
            <div class="messenger-header">
                <h2><i class="fas fa-comments"></i>Giao tiếp với khách hàng</h2>
                <button class="back-btn" onclick="window.history.back()"><i class="fas fa-arrow-left"></i></button>
            </div>
            <div class="customer-search">
                <input type="text" id="customerSearch" placeholder="Tìm kiếm khách hàng..." onkeyup="filterCustomers()">
            </div>
            <div class="customer-list" id="customerList">
                <!-- Customer list will be loaded dynamically -->
            </div>
        </div>
        
        <div class="messenger-main">
            <div class="empty-state" id="emptyState">
                <i class="fas fa-comments"></i>
                <h3>Chọn khách hàng để bắt đầu chat</h3>
                <p>Danh sách khách hàng đang chờ hỗ trợ sẽ hiển thị ở đây</p>
            </div>
            
            <div class="chat-interface" id="chatInterface" style="display: none;">
                <div class="chat-header">
                    <div class="chat-header-info">
                        <div class="chat-header-avatar" id="chatHeaderAvatar"></div>
                        <div class="chat-header-details">
                            <h3 id="chatHeaderName">Tên khách hàng</h3>
                            <p id="chatHeaderStatus">Đang hoạt động</p>
                        </div>
                    </div>
                </div>
                
                <div class="chat-messages" id="chatMessages"></div>
                
                <div class="chat-input-container">
                    <div class="chat-input-wrapper">
                        <textarea class="chat-input" id="chatInput" placeholder="Nhập tin nhắn..." rows="1" onkeypress="handleKeyPress(event)"></textarea>
                        <button class="chat-send-btn" onclick="sendMessage()">
                            <i class="fas fa-paper-plane"></i>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Hidden inputs for session data -->
    <input type="hidden" id="currentUserId" value="${sessionScope.acc.user_id}" />
    <!-- Server data will be processed in JSP -->

    <script>
        let currentCustomer = null;
        let messages = {};
        let customers = [];
        let currentUserId = document.getElementById('currentUserId').value;

        // Load current user from session
        function getCurrentUser() {
            return currentUserId;
        }




        // Load customers from server-side data
        function loadCustomers() {
            console.log('=== JSP Debug ===');
            console.log('Loading customers from server data...');
            
            // For now, just render empty list and show debug info
            console.log('Request scope customers:', '${requestScope.customers}');
            console.log('Request scope customers size:', '${requestScope.customers.size()}');
            
            // Check if we have server data
            const hasServerData = '${requestScope.customers != null && requestScope.customers.size() > 0}' === 'true';
            console.log('Has server data:', hasServerData);
            
            if (hasServerData) {
                console.log('Server data available, but need to implement JSP iteration');
                // TODO: Implement JSP iteration to process server data
            }
            
            console.log('Rendering empty list for now');
            renderCustomerList(); // Render empty list for now
        }

        // Update notification badge
        function updateNotificationBadge(count) {
            const badge = document.getElementById('notification-badge');
            if (count > 0) {
                if (!badge) {
                    const newBadge = document.createElement('div');
                    newBadge.id = 'notification-badge';
                    newBadge.style.cssText = `
                        position: fixed;
                        top: 20px;
                        right: 20px;
                        background: #ff4757;
                        color: white;
                        border-radius: 50%;
                        width: 24px;
                        height: 24px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 12px;
                        font-weight: bold;
                        z-index: 1001;
                        animation: notification-pulse 2s infinite;
                        box-shadow: 0 4px 8px rgba(255, 71, 87, 0.3);
                    `;
                    newBadge.textContent = count > 99 ? '99+' : count;
                    document.body.appendChild(newBadge);
                } else {
                    badge.textContent = count > 99 ? '99+' : count;
                }
            } else {
                if (badge) {
                    badge.remove();
                }
            }
        }

        // Load conversation history
        async function loadConversationHistory(customerId) {
            try {
                const response = await fetch(`conversation/history/${currentUserId}/${customerId}`);
                if (response.ok) {
                    const data = await response.json();
                    messages[customerId] = data.map(msg => ({
                        id: msg.conversationId,
                        text: msg.message,
                        sender: msg.senderId === currentUserId ? 'sales' : 'customer',
                        time: formatTime(msg.sendAt)
                    }));
                    renderMessages(customerId);
                } else {
                    console.error('Failed to load conversation history:', response.statusText);
                }
            } catch (error) {
                console.error('Error loading conversation history:', error);
            }
        }

        // Send message to server
        async function sendMessageToServer(message) {
            try {
                const response = await fetch('conversation/', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        receiverId: currentCustomer.id,
                        message: message
                    })
                });

                if (response.ok) {
                    const result = await response.json();
                    if (result.success) {
                        // Reload conversation history
                        await loadConversationHistory(currentCustomer.id);
                        return true;
                    }
                }
                return false;
            } catch (error) {
                console.error('Error sending message:', error);
                return false;
            }
        }

        // Mark messages as read
        async function markMessagesAsRead(senderId, receiverId) {
            try {
                const response = await fetch('conversation/mark-read', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify({
                        senderId: senderId,
                        receiverId: receiverId
                    })
                });

                if (response.ok) {
                    const result = await response.json();
                    return result.success;
                }
                return false;
            } catch (error) {
                console.error('Error marking messages as read:', error);
                return false;
            }
        }

        // Format time for display
        function formatTime(timestamp) {
            if (!timestamp) return 'Vừa xong';
            
            const date = new Date(timestamp);
            const now = new Date();
            const diffMs = now - date;
            const diffMins = Math.floor(diffMs / 60000);
            const diffHours = Math.floor(diffMs / 3600000);
            const diffDays = Math.floor(diffMs / 86400000);

            if (diffMins < 1) return 'Vừa xong';
            if (diffMins < 60) return `${diffMins} phút trước`;
            if (diffHours < 24) return `${diffHours} giờ trước`;
            if (diffDays < 7) return `${diffDays} ngày trước`;
            
            return date.toLocaleDateString('vi-VN');
        }

        function getInitials(name) {
            return name.split(' ').map(word => word.charAt(0)).join('').toUpperCase();
        }

        function renderCustomerList() {
            const customerList = document.getElementById('customerList');
            customerList.innerHTML = '';
            
            if (customers.length === 0) {
                customerList.innerHTML = `
                    <div style="text-align: center; padding: 50px; color: rgba(255, 255, 255, 0.7);">
                        <i class="fas fa-users" style="font-size: 48px; margin-bottom: 20px;"></i>
                        <h3>Chưa có khách hàng nào</h3>
                        <p>Khi có khách hàng chat, họ sẽ xuất hiện ở đây</p>
                    </div>
                `;
                return;
            }
            
            customers.forEach(customer => {
                const customerItem = document.createElement('div');
                customerItem.className = 'customer-item';
                customerItem.setAttribute('data-customer-id', customer.id);
                customerItem.onclick = () => selectCustomer(customer.id);
                
                customerItem.innerHTML = `
                    <div class="customer-avatar">${getInitials(customer.name)}</div>
                    <div class="customer-info">
                        <div class="customer-name">${customer.name}</div>
                        <div class="customer-last-message">${customer.lastMessage}</div>
                        <div class="customer-time">${customer.time}</div>
                    </div>
                    <div class="customer-status ${customer.status}"></div>
                `;
                
                // Add unread badge if needed
                if (customer.unread > 0) {
                    const unreadBadge = document.createElement('div');
                    unreadBadge.className = 'unread-badge';
                    unreadBadge.textContent = customer.unread;
                    customerItem.appendChild(unreadBadge);
                }
                
                customerList.appendChild(customerItem);
            });
        }

        function filterCustomers() {
            const searchTerm = document.getElementById('customerSearch').value.toLowerCase();
            const customerItems = document.querySelectorAll('.customer-item');
            let visibleCount = 0;
            
            customerItems.forEach(item => {
                const customerName = item.querySelector('.customer-name').textContent.toLowerCase();
                const lastMessage = item.querySelector('.customer-last-message').textContent.toLowerCase();
                const isVisible = customerName.includes(searchTerm) || lastMessage.includes(searchTerm);
                
                item.style.display = isVisible ? 'flex' : 'none';
                if (isVisible) visibleCount++;
            });
            
            // Show "no results" message if no customers match
            const noResultsDiv = document.getElementById('no-results');
            if (visibleCount === 0 && searchTerm.length > 0) {
                if (!noResultsDiv) {
                    const newNoResults = document.createElement('div');
                    newNoResults.id = 'no-results';
                    newNoResults.style.cssText = `
                        text-align: center;
                        padding: 40px 20px;
                        color: rgba(255, 255, 255, 0.7);
                        font-style: italic;
                    `;
                    newNoResults.innerHTML = `
                        <i class="fas fa-search" style="font-size: 24px; margin-bottom: 10px; display: block;"></i>
                        <p>Không tìm thấy khách hàng nào</p>
                    `;
                    document.getElementById('customerList').appendChild(newNoResults);
                }
            } else {
                if (noResultsDiv) {
                    noResultsDiv.remove();
                }
            }
        }

        function selectCustomer(customerId) {
            document.querySelectorAll('.customer-item').forEach(item => item.classList.remove('active'));
            const selectedItem = document.querySelector(`[data-customer-id="${customerId}"]`);
            if (selectedItem) selectedItem.classList.add('active');

            currentCustomer = customers.find(c => c.id === customerId);
            if (currentCustomer) {
                showChatInterface();
                loadConversationHistory(customerId);
                updateChatHeader();
                // Mark messages as read
                markMessagesAsRead(currentCustomer.id, currentUserId);
            }
        }

        function showChatInterface() {
            document.getElementById('emptyState').style.display = 'none';
            document.getElementById('chatInterface').style.display = 'flex';
        }

        function updateChatHeader() {
            if (currentCustomer) {
                document.getElementById('chatHeaderName').textContent = currentCustomer.name;
                document.getElementById('chatHeaderStatus').textContent = currentCustomer.status === 'online' ? 'Đang hoạt động' : 'Không hoạt động';
                document.getElementById('chatHeaderAvatar').textContent = getInitials(currentCustomer.name);
            }
        }

        function loadChatHistory(customerId) {
            // This function is now replaced by loadConversationHistory
            loadConversationHistory(customerId);
        }

        function renderMessages(customerId) {
            const chatMessages = document.getElementById('chatMessages');
            const messageList = messages[customerId] || [];
            chatMessages.innerHTML = '';
            
            if (messageList.length === 0) {
                chatMessages.innerHTML = `
                    <div class="empty-state">
                        <i class="fas fa-comments"></i>
                        <h3>Chưa có tin nhắn nào</h3>
                        <p>Bắt đầu cuộc trò chuyện với khách hàng</p>
                    </div>
                `;
                return;
            }
            
            messageList.forEach(message => {
                const messageElement = document.createElement('div');
                messageElement.className = `message ${message.sender}`;
                messageElement.innerHTML = `
                    <div class="message-bubble">
                        <div class="message-text">${message.text}</div>
                        <div class="message-time">${message.time}</div>
                    </div>
                `;
                chatMessages.appendChild(messageElement);
            });
            
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        // Load customers when page loads
        document.addEventListener('DOMContentLoaded', function() {
            // Check if this is sale access
            const isSaleAccess = document.getElementById('saleChatAccess').value === 'true';
            
            if (currentUserId) {
                // Load customers immediately
                loadCustomers();
                
                // Refresh data every 30 seconds
                setInterval(loadCustomers, 30000);
                
                // Auto-refresh conversation if chat is open
                setInterval(() => {
                    if (currentCustomer && document.getElementById('chatInterface').style.display !== 'none') {
                        loadConversationHistory(currentCustomer.id);
                    }
                }, 10000); // Refresh every 10 seconds when chat is open
            } else {
                console.error('User not logged in');
                // Redirect to login or show error
                document.body.innerHTML = '<div style="text-align: center; padding: 50px;"><h2>Vui lòng đăng nhập để sử dụng tính năng chat</h2></div>';
            }
        });

        async function sendMessage() {
            const input = document.getElementById('chatInput');
            const message = input.value.trim();
            if (!message || !currentCustomer) return;

            // Show loading state
            const sendBtn = document.querySelector('.chat-send-btn');
            const originalText = sendBtn.innerHTML;
            sendBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
            sendBtn.disabled = true;

            // Clear input immediately for better UX
            input.value = '';

            // Send message to server
            const success = await sendMessageToServer(message);
            
            // Restore button state
            sendBtn.innerHTML = originalText;
            sendBtn.disabled = false;
            
            if (!success) {
                // If failed, show error message
                alert('Không thể gửi tin nhắn. Vui lòng thử lại.');
            }
        }

        function handleKeyPress(event) {
            if (event.key === 'Enter' && !event.shiftKey) {
                event.preventDefault();
                sendMessage();
            }
        }
    </script>
</body>
</html> 