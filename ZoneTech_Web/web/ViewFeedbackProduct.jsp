<%-- 
    Document   : ViewFeedbackProduct
    Created on : Jun 16, 2025, 9:38:47 PM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Quản Lý Feedback</title>
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <link rel="stylesheet" href="css/viewfeedbackproduct.css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css"/>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <style>
            .filter-section {
                background: #f8f9fa;
                border-radius: 8px;
                padding: 20px;
                margin-bottom: 25px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            }
            
            .filter-section .form-select {
                border: 1px solid #dee2e6;
                border-radius: 6px;
                padding: 8px 12px;
                font-size: 14px;
                transition: all 0.3s ease;
            }
            
            .filter-section .form-select:hover {
                border-color: #80bdff;
                box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
            }
            
            .filter-section label {
                font-weight: 500;
                color: #495057;
                margin-right: 10px;
            }
            
            .total-feedback {
                background: #007bff;
                color: white;
                padding: 8px 16px;
                border-radius: 20px;
                font-weight: 500;
                box-shadow: 0 2px 4px rgba(0,123,255,0.2);
            }
            
            .total-feedback .badge {
                background: white;
                color: #007bff;
                font-size: 16px;
                padding: 5px 10px;
                margin-left: 8px;
            }
            
            .table {
                border-radius: 8px;
                overflow: hidden;
                box-shadow: 0 0 10px rgba(0,0,0,0.05);
            }
            
            .table thead th {
                background: #f8f9fa;
                border-bottom: 2px solid #dee2e6;
                font-weight: 600;
                color: #495057;
            }
            
            .table tbody tr:hover {
                background-color: #f8f9fa;
            }
            
            .btn-sm {
                padding: 5px 10px;
                font-size: 13px;
                border-radius: 4px;
                margin: 0 2px;
            }
            
            .btn-success {
                background: #28a745;
                border-color: #28a745;
            }
            
            .btn-danger {
                background: #dc3545;
                border-color: #dc3545;
            }
            
            .btn:hover {
                transform: translateY(-1px);
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }

            .feedback-image-container {
                width: 80px;
                height: 80px;
                border-radius: 8px;
                overflow: hidden;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                transition: transform 0.2s ease;
            }
            
            .feedback-image-container:hover {
                transform: scale(1.05);
                box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            }
            
            .feedback-image {
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.3s ease;
            }
            
            .feedback-image:hover {
                transform: scale(1.1);
            }
            
            #imagePreviewModal .modal-content {
                background-color: rgba(0,0,0,0.9);
                border: none;
            }
            
            #imagePreviewModal .modal-header {
                border-bottom: none;
                padding: 1rem;
            }
            
            #imagePreviewModal .modal-title {
                color: white;
                font-weight: 500;
            }
            
            #imagePreviewModal .btn-close {
                filter: invert(1) grayscale(100%) brightness(200%);
            }
            
            #previewImage {
                max-width: 100%;
                max-height: 80vh;
                object-fit: contain;
                border-radius: 4px;
            }
            
            .modal-backdrop.show {
                opacity: 0.8;
            }

            .filter-group {
                margin-bottom: 1rem;
            }

            .filter-group label {
                font-weight: 500;
                color: #495057;
                margin-bottom: 0.5rem;
            }

            .filter-group .form-select {
                width: 100%;
                border: 1px solid #dee2e6;
                border-radius: 6px;
                padding: 8px 12px;
                font-size: 14px;
                transition: all 0.3s ease;
            }

            .filter-group .form-select:hover {
                border-color: #80bdff;
                box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
            }

            .statistic-box {
                display: flex;
                justify-content: center;
                align-items: center;
                gap: 24px;
                margin-bottom: 18px;
                flex-wrap: wrap;
            }
            .statistic-item {
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.07);
                padding: 18px 28px;
                min-width: 220px;
                display: flex;
                align-items: center;
                gap: 12px;
                font-size: 1.08rem;
                font-weight: 500;
                margin: 6px 0;
            }
            .statistic-item .stat-icon {
                font-size: 2rem;
                margin-right: 10px;
            }
            .statistic-item .badge {
                font-size: 1.1rem;
                padding: 6px 14px;
                border-radius: 20px;
            }
            .statistic-item .badge-success {
                background: #28a745;
                color: #fff;
            }
            .statistic-item .badge-danger {
                background: #dc3545;
                color: #fff;
            }
            .statistic-item .badge-primary {
                background: #007bff;
                color: #fff;
            }
        </style>
    </head>
    <body>
        
        <div class="container mt-5 feedback-product-container">
            <h1 class="page-title">Quản Lý Feedback Sản Phẩm</h1>
            
            <!-- Feedback sản phẩm -->
            <div class="card mb-5 feedback-product-card">
                <div class="card-header">
                    <i class="fa fa-comments-o"></i> Feedback sản phẩm
                </div>
                <div class="card-body">
                    <!-- Thêm phần lọc và thống kê -->
                    <div class="filter-section">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <h5 class="mb-0">Bộ lọc</h5>
                                    <button class="btn btn-outline-secondary btn-sm" id="clearFilters">
                                        <i class="fas fa-times"></i> Xóa bộ lọc
                                    </button>
                                </div>
                                <div class="row mb-3">
                                    <div class="col-md-4">
                                        <div class="filter-group">
                                            <label class="form-label">Lọc theo ID sản phẩm:</label>
                                            <select class="form-select" id="productIdFilter">
                                                <option value="">Tất cả sản phẩm</option>
                                                <c:forEach var="pid" items="${uniqueProductIds}">
                                                    <option value="${pid}">${productNameMap[pid]}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="filter-group">
                                            <label class="form-label">Lọc theo đánh giá:</label>
                                            <select class="form-select" id="ratingFilter">
                                                <option value="0">Tất cả đánh giá</option>
                                                <option value="5">5 sao</option>
                                                <option value="4">4 sao</option>
                                                <option value="3">3 sao</option>
                                                <option value="2">2 sao</option>
                                                <option value="1">1 sao</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="filter-group">
                                            <label class="form-label">Lọc theo hình ảnh:</label>
                                            <select class="form-select" id="imageFilter">
                                                <option value="all">Tất cả</option>
                                                <option value="with">Có hình ảnh</option>
                                                <option value="without">Không có hình ảnh</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <div class="statistic-box">
                                    <div class="statistic-item">
                                        <span class="stat-icon"><i class="fa fa-comments-o text-primary"></i></span>
                                        Tổng số đánh giá: <span id="totalFeedback" class="badge badge-primary">0</span>
                                    </div>
                                    <c:if test="${not empty highestAvgProductName}">
                                        <div class="statistic-item">
                                            <span class="stat-icon"><i class="fa fa-arrow-up text-success"></i></span>
                                            SP Đánh giá cao nhất: <span class="badge badge-success">${highestAvgProductName} (${highestAvgRating}★)</span>
                                        </div>
                                    </c:if>
                                    <c:if test="${not empty lowestAvgProductName}">
                                        <div class="statistic-item">
                                            <span class="stat-icon"><i class="fa fa-arrow-down text-danger"></i></span>
                                            SP Đánh giá thấp nhất: <span class="badge badge-danger">${lowestAvgProductName} (${lowestAvgRating}★)</span>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                    <table class="table feedback-product-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Sản phẩm</th>
                                <th>Người dùng</th>
                                <th>Đánh giá</th>
                                <th>Bình luận</th>
                                <th>Hình ảnh</th>
                                <th>Thời gian</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="feedbackProduct" items="${feedbackList}">
                                <tr data-rating="${feedbackProduct.rating}">
                                    <td><span class="product-info">#${feedbackProduct.id}</span></td>
                                    <td><span class="product-info">${productNameMap[feedbackProduct.product_id]}</span></td>
                                    <td><span class="user-info">${feedbackProduct.user_id}</span></td>
                                    <td>
                                        <div class="rating-stars">
                                            <c:forEach var="i" begin="1" end="5">
                                                <i class="fa fa-star${i <= feedbackProduct.rating ? '' : '-o'}"></i>
                                            </c:forEach>
                                        </div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty feedbackProduct.comment}">
                                                <span title="${feedbackProduct.comment}">${feedbackProduct.comment.length() > 30 ? feedbackProduct.comment.substring(0, 30).concat('...') : feedbackProduct.comment}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Không có bình luận</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${not empty feedbackProduct.image_url}">
                                            <div class="feedback-image-container">
                                                <img src="${feedbackProduct.image_url}" 
                                                     alt="Feedback image" 
                                                     class="feedback-image" 
                                                     onclick="showImagePreview(this.src)"
                                                     data-bs-toggle="modal" 
                                                     data-bs-target="#imagePreviewModal"
                                                     onerror="this.onerror=null; this.src='images/no-image.png';"/>
                                            </div>
                                        </c:if>
                                    </td>
                                    <td><fmt:formatDate value="${feedbackProduct.created_at}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>
                                        <button class="action-btn delete-btn delete-product-feedback" data-id="${feedbackProduct.id}">
                                            <i class="fa fa-trash"></i> Xóa
                                        </button>
                                        <c:choose>
                                            <c:when test="${fn:containsIgnoreCase(feedbackProduct.status, 'ẩn')}">
                                                <button class="action-btn btn-success show-product-feedback" data-id="${feedbackProduct.id}">
                                                    <i class="fa fa-eye"></i> Hiển thị
                                                </button>
                                                <span class="badge badge-secondary">${feedbackProduct.status}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="action-btn btn-warning hide-product-feedback" data-id="${feedbackProduct.id}">
                                                    <i class="fa fa-eye-slash"></i> Ẩn
                                                </button>
                                                <span class="badge badge-success">${feedbackProduct.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty feedbackList}">
                                <tr>
                                    <td colspan="8">
                                        <div class="empty-state">
                                            <i class="fa fa-comments-o"></i>
                                            <h4>Chưa có feedback sản phẩm nào</h4>
                                            <p>Hãy chờ người dùng gửi feedback để xem tại đây.</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <!-- Image Preview Modal -->
        <div class="modal fade" id="imagePreviewModal" tabindex="-1" aria-labelledby="imagePreviewModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="imagePreviewModalLabel">Xem ảnh</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img id="previewImage" src="" alt="Preview" style="max-width:100%;max-height:80vh;">
                    </div>
                </div>
            </div>
        </div>
        <script>
        $(document).ready(function() {
            $('.delete-product-feedback').click(function() {
                if (!confirm('Bạn có chắc chắn muốn xóa feedback này?')) return;
                var id = $(this).data('id');
                var $row = $(this).closest('tr');
                $.ajax({
                    url: 'FeedbackProduct?serviceProduct=delete',
                    type: 'POST',
                    data: { id: id },
                    success: function(res) {
                        if (res.success) {
                            $row.remove();
                        } else {
                            alert('Xóa feedback thất bại!');
                        }
                    },
                    error: function() {
                        alert('Có lỗi xảy ra khi xóa feedback!');
                    }
                });
            });

            $('.approve-product-feedback').click(function() {
                if (!confirm('Bạn có chắc chắn muốn duyệt feedback này?')) return;
                var id = $(this).data('id');
                var $row = $(this).closest('tr');
                var $button = $(this);
                $.ajax({
                    url: 'FeedbackProduct?serviceProduct=approve',
                    type: 'POST',
                    data: { id: id },
                    success: function(res) {
                        if (res.success) {
                            $row.find('td:eq(7)').text('Đã duy?t');
                            $button.prop('disabled', true)
                                   .removeClass('btn-success')
                                   .addClass('btn-secondary')
                                   .html('<i class="fas fa-check"></i> Đã duy?t');
                        } else {
                            alert('Duyệt feedback thất bại!');
                        }
                    },
                    error: function() {
                        alert('Có lỗi xảy ra khi duyệt feedback!');
                    }
                });
            });

            // Hàm cập nhật số lượng feedback
            function updateFeedbackCount() {
                const visibleRows = $('tbody tr:visible').length;
                $('#totalFeedback').text(visibleRows);
            }

            // Hàm lọc feedback
            function filterFeedback() {
                const selectedRating = $('#ratingFilter').val();
                const selectedProductName = $('#productIdFilter option:selected').text();
                const imageFilter = $('#imageFilter').val();
                
                $('tbody tr').each(function() {
                    const row = $(this);
                    const rating = row.data('rating');
                    const productNameValue = row.find('td:eq(1)').text();
                    const hasImage = row.find('td:eq(5) img').length > 0;
                    
                    let showByRating = selectedRating === '0' || rating == selectedRating;
                    let showByProduct = !selectedProductName || selectedProductName === 'Tất cả sản phẩm' || productNameValue === selectedProductName;
                    let showByImage = imageFilter === 'all' || 
                                    (imageFilter === 'with' && hasImage) || 
                                    (imageFilter === 'without' && !hasImage);
                    
                    row.toggle(showByRating && showByProduct && showByImage);
                });
                
                updateFeedbackCount();
            }

            // Xử lý sự kiện thay đổi bộ lọc
            $('#ratingFilter, #productIdFilter, #imageFilter').on('change', function() {
                filterFeedback();
            });

            // Xử lý sự kiện xóa bộ lọc
            $('#clearFilters').click(function() {
                $('#ratingFilter').val('0');
                $('#productIdFilter').val('');
                $('#imageFilter').val('all');
                filterFeedback();
            });

            // Khởi tạo số lượng feedback
            updateFeedbackCount();

            // Ẩn feedback
            $(document).on('click', '.hide-product-feedback', function() {
                if (!confirm('Bạn có chắc chắn muốn ẩn feedback này?')) return;
                var id = $(this).data('id');
                var $row = $(this).closest('tr');
                $.ajax({
                    url: 'FeedbackProduct?serviceProduct=hide',
                    type: 'POST',
                    data: { id: id },
                    success: function(res) {
                        if (res.success) {
                            // Reload page or update row status
                            location.reload();
                        } else {
                            alert('Ẩn feedback thất bại!');
                        }
                    },
                    error: function() {
                        alert('Có lỗi xảy ra khi ẩn feedback!');
                    }
                });
            });
            // Hiển thị lại feedback
            $(document).on('click', '.show-product-feedback', function() {
                if (!confirm('Bạn có chắc chắn muốn hiển thị lại feedback này?')) return;
                var id = $(this).data('id');
                var $row = $(this).closest('tr');
                $.ajax({
                    url: 'FeedbackProduct?serviceProduct=show',
                    type: 'POST',
                    data: { id: id },
                    success: function(res) {
                        if (res.success) {
                            // Reload page or update row status
                            location.reload();
                        } else {
                            alert('Hiển thị feedback thất bại!');
                        }
                    },
                    error: function() {
                        alert('Có lỗi xảy ra khi hiển thị feedback!');
                    }
                });
            });
        });

        function showImagePreview(src) {
            const previewImg = document.getElementById('previewImage');
            previewImg.src = src;
            previewImg.onerror = function() {
                this.onerror = null;
                this.src = 'images/no-image.png';
            };
        }
        </script>
    </body>
</html>
