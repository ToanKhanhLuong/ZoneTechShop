<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
        <%@page contentType="text/html" pageEncoding="UTF-8" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Sửa Discount - Electronics Shop Manager</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet"
                    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary-color: #D10024;
                        --primary-hover: #a8001a;
                        --secondary-color: #0f172a;
                        --secondary-light: #1e293b;
                        --accent-color: #ff3b3f;
                        --accent-light: #ffb3b5;
                        --text-primary: #0f172a;
                        --text-secondary: #64748b;
                        --text-muted: #94a3b8;
                        --bg-primary: #ffffff;
                        --bg-secondary: #f8fafc;
                        --bg-tertiary: #f1f5f9;
                        --border-color: #e2e8f0;
                        --border-light: #f1f5f9;
                        --success: #10b981;
                        --warning: #f59e0b;
                        --danger: #ef4444;
                        --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
                        --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
                        --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
                        --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
                    }

                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    body {
                        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
                        background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                        color: var(--text-primary);
                        line-height: 1.6;
                        min-height: 100vh;
                    }

                    /* Sidebar Styles */
                    .sidebar {
                        position: fixed;
                        top: 0;
                        left: 0;
                        height: 100vh;
                        width: 280px;
                        background: linear-gradient(180deg, var(--secondary-color) 0%, var(--secondary-light) 100%);
                        padding: 0;
                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                        box-shadow: var(--shadow-xl);
                        z-index: 1000;
                        overflow-y: auto;
                    }

                    .sidebar-header {
                        padding: 24px 20px;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                        background: rgba(0, 0, 0, 0.2);
                    }

                    .sidebar-header h3 {
                        color: var(--bg-primary);
                        font-size: 1.25rem;
                        font-weight: 700;
                        margin: 0;
                        display: flex;
                        align-items: center;
                        gap: 12px;
                    }

                    .sidebar-header .header-icon {
                        width: 32px;
                        height: 32px;
                        background: var(--primary-color);
                        border-radius: 8px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 16px;
                    }

                    .sidebar-nav {
                        padding: 20px 0;
                    }

                    .sidebar-nav a {
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        color: rgba(255, 255, 255, 0.8);
                        text-decoration: none;
                        padding: 12px 20px;
                        margin: 2px 16px;
                        border-radius: 8px;
                        transition: all 0.2s ease;
                        font-weight: 500;
                        position: relative;
                    }

                    .sidebar-nav a:hover {
                        background: rgba(255, 255, 255, 0.1);
                        color: var(--bg-primary);
                        transform: translateX(4px);
                    }

                    .sidebar-nav a.active {
                        background: var(--primary-color);
                        color: var(--bg-primary);
                        box-shadow: var(--shadow-md);
                    }

                    /* Main Content */
                    .main-content {
                        margin-left: 280px;
                        padding: 24px;
                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                        min-height: 100vh;
                    }

                    .page-header {
                        background: var(--bg-primary);
                        padding: 32px;
                        border-radius: 16px;
                        box-shadow: var(--shadow-md);
                        margin-bottom: 24px;
                        border: 1px solid var(--border-light);
                    }

                    .page-header h2 {
                        font-size: 2rem;
                        font-weight: 700;
                        color: var(--text-primary);
                        margin: 0;
                        display: flex;
                        align-items: center;
                        gap: 12px;
                    }

                    .page-header .header-icon {
                        width: 40px;
                        height: 40px;
                        background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                        border-radius: 12px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: white;
                        font-size: 18px;
                    }

                    /* Form Container */
                    .form-container {
                        background: var(--bg-primary);
                        border-radius: 16px;
                        box-shadow: var(--shadow-md);
                        border: 1px solid var(--border-light);
                        overflow: hidden;
                    }

                    .form-section {
                        padding: 32px;
                        border-bottom: 1px solid var(--border-light);
                    }

                    .form-section:last-child {
                        border-bottom: none;
                    }

                    .section-header {
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        margin-bottom: 24px;
                        padding-bottom: 16px;
                        border-bottom: 2px solid var(--border-light);
                    }

                    .section-header h4 {
                        font-weight: 600;
                        color: var(--text-primary);
                        margin: 0;
                    }

                    .section-icon {
                        width: 32px;
                        height: 32px;
                        background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                        border-radius: 8px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: white;
                        font-size: 14px;
                    }

                    .form-label {
                        font-weight: 600;
                        color: var(--text-primary);
                        margin-bottom: 8px;
                        display: flex;
                        align-items: center;
                        gap: 8px;
                    }

                    .form-label.required::after {
                        content: " *";
                        color: var(--danger);
                    }

                    .form-control,
                    .form-select {
                        border: 2px solid var(--border-color);
                        border-radius: 12px;
                        padding: 12px 16px;
                        font-size: 0.95rem;
                        transition: all 0.3s ease;
                        background: var(--bg-primary);
                    }

                    .form-control:focus,
                    .form-select:focus {
                        border-color: var(--primary-color);
                        box-shadow: 0 0 0 0.2rem rgba(209, 0, 36, 0.25);
                        outline: none;
                    }

                    .form-check-input:checked {
                        background-color: var(--primary-color);
                        border-color: var(--primary-color);
                    }

                    .btn {
                        border-radius: 12px;
                        padding: 12px 24px;
                        font-weight: 600;
                        transition: all 0.3s ease;
                        border: none;
                        cursor: pointer;
                    }

                    .btn-primary {
                        background: linear-gradient(135deg, var(--primary-color), var(--accent-color));
                        color: white;
                    }

                    .btn-primary:hover {
                        transform: translateY(-2px);
                        box-shadow: var(--shadow-lg);
                    }

                    .btn-secondary {
                        background: var(--bg-secondary);
                        color: var(--text-primary);
                        border: 2px solid var(--border-color);
                    }

                    .btn-secondary:hover {
                        background: var(--border-color);
                        transform: translateY(-2px);
                    }

                    .alert {
                        border-radius: 12px;
                        border: none;
                        font-weight: 500;
                    }

                    .alert-danger {
                        background: linear-gradient(135deg, var(--danger), #f87171);
                        color: white;
                    }

                    .alert-success {
                        background: linear-gradient(135deg, var(--success), #34d399);
                        color: white;
                    }

                    .form-text {
                        color: var(--text-secondary);
                        font-size: 0.875rem;
                        margin-top: 4px;
                    }

                    .discount-info {
                        background: var(--bg-secondary);
                        border-radius: 8px;
                        padding: 16px;
                        margin-bottom: 24px;
                        border-left: 4px solid var(--primary-color);
                    }

                    .discount-info h5 {
                        color: var(--text-primary);
                        margin-bottom: 8px;
                        font-weight: 600;
                    }

                    .discount-info p {
                        margin: 0;
                        color: var(--text-secondary);
                        font-size: 0.875rem;
                    }
                </style>
            </head>

            <body>
                <!-- Sidebar -->
                <div class="sidebar" id="sidebar">
<!--                    <div class="sidebar-header">
                        <h3>
                            <div class="header-icon">
                                <i class="fas fa-cog"></i>
                            </div>
                            Bảng quản trị
                        </h3>
                    </div>-->
                    <nav class="sidebar-nav">
<!--                        <a href="manager-product">
                            <i class="fas fa-box"></i>
                            Quản lý sản phẩm
                        </a>-->
<!--                        <a href="manager-shop">
                            <i class="fas fa-store"></i>
                            Quản lý cửa hàng
                        </a>-->
                        <a href="discount-management" class="active">
                            <i class="fas fa-percentage"></i>
                            Quản lý khuyến mãi
<!--                        </a>
                        <a href="view-feedback">
                            <i class="fas fa-comments"></i>
                            Quản lý phản hồi
                        </a>-->
<!--                        <a href="admin-console">
                            <i class="fas fa-users-cog"></i>
                            Quản lý người dùng
                        </a>-->
                    </nav>
                </div>

                <!-- Main Content -->
                <div class="main-content" id="main-content">
                    <!-- Page Header -->
                    <div class="page-header fade-in">
                        <h2>
                            <div class="header-icon">
                                <i class="fas fa-edit"></i>
                            </div>
                            Sửa khuyến mãi
                        </h2>
                        <p class="text-muted mt-2 mb-0">Cập nhật thông tin chương trình giảm giá</p>
                    </div>

                    <!-- Alert Messages -->
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="fas fa-exclamation-triangle me-2"></i>
                            ${errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- Discount Info -->
                    <div class="discount-info">
                        <h5><i class="fas fa-info-circle me-2"></i>Thông tin hiện tại</h5>
                        <p><strong>ID:</strong> ${discount.discount_id} |
                            <strong>Trạng thái:</strong>
                            <span class="badge ${discount.is_active ? 'bg-success' : 'bg-secondary'}">
                                ${discount.is_active ? 'Đang hoạt động' : 'Đã tạm ngưng'}
                            </span> |
                            <strong>Ngày tạo:</strong>
                            <fmt:formatDate value="${discount.created_at}" pattern="dd/MM/yyyy HH:mm" />
                        </p>
                    </div>

                    <!-- Form Container -->
                    <div class="form-container fade-in">
                        <form action="edit-discount" method="POST" id="discountForm">
                            <input type="hidden" name="discountId" value="${discount.discount_id}">

                            <!-- Basic Information -->
                            <div class="form-section">
                                <div class="section-header">
                                    <div class="section-icon">
                                        <i class="fas fa-info-circle"></i>
                                    </div>
                                    <h4>Thông tin cơ bản</h4>
                                </div>

                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label for="name" class="form-label required">
                                            <i class="fas fa-tag"></i> Tên khuyến mãi
                                        </label>
                                        <input type="text" class="form-control" id="name" name="name"
                                            value="${discount.name}" required
                                            placeholder="VD: Giảm giá mùa hè, Black Friday...">
                                        <div class="form-text">Tên mô tả cho chương trình khuyến mãi</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="discountType" class="form-label required">
                                            <i class="fas fa-percentage"></i> Loại giảm giá
                                        </label>
                                        <select class="form-select" id="discountType" name="discountType" required>
                                            <option value="">Chọn loại giảm giá</option>
                                            <option value="percentage" ${discount.discount_type=='percentage'
                                                ? 'selected' : '' }>Phần trăm (%)</option>
                                            <option value="fixed_amount" ${discount.discount_type=='fixed_amount'
                                                ? 'selected' : '' }>Số tiền cố định (VNĐ)</option>
                                        </select>
                                        <div class="form-text">Chọn cách thức áp dụng giảm giá</div>
                                    </div>
                                </div>

                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label for="discountValue" class="form-label required">
                                            <i class="fas fa-dollar-sign"></i> Giá trị giảm giá
                                        </label>
                                        <input type="number" class="form-control" id="discountValue"
                                            name="discountValue" value="${discount.discount_value}" required step="0.01"
                                            min="0" placeholder="VD: 10 hoặc 50000">
                                        <div class="form-text">
                                            <span id="discountValueHelp">Nhập giá trị giảm giá</span>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="isActive" class="form-label">
                                            <i class="fas fa-toggle-on"></i> Trạng thái
                                        </label>
                                        <div class="form-check form-switch mt-2">
                                            <input class="form-check-input" type="checkbox" id="isActive"
                                                name="isActive" ${discount.is_active ? 'checked' : '' }>
                                            <label class="form-check-label" for="isActive">
                                                Kích hoạt
                                            </label>
                                        </div>
                                        <div class="form-text">Bật/tắt trạng thái hoạt động của khuyến mãi</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Time Settings -->
                            <div class="form-section">
                                <div class="section-header">
                                    <div class="section-icon">
                                        <i class="fas fa-calendar-alt"></i>
                                    </div>
                                    <h4>Thời gian hiệu lực</h4>
                                </div>

                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label for="startDate" class="form-label required">
                                            <i class="fas fa-play"></i> Ngày bắt đầu
                                        </label>
                                        <input type="datetime-local" class="form-control" id="startDate"
                                            name="startDate"
                                            value="<fmt:formatDate value='${discount.start_date}' pattern='yyyy-MM-dd\'T\'HH:mm'/>"
                                            required>
                                        <div class="form-text">Thời điểm bắt đầu áp dụng khuyến mãi</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="endDate" class="form-label required">
                                            <i class="fas fa-stop"></i> Ngày kết thúc
                                        </label>
                                        <input type="datetime-local" class="form-control" id="endDate" name="endDate"
                                            value="<fmt:formatDate value='${discount.end_date}' pattern='yyyy-MM-dd\'T\'HH:mm'/>"
                                            required>
                                        <div class="form-text">Thời điểm kết thúc khuyến mãi</div>
                                    </div>
                                </div>
                            </div>

                            <!-- Form Actions -->
                            <div class="form-section">
                                <div class="d-flex justify-content-between align-items-center">
                                    <a href="discount-management" class="btn btn-secondary">
                                        <i class="fas fa-arrow-left me-2"></i>Quay lại
                                    </a>
                                    <div>
                                        <button type="reset" class="btn btn-secondary me-2">
                                            <i class="fas fa-undo me-2"></i>Khôi phục
                                        </button>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Cập nhật
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    // Update discount value help text based on type
                    document.getElementById('discountType').addEventListener('change', function () {
                        const discountType = this.value;
                        const helpText = document.getElementById('discountValueHelp');
                        const discountValue = document.getElementById('discountValue');

                        if (discountType === 'percentage') {
                            helpText.textContent = 'Nhập phần trăm giảm giá (VD: 10 = 10%)';
                            discountValue.placeholder = 'VD: 10';
                            discountValue.max = '100';
                        } else if (discountType === 'fixed_amount') {
                            helpText.textContent = 'Nhập số tiền giảm giá (VNĐ)';
                            discountValue.placeholder = 'VD: 50000';
                            discountValue.removeAttribute('max');
                        } else {
                            helpText.textContent = 'Nhập giá trị giảm giá';
                            discountValue.placeholder = 'VD: 10 hoặc 50000';
                        }
                    });

                    // Initialize help text on page load
                    document.addEventListener('DOMContentLoaded', function () {
                        const discountType = document.getElementById('discountType').value;
                        const helpText = document.getElementById('discountValueHelp');
                        const discountValue = document.getElementById('discountValue');

                        if (discountType === 'percentage') {
                            helpText.textContent = 'Nhập phần trăm giảm giá (VD: 10 = 10%)';
                            discountValue.placeholder = 'VD: 10';
                            discountValue.max = '100';
                        } else if (discountType === 'fixed_amount') {
                            helpText.textContent = 'Nhập số tiền giảm giá (VNĐ)';
                            discountValue.placeholder = 'VD: 50000';
                        }
                    });

                    // Form validation
                    document.getElementById('discountForm').addEventListener('submit', function (e) {
                        const startDate = new Date(document.getElementById('startDate').value);
                        const endDate = new Date(document.getElementById('endDate').value);

                        if (endDate <= startDate) {
                            e.preventDefault();
                            alert('Ngày kết thúc phải sau ngày bắt đầu!');
                            return false;
                        }

                        const discountValue = parseFloat(document.getElementById('discountValue').value);
                        const discountType = document.getElementById('discountType').value;

                        if (discountType === 'percentage' && discountValue > 100) {
                            e.preventDefault();
                            alert('Phần trăm giảm giá không được vượt quá 100%!');
                            return false;
                        }
                    });
                </script>
            </body>

            </html>