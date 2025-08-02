let sidebarCollapsed = false;

function toggleSidebar() {
    const sidebar = document.getElementById('sidebar');
    const mainContent = document.getElementById('main-content');
    const toggleIcon = document.getElementById('toggleIcon');

    sidebarCollapsed = !sidebarCollapsed;

    if (sidebarCollapsed) {
        sidebar.classList.add('collapsed');
        mainContent.classList.add('expanded');
        toggleIcon.classList.remove('fa-bars');
        toggleIcon.classList.add('fa-times');
    } else {
        sidebar.classList.remove('collapsed');
        mainContent.classList.remove('expanded');
        toggleIcon.classList.remove('fa-times');
        toggleIcon.classList.add('fa-bars');
    }
}

function submitForm() {
    const form = document.getElementById('filterForm');
    const submitButton = form.querySelector('button[type="submit"]');
    if (submitButton) {
        submitButton.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>Loading...';
        submitButton.disabled = true;
    }
    form.submit();
}

function resetFilters() {
    document.getElementById('statusFilter').value = '';
    document.getElementById('dateFilter').value = '';
    document.getElementById('priorityFilter').value = '';
    document.getElementById('stockFilter').value = '';
    document.getElementById('searchInput').value = '';

    const orderCards = document.querySelectorAll('.order-card');
    orderCards.forEach(card => {
        card.style.display = '';
    });

    submitForm();
}

function searchOrders() {
    const searchInput = document.getElementById('searchInput');
    const filter = searchInput.value.trim().toUpperCase();
    const orderCards = document.querySelectorAll('.order-card');

    orderCards.forEach(card => {
        const orderNumber = card.querySelector('.order-number').textContent.trim().toUpperCase();
        const customerName = card.querySelector('.customer-name').textContent.trim().toUpperCase();
        const customerPhone = card.querySelector('.customer-details').textContent.trim().toUpperCase();

        if (orderNumber.indexOf(filter) > -1 ||
            customerName.indexOf(filter) > -1 ||
            customerPhone.indexOf(filter) > -1) {
            card.style.display = '';
        } else {
            card.style.display = 'none';
        }
    });
}

function filterOrders() {
    const status = document.getElementById('statusFilter').value;
    const dateRange = document.getElementById('dateFilter').value;
    const stockStatus = document.getElementById('stockFilter').value;
    const cards = document.querySelectorAll('.order-card');
    const today = new Date();
    cards.forEach(card => {
        let show = true;
        // Lọc trạng thái
        if (status) {
            show = card.classList.contains('status-' + status);
        }
        // Lọc ngày
        if (show && dateRange) {
            let dateStr = card.getAttribute('data-date');
            // Chuyển yyyy-MM-dd thành yyyy/MM/dd để JS parse chuẩn
            if (dateStr && dateStr.length === 10) {
                dateStr = dateStr.replace(/-/g, '/');
            }
            const orderDate = new Date(dateStr);
            if (dateRange === 'today') {
                show = orderDate.toDateString() === today.toDateString();
            } else if (dateRange === 'week') {
                const weekAgo = new Date(today);
                weekAgo.setDate(today.getDate() - 7);
                show = orderDate >= weekAgo && orderDate <= today;
            } else if (dateRange === 'month') {
                show = orderDate.getMonth() === today.getMonth() && orderDate.getFullYear() === today.getFullYear();
            }
        }
        // Lọc theo tình trạng stock
        if (show && stockStatus) {
            const stockWarningIcon = card.querySelector('.stock-warning-icon');
            if (stockStatus === 'outOfStock') {
                show = stockWarningIcon !== null;
            } else if (stockStatus === 'inStock') {
                show = stockWarningIcon === null;
            }
        }
        card.style.display = show ? '' : 'none';
    });
}

function packOrder(orderId) {
    console.log("Đang đóng gói order:", orderId); // kiểm tra giá trị truyền vào
    Swal.fire({
        title: 'Xác nhận đóng gói',
        text: `Bạn có chắc chắn muốn đánh dấu đơn hàng #${orderId} là Đã đóng gói?`,
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Đồng ý',
        cancelButtonText: 'Hủy'
    }).then((result) => {
        if (result.isConfirmed) {
            // Gửi AJAX cập nhật trạng thái
            fetch(`order-packing?service=packOrder&orderId=${orderId}`, {
                method: 'POST'
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    Swal.fire('Thành công!', 'Đơn hàng đã được đóng gói.', 'success').then(() => location.reload());
                } else {
                    Swal.fire('Lỗi!', data.message || 'Có lỗi xảy ra.', 'error');
                }
            })
            .catch(() => {
                Swal.fire('Lỗi!', 'Không thể kết nối server.', 'error');
            });
        }
    });
}

function alertManager(orderId) {
    console.log(`Cảnh báo manager sản phẩm trong #${orderId} đã hết`, orderId); // kiểm tra giá trị truyền vào
    Swal.fire({
        title: 'Xác nhận báo cáo Manager',
        text: `Bạn có chắc chắn muốn cảnh báo đơn hàng #${orderId} là Đã hết?`,
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Đồng ý',
        cancelButtonText: 'Hủy'
    }).then((result) => {
        if (result.isConfirmed) {
            // Gửi AJAX cập nhật trạng thái
            fetch(`order-packing?service=packOrder&orderId=${orderId}`, {
                method: 'POST'
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    Swal.fire('Thành công!', 'Đã báo cáo lên Manager.', 'success').then(() => location.reload());
                } else {
                    Swal.fire('Lỗi!', data.message || 'Có lỗi xảy ra.', 'error');
                }
            })
            .catch(() => {
                Swal.fire('Lỗi!', 'Không thể kết nối server.', 'error');
            });
        }
    });
}

function shipOrder(orderId) {
    if (confirm(`Bạn có chắc chắn muốn gửi đơn hàng ${orderId} cho shipper?`)) {
        console.log(`Shipping order: ${orderId}`);
        location.reload();
    }
}

function viewOrder(orderId) {
    window.location.href = `order-detail?id=${orderId}`;
}

function packAllOrders() {
    if (confirm('Bạn có chắc chắn muốn đóng gói tất cả đơn hàng chờ xử lý?')) {
        console.log('Packing all orders');
        location.reload();
    }
}

function shipAllOrders() {
    if (confirm('Bạn có chắc chắn muốn gửi tất cả đơn hàng đã đóng gói cho shipper?')) {
        console.log('Shipping all orders');
        location.reload();
    }
}

// ===== XỬ LÝ GỬI SHIPPER =====
document.addEventListener('DOMContentLoaded', function() {
    // Lắng nghe tất cả nút gửi shipper
    document.querySelectorAll('.send-to-shipper-btn').forEach(function(btn) {
        btn.addEventListener('click', function() {
            const orderId = btn.getAttribute('data-order-id');
            if (!orderId) return;
            // Nếu có Swal thì dùng, không thì dùng confirm
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    title: 'Xác nhận gửi shipper',
                    text: `Bạn có chắc chắn muốn gửi đơn hàng #${orderId} cho shipper?`,
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonText: 'Gửi',
                    cancelButtonText: 'Hủy'
                }).then((result) => {
                    if (result.isConfirmed) {
                        sendToShipper(orderId);
                    }
                });
            } else {
                if (confirm(`Bạn có chắc chắn muốn gửi đơn hàng #${orderId} cho shipper?`)) {
                    sendToShipper(orderId);
                }
            }
        });
    });
});

function sendToShipper(orderId) {
    fetch(`order-packing?service=send-to-shipper&orderId=${orderId}`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        }
    })
    .then(res => res.json())
    .then(data => {
        if (data.success) {
            if (typeof Swal !== 'undefined') {
                Swal.fire('Thành công!', 'Đơn hàng đã chuyển sang trạng thái ReadyToShip.', 'success').then(() => location.reload());
            } else {
                alert('Đơn hàng đã chuyển sang trạng thái ReadyToShip.');
                location.reload();
            }
        } else {
            if (typeof Swal !== 'undefined') {
                Swal.fire('Lỗi!', data.message || 'Có lỗi xảy ra.', 'error');
            } else {
                alert(data.message || 'Có lỗi xảy ra.');
            }
        }
    })
    .catch(() => {
        if (typeof Swal !== 'undefined') {
            Swal.fire('Lỗi!', 'Không thể kết nối server.', 'error');
        } else {
            alert('Không thể kết nối server.');
        }
    });
}

// ===== XỬ LÝ HIỂN THỊ CHI TIẾT CẢNH BÁO STOCK =====
function showStockWarningDetails(orderId) {
    //Tìm phần tử HTML đầu tiên thỏa mãn điều kiện(bla bla chatgpt bảo) còn t thì là lấy order-id từ thẻ HTML
    const orderCard = document.querySelector(`[data-order-id="${orderId}"]`);
    if (!orderCard) return;
    
    //Tạo mảng để lưu stock hết
    const outOfStockItems = [];
    //closest(): Tìm phần tử cha gần nhất có class order-item
    const stockItems = orderCard.querySelectorAll('.item-stock.stock-low');
    
    //forEach lấy name, quantity, stock ra để push vào mảng
    stockItems.forEach(item => {
        const productName = item.closest('.order-item').querySelector('.item-name').textContent;
        const quantity = item.closest('.order-item').querySelector('.item-quantity').textContent;
        const stockText = item.textContent.trim();
        outOfStockItems.push(`${productName} - ${quantity} - ${stockText}`);
    });

    if (outOfStockItems.length > 0) {
        Swal.fire({
            title: '⚠️ Cảnh báo: Sản phẩm hết hàng',
            html: `
                <div class="text-start">
                    <p><strong>Đơn hàng #${orderId}</strong> có các sản phẩm sau hết hàng:</p>
                    <ul class="text-danger">
                        ${outOfStockItems.map(item => `<li>${item}</li>`).join('')}
                    </ul>
                    <p class="text-warning mt-3">
                        <i class="fas fa-exclamation-triangle"></i>
                        Vui lòng bổ sung stock trước khi đóng gói!
                    </p>
                </div>
            `,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Thông báo Manager',
            cancelButtonText: 'Đã hiểu',
            confirmButtonColor: '#dc3545',
            cancelButtonColor: '#6c757d'
        }).then((result) => {
            if (result.isConfirmed) {
                // Gọi API để tạo thông báo cho Manager
                createManagerNotification(orderId, stockItems);
            }
        });
    }
}

//Đang có vấn đề về parse(đề nghị đổi sang json cho đỡ lỗi
// ===== TẠO THÔNG BÁO CHO MANAGER =====
function createManagerNotification(orderId, stockItems) {
    // Tạo danh sách các sản phẩm hết hàng để gửi lên server
    const notifications = [];
    
    stockItems.forEach(item => {
        const orderItem = item.closest('.order-item');
        const productName = orderItem.querySelector('.item-name').textContent.trim();
        const quantityText = orderItem.querySelector('.item-quantity').textContent.trim();
        const stockText = item.textContent.trim();
        
        // Lấy productId từ data attribute (nếu có) hoặc từ URL
        const productId = orderItem.getAttribute('data-product-id') || 0;
        
        // Parse quantity và stock từ text
        const quantity = parseInt(quantityText.replace(/[^\d]/g, '')) || 0;
        const currentStock = parseInt(stockText.match(/\d+/)[0]) || 0;
        
        // Debug logging
        console.log('Extracted data:', {
            productName,
            productId,
            quantity,
            currentStock,
            quantityText,
            stockText
        });
        
        notifications.push({
            orderId: orderId,
            productId: productId,
            productName: productName,
            requiredQuantity: quantity,
            currentStock: currentStock
        });
    });
    
    // Gửi từng thông báo lên server
    let successCount = 0;
    let totalCount = notifications.length;
    
    notifications.forEach((notification, index) => {
        // Kiểm tra nếu productId = 0 thì bỏ qua
        if (notification.productId === 0) {
            console.warn(`Skipping notification for product: ${notification.productName} - productId is 0`);
            successCount++;
            if (successCount === totalCount) {
                Swal.fire({
                    icon: 'warning',
                    title: 'Cảnh báo!',
                    text: 'Một số sản phẩm không thể tạo thông báo do thiếu thông tin productId.',
                    timer: 3000,
                    showConfirmButton: false
                });
            }
            return;
        }
        
        const formData = new URLSearchParams();
        formData.append('action', 'create');
        formData.append('orderId', notification.orderId);
        formData.append('productId', notification.productId);
        formData.append('productName', notification.productName);
        formData.append('requiredQuantity', notification.requiredQuantity);
        formData.append('currentStock', notification.currentStock);
        
        fetch('manager-notification', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            successCount++;
            
            if (data.success) {
                console.log(`Notification created for product: ${notification.productName}`);
            } else {
                console.error(`Failed to create notification for product: ${notification.productName}`);
            }
            
            // Kiểm tra nếu đã gửi xong tất cả
            if (successCount === totalCount) {
                if (successCount > 0) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Thành công!',
                        text: `Đã tạo ${successCount} thông báo cho Manager về sản phẩm hết hàng.`,
                        timer: 2000,
                        showConfirmButton: false
                    });
                } else {
                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi!',
                        text: 'Không thể tạo thông báo cho Manager.'
                    });
                }
            }
        })
        .catch(error => {
            console.error('Error creating notification:', error);
            successCount++;
            
            if (successCount === totalCount) {
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi!',
                    text: 'Có lỗi xảy ra khi tạo thông báo cho Manager.'
                });
            }
        });
    });
} 