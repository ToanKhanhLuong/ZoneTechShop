<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page contentType="text/html;charset=UTF-8" language="java" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Thêm Banner - ZoneTech Manager</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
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
            </style>
        </head>

        <body>
            <!-- Sidebar -->
            <div class="sidebar" id="sidebar">
                <div class="sidebar-header">
                    <h3>
                        <div class="header-icon">
                            <i class="fas fa-cog"></i>
                        </div>
                        Sale Manager
                    </h3>
                </div>
                <nav class="sidebar-nav">
                    <a href="discount-management">
                        <i class="fas fa-percentage"></i>
                        Quản Lí Discount
                    </a>
                    <a href="banner-management" class="active">
                        <i class="fas fa-comments"></i>
                        Quản lí Banner
                    </a>
                </nav>
            </div>
            <!-- Main Content -->
            <div class="main-content" id="main-content">
                <!-- Page Header -->
                <div class="page-header fade-in">
                    <h2>
                        <div class="header-icon">
                            <i class="fas fa-plus"></i>
                        </div>
                        Thêm Banner mới
                    </h2>
                    <p class="text-muted mt-2 mb-0">Tạo banner quảng cáo mới cho website</p>
                </div>
                <!-- Alert Messages -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        ${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <!-- Form Container -->
                <div class="form-container fade-in">
                    <form action="add-banner" method="post" enctype="multipart/form-data" id="bannerForm">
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
                                        <i class="fas fa-tag"></i> Tên banner
                                    </label>
                                    <input type="text" class="form-control" id="name" name="name" required
                                        placeholder="VD: Banner Sale, Banner Sự kiện...">
                                    <div class="form-text">Tên mô tả cho banner</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="image_file" class="form-label required">
                                        <i class="fas fa-image"></i> Ảnh banner
                                    </label>
                                    <div>
                                        <input type="radio" id="uploadOption" name="imageOption" value="upload" checked
                                            onchange="toggleImageInput()"> Tải ảnh lên
                                        <input type="radio" id="urlOption" name="imageOption" value="url"
                                            onchange="toggleImageInput()"> Dán link ảnh
                                    </div>
                                    <div id="uploadInput">
                                        <input type="file" class="form-control" id="image_file" name="image_file"
                                            accept="image/*" onchange="previewBannerImage(event)">
                                        <div class="form-text">Chọn ảnh từ máy tính</div>
                                        <img id="bannerPreview" src="#" alt="Xem trước ảnh"
                                            style="display:none;max-width:180px;max-height:90px;margin-top:10px;border-radius:8px;border:1px solid #e2e8f0;" />
                                    </div>
                                    <div id="urlInput" style="display:none;">
                                        <input type="text" class="form-control" id="image_url" name="image_url"
                                            placeholder="Dán link ảnh từ internet">
                                        <div class="form-text">Dán link ảnh từ internet (https://...)</div>
                                        <img id="bannerUrlPreview" src="#" alt="Xem trước ảnh"
                                            style="display:none;max-width:180px;max-height:90px;margin-top:10px;border-radius:8px;border:1px solid #e2e8f0;" />
                                    </div>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="description" class="form-label required">
                                        <i class="fas fa-link"></i> Mô tả
                                    </label>
                                    <textarea class="form-control" id="description" name="description" rows="5"
                                        placeholder="Nhập mô tả banner" required>${banner.description}</textarea>
                                    <div class="form-text">Mô tả cho banner</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="position" class="form-label required">
                                        <i class="fas fa-map-marker-alt"></i> Vị trí hiển thị (position)
                                    </label>
                                    <select class="form-select" id="position" name="position" required>
                                        <option value="1">1</option>
                                        <option value="2">2</option>
                                        <option value="3">3</option>
                                        <option value="4">4</option>
                                    </select>
                                    <div class="form-text">Chỉ chọn vị trí từ 1 đến 4 cho banner trên website</div>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="is_active" class="form-label">
                                        <i class="fas fa-toggle-on"></i> Trạng thái
                                    </label>
                                    <div class="form-check form-switch mt-2">
                                        <input class="form-check-input" type="checkbox" id="is_active" name="is_active"
                                            checked>
                                        <label class="form-check-label" for="is_active">
                                            Kích hoạt ngay
                                        </label>
                                    </div>
                                    <div class="form-text">Bật/tắt trạng thái hoạt động của banner</div>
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
                                    <label for="start_date" class="form-label required">
                                        <i class="fas fa-play"></i> Ngày bắt đầu
                                    </label>
                                    <input type="datetime-local" class="form-control" id="start_date" name="start_date"
                                        required>
                                    <div class="form-text">Thời điểm bắt đầu hiển thị banner</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="end_date" class="form-label required">
                                        <i class="fas fa-stop"></i> Ngày kết thúc
                                    </label>
                                    <input type="datetime-local" class="form-control" id="end_date" name="end_date"
                                        required>
                                    <div class="form-text">Thời điểm kết thúc hiển thị banner</div>
                                </div>
                            </div>
                        </div>
                        <!-- Form Actions -->
                        <div class="form-section">
                            <div class="d-flex justify-content-between align-items-center">
                                <a href="banner-management" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-2"></i>Quay lại
                                </a>
                                <div>
                                    <button type="reset" class="btn btn-secondary me-2">
                                        <i class="fas fa-undo me-2"></i>Làm mới
                                    </button>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save me-2"></i>Thêm banner
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
            <script>
                // Set default dates
                document.addEventListener('DOMContentLoaded', function () {
                    const now = new Date();
                    const startDate = document.getElementById('start_date');
                    const endDate = document.getElementById('end_date');
                    if (startDate && !startDate.value) {
                        startDate.value = now.toISOString().slice(0, 16);
                    }
                    if (endDate && !endDate.value) {
                        const tomorrow = new Date(now);
                        tomorrow.setDate(tomorrow.getDate() + 1);
                        endDate.value = tomorrow.toISOString().slice(0, 16);
                    }
                });
                // Validate ngày kết thúc phải sau ngày bắt đầu
                document.getElementById('bannerForm').addEventListener('submit', function (e) {
                    const startDate = new Date(document.getElementById('start_date').value);
                    const endDate = new Date(document.getElementById('end_date').value);
                    if (endDate <= startDate) {
                        e.preventDefault();
                        alert('Ngày kết thúc phải sau ngày bắt đầu!');
                        return false;
                    }
                });
                // Xem trước ảnh banner khi chọn file
                function previewBannerImage(event) {
                    const input = event.target;
                    const preview = document.getElementById('bannerPreview');
                    if (input.files && input.files[0]) {
                        const reader = new FileReader();
                        reader.onload = function (e) {
                            preview.src = e.target.result;
                            preview.style.display = 'block';
                        }
                        reader.readAsDataURL(input.files[0]);
                    } else {
                        preview.src = '#';
                        preview.style.display = 'none';
                    }
                }
                function toggleImageInput() {
                    if (document.getElementById('uploadOption').checked) {
                        document.getElementById('uploadInput').style.display = '';
                        document.getElementById('urlInput').style.display = 'none';
                    } else {
                        document.getElementById('uploadInput').style.display = 'none';
                        document.getElementById('urlInput').style.display = '';
                    }
                }
                // Xem trước ảnh từ link
                if (document.getElementById('image_url')) {
                    document.getElementById('image_url').addEventListener('input', function () {
                        var url = this.value;
                        var preview = document.getElementById('bannerUrlPreview');
                        if (url) {
                            preview.src = url;
                            preview.style.display = 'block';
                        } else {
                            preview.src = '#';
                            preview.style.display = 'none';
                        }
                    });
                }
            </script>
        </body>

        </html>