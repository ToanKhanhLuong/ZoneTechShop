// Chat Widget JavaScript
class ChatWidget {
    constructor() {
        this.isOpen = false;
        this.messages = [];
        this.typingTimeout = null;
        this.init();
    }

    init() {
        console.log('ChatWidget init() called');
        
        // Check if chat widget already exists in HTML
        const existingWidget = document.getElementById('chat-widget');
        if (existingWidget) {
            console.log('Using existing chat widget from HTML');
            this.bindEvents();
            this.loadInitialMessage();
            this.loadChatHistory();
            
            // Add a test message to verify the widget is working
            setTimeout(() => {
                this.addMessage({
                    text: 'Chat widget đã được khởi tạo thành công!',
                    sender: 'system',
                    timestamp: new Date()
                });
            }, 1000);
            
            return;
        }

        // Create chat widget if it doesn't exist
        this.createChatWidget();
        this.bindEvents();
        this.loadInitialMessage();
        this.loadChatHistory();
    }

    createChatWidget() {
        // Use existing chat widget from HTML instead of creating new one
        console.log('Using existing chat widget from HTML');
    }

    bindEvents() {
        const toggleBtn = document.getElementById('chat-button');
        const closeBtn = document.getElementById('close-chat-btn');
        const chatInput = document.getElementById('chat-input');
        const sendBtn = document.querySelector('#chat-form button');

        console.log('Binding events to existing chat widget elements');
        console.log('Toggle button:', toggleBtn);
        console.log('Close button:', closeBtn);
        console.log('Chat input:', chatInput);
        console.log('Send button:', sendBtn);

        if (toggleBtn) {
            toggleBtn.addEventListener('click', () => this.toggleChat());
        }
        
        if (closeBtn) {
            closeBtn.addEventListener('click', () => this.closeChat());
        }
        
        if (sendBtn) {
            sendBtn.addEventListener('click', (e) => {
                e.preventDefault();
                this.sendMessage();
            });
        }
        
        if (chatInput) {
            chatInput.addEventListener('keypress', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    this.sendMessage();
                }
            });

            chatInput.addEventListener('input', () => {
                this.handleTyping();
            });
        }

        // Close chat when clicking outside
        document.addEventListener('click', (e) => {
            const chatWidget = document.getElementById('chat-widget');
            if (chatWidget && !chatWidget.contains(e.target) && this.isOpen) {
                this.closeChat();
            }
        });
    }

    toggleChat() {
        if (this.isOpen) {
            this.closeChat();
        } else {
            this.openChat();
        }
    }

    openChat() {
        console.log('openChat() called');
        const popup = document.getElementById('chat-popup');
        if (popup) {
            popup.style.display = 'block';
            this.isOpen = true;
            
            console.log('Chat popup opened');
            console.log('Chat content container:', document.getElementById('chat-content'));
            
            // Focus on input
            setTimeout(() => {
                const chatInput = document.getElementById('chat-input');
                if (chatInput) chatInput.focus();
            }, 300);

            // Scroll to bottom
            this.scrollToBottom();
        }
    }

    closeChat() {
        const popup = document.getElementById('chat-popup');
        if (popup) {
            popup.style.display = 'none';
            this.isOpen = false;
        }
    }

    loadInitialMessage() {
        // Load chat history from server
        this.loadChatHistory();
    }

    loadChatHistory() {
        // Check if user is logged in
        const isLoggedIn = this.checkUserLogin();
        if (!isLoggedIn) {
            this.addMessage({
                text: 'Vui lòng đăng nhập để sử dụng tính năng chat với sales.',
                sender: 'system',
                timestamp: new Date()
            });
            return;
        }

        // Show welcome message instead of loading chat history
        this.addMessage({
            text: 'Xin chào! Tôi có thể giúp gì cho bạn? Bạn có thể hỏi về sản phẩm, đơn hàng hoặc bất kỳ thắc mắc nào khác.',
            sender: 'sales',
            timestamp: new Date()
        });
    }

    checkUserLogin() {
        // Check if user is logged in by checking if we have a user ID
        const userId = this.getCurrentUserId();
        const isLoggedIn = userId !== null && userId > 0;
        console.log('Checking user login:', isLoggedIn, 'User ID:', userId);
        return isLoggedIn;
    }

    getCurrentUserId() {
        // Get current user ID from session or hidden input
        const userIdInput = document.querySelector('input[name="userId"]');
        const userId = userIdInput ? parseInt(userIdInput.value) : null;
        console.log('Getting current user ID:', userId);
        return userId;
    }

    removeLastMessage() {
        console.log('removeLastMessage() called');
        const messagesContainer = document.getElementById('chat-content');
        if (messagesContainer) {
            const lastMessage = messagesContainer.lastElementChild;
            if (lastMessage) {
                console.log('Removing last message:', lastMessage.textContent);
                lastMessage.remove();
            }
        }
    }

    refreshChat() {
        // Only refresh if user is logged in and chat is open
        if (!this.checkUserLogin() || !this.isOpen) return;

        fetch('customer-chat/')
            .then(response => {
                if (response.ok) {
                    return response.json();
                } else {
                    throw new Error('Failed to refresh chat');
                }
            })
            .then(data => {
                if (data && data.length > 0) {
                    // Check if there are new messages
                    const currentMessageCount = this.messages.length;
                    const newMessages = data.slice(currentMessageCount);
                    
                    if (newMessages.length > 0) {
                        console.log('Adding new messages:', newMessages.length);
                        // Add new messages
                        newMessages.forEach(msg => {
                            const isUser = msg.senderId === this.getCurrentUserId();
                            this.addMessage({
                                text: msg.message,
                                sender: isUser ? 'user' : 'sales',
                                timestamp: new Date(msg.sendAt)
                            });
                        });
                        
                        // Show notification for new messages from sales
                        const salesMessages = newMessages.filter(msg => msg.senderId !== this.getCurrentUserId());
                        if (salesMessages.length > 0) {
                            this.showNotification('Bạn có tin nhắn mới từ sales!');
                        }
                    } else {
                        console.log('No new messages to add');
                    }
                } else {
                    console.log('No data received from server');
                }
            })
            .catch(error => {
                console.error('Error refreshing chat:', error);
            });
    }

    showNotification(message) {
        // Show browser notification if supported
        if ('Notification' in window && Notification.permission === 'granted') {
            new Notification('ZoneTech Chat', {
                body: message,
                icon: '/img/logoWebsite.jpg'
            });
        }
        
        // Also show in-page notification
        const notification = document.createElement('div');
        notification.className = 'chat-notification';
        notification.textContent = message;
        notification.style.cssText = `
            position: fixed;
            top: 20px;
            right: 20px;
            background: #4CAF50;
            color: white;
            padding: 10px 15px;
            border-radius: 5px;
            z-index: 10000;
            animation: slideIn 0.3s ease;
        `;
        
        document.body.appendChild(notification);
        
        setTimeout(() => {
            notification.remove();
        }, 3000);
    }

    sendMessage() {
        const input = document.getElementById('chat-input');
        const message = input.value.trim();
        
        if (!message) return;

        // Check if user is logged in
        if (!this.checkUserLogin()) {
            this.addMessage({
                text: 'Vui lòng đăng nhập để gửi tin nhắn.',
                sender: 'system',
                timestamp: new Date()
            });
            return;
        }

        // Add user message to UI immediately
        this.addMessage({
            text: message,
            sender: 'user',
            timestamp: new Date()
        });

        // Clear input
        input.value = '';

        // Send message to server
        this.sendMessageToServer(message);
    }

    sendMessageToServer(message) {
        const userId = this.getCurrentUserId();
        if (!userId) {
            this.addMessage({
                text: 'Vui lòng đăng nhập để sử dụng chat.',
                sender: 'system',
                timestamp: new Date()
            });
            return;
        }

        // Gọi API chatbot mới
        fetch('chatbot', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `message=${encodeURIComponent(message)}`
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            return response.json();
        })
        .then(data => {
            if (data.error) {
                this.addMessage({
                    text: 'Xin lỗi, có lỗi xảy ra: ' + data.error,
                    sender: 'system',
                    timestamp: new Date()
                });
            } else if (data.reply) {
                this.addMessage({
                    text: data.reply,
                    sender: 'sales',
                    timestamp: new Date()
                });
            }
        })
        .catch(error => {
            console.error('Error sending message:', error);
            this.addMessage({
                text: 'Xin lỗi, không thể gửi tin nhắn. Vui lòng thử lại.',
                sender: 'system',
                timestamp: new Date()
            });
        });
    }



    addMessage(messageData) {
        const messagesContainer = document.getElementById('chat-content');
        if (!messagesContainer) {
            console.error('Chat content container not found');
            return;
        }
        
        console.log('Adding message to container. Current children:', messagesContainer.children.length);
        console.log('Container element:', messagesContainer);
        console.log('Container height:', messagesContainer.offsetHeight);
        console.log('Container display:', messagesContainer.style.display);
        console.log('Container visibility:', messagesContainer.style.visibility);
        
        const messageElement = document.createElement('div');
        messageElement.className = `chat-message ${messageData.sender}`;
        
        const timeString = this.formatTime(messageData.timestamp);
        
        messageElement.innerHTML = `
            <div class="message-bubble">
                <div class="message-text">${this.escapeHtml(messageData.text)}</div>
                <div class="message-time">${timeString}</div>
            </div>
        `;
        
        // Force the message to be visible
        messageElement.style.display = 'flex';
        messageElement.style.visibility = 'visible';
        messageElement.style.opacity = '1';
        messageElement.style.height = 'auto';
        messageElement.style.width = 'auto';
        
        messagesContainer.appendChild(messageElement);
        this.scrollToBottom();
        
        // Add to messages array
        this.messages.push(messageData);
        
        console.log('Message added to UI:', messageData);
        console.log('Container children after adding:', messagesContainer.children.length);
        
        // Check if message is still there after a short delay
        setTimeout(() => {
            console.log('Container children after 100ms:', messagesContainer.children.length);
            if (messagesContainer.children.length === 0) {
                console.error('MESSAGES WERE CLEARED!');
            } else {
                // Check if messages are visible
                const lastMessage = messagesContainer.lastElementChild;
                console.log('Last message element:', lastMessage);
                console.log('Last message display style:', lastMessage.style.display);
                console.log('Last message visibility:', lastMessage.style.visibility);
                console.log('Last message opacity:', lastMessage.style.opacity);
                console.log('Last message height:', lastMessage.offsetHeight);
                console.log('Last message width:', lastMessage.offsetWidth);
                
                // Force the message to be visible if it has zero dimensions
                if (lastMessage.offsetHeight === 0 || lastMessage.offsetWidth === 0) {
                    console.log('Message has zero dimensions, forcing visibility...');
                    lastMessage.style.display = 'flex';
                    lastMessage.style.visibility = 'visible';
                    lastMessage.style.opacity = '1';
                    lastMessage.style.height = 'auto';
                    lastMessage.style.width = 'auto';
                    
                    // Also check the message bubble
                    const messageBubble = lastMessage.querySelector('.message-bubble');
                    if (messageBubble) {
                        messageBubble.style.display = 'block';
                        messageBubble.style.visibility = 'visible';
                        messageBubble.style.opacity = '1';
                    }
                }
            }
        }, 100);
    }

    showTypingIndicator() {
        const indicator = document.getElementById('typingIndicator');
        indicator.classList.add('active');
        this.scrollToBottom();
    }

    hideTypingIndicator() {
        const indicator = document.getElementById('typingIndicator');
        indicator.classList.remove('active');
    }

    handleTyping() {
        // Clear existing timeout
        if (this.typingTimeout) {
            clearTimeout(this.typingTimeout);
        }

        // Set new timeout
        this.typingTimeout = setTimeout(() => {
            // Handle typing stopped
        }, 1000);
    }

    scrollToBottom() {
        const messagesContainer = document.getElementById('chat-content');
        if (messagesContainer) {
            messagesContainer.scrollTop = messagesContainer.scrollHeight;
        }
    }

    formatTime(date) {
        return date.toLocaleTimeString('vi-VN', {
            hour: '2-digit',
            minute: '2-digit'
        });
    }

    escapeHtml(text) {
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

    // Method to add system messages (for notifications, etc.)
    addSystemMessage(text) {
        this.addMessage({
            text: text,
            sender: 'system',
            timestamp: new Date()
        });
    }

    // Method to clear chat
    clearChat() {
        console.error('clearChat() called - this should not happen during normal operation');
        console.trace('clearChat() call stack:');
        const messagesContainer = document.getElementById('chat-content');
        if (messagesContainer) {
            messagesContainer.innerHTML = '';
            this.messages = [];
            this.loadInitialMessage();
        }
    }
}

// Initialize chat widget when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    // Prevent multiple initializations
    if (window.chatWidget) {
        console.log('Chat widget already initialized, skipping...');
        return;
    }
    
    console.log('Initializing chat widget...');
    window.chatWidget = new ChatWidget();
});

// Export for use in other scripts
if (typeof module !== 'undefined' && module.exports) {
    module.exports = ChatWidget;
} 