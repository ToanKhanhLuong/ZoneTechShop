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