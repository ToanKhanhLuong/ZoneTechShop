<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Thương hiệu</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <link rel="stylesheet" href="css/style.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/managerbrand.css">

</head>
<body>
    <div class="container py-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-building me-2"></i>Quản lý Thương hiệu</h2>
            <a href="manager-product" class="btn btn-back"><i class="fas fa-arrow-left me-1"></i> Trở về Quản lý sản phẩm</a>
        </div>

        <div class="main-container">
            <!-- Page Header -->
           

            <!-- Success/Error Messages -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    <strong>Thành công!</strong> ${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("successMessage"); %>
            </c:if>

            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <strong>Lỗi!</strong> ${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("errorMessage"); %>
            </c:if>

            <!-- Main Content Card -->
            <div class="content-card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-list me-2"></i>
                        Danh sách thương hiệu
                    </h2>
                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addBrandModal">
                        <i class="fas fa-plus-circle"></i>
                        Thêm thương hiệu
                    </button>
                </div>

                <div class="table-container">
                    <c:choose>
                        <c:when test="${not empty brands}">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th style="width: 80px;">ID</th>
                                        <th>Tên thương hiệu</th>
                                        <th>Mô tả</th>
                                        <th style="width: 200px;">Hành động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${brands}" var="brand">
                                        <tr>
                                            <td>
                                                <span class="brand-id">${brand.brand_id}</span>
                                            </td>
                                            <td>
                                                <div class="brand-name">${brand.name}</div>
                                            </td>
                                            <td>
                                                <div class="brand-description" title="${brand.description}">
                                                    ${brand.description}
                                                </div>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <button class="btn btn-warning btn-sm" 
                                                            data-id="${brand.brand_id}"
                                                            data-name="${brand.name}"
                                                            data-desc="${brand.description}"
                                                            onclick="showEditModalFromButton(this)"
                                                            title="Chỉnh sửa thương hiệu">
                                                        <i class="fas fa-edit"></i>
                                                        Sửa
                                                    </button>
                                                    <form action="manager-brand" method="post" class="d-inline" 
                                                          onsubmit="return confirmDelete('${brand.name}')">
                                                        <input type="hidden" name="action" value="delete"/>
                                                        <input type="hidden" name="id" value="${brand.brand_id}"/>
                                                        <button type="submit" class="btn btn-danger btn-sm" 
                                                                title="Xóa thương hiệu">
                                                            <i class="fas fa-trash-alt"></i>
                                                            Xóa
                                                        </button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <i class="fas fa-building"></i>
                                <h3>Chưa có thương hiệu nào</h3>
                                <p>Hãy thêm thương hiệu đầu tiên để bắt đầu quản lý.</p>
                                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addBrandModal">
                                    <i class="fas fa-plus-circle"></i>
                                    Thêm thương hiệu đầu tiên
                                </button>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Brand Modal -->
    <div class="modal fade" id="addBrandModal" tabindex="-1" aria-labelledby="addBrandModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="manager-brand" method="post" id="addBrandForm">
                    <div class="modal-header">
                        <h5 class="modal-title" id="addBrandModalLabel">
                            <i class="fas fa-plus-circle"></i>
                            Thêm thương hiệu mới
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add"/>
                        <div class="mb-3">
                            <label for="addBrandName" class="form-label">
                                <i class="fas fa-tag me-1"></i>
                                Tên thương hiệu <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="addBrandName"
                                   name="name" 
                                   placeholder="Nhập tên thương hiệu..."
                                   required
                                   maxlength="100"/>
                        </div>
                        <div class="mb-3">
                            <label for="addBrandDesc" class="form-label">
                                <i class="fas fa-align-left me-1"></i>
                                Mô tả
                            </label>
                            <textarea class="form-control" 
                                      id="addBrandDesc"
                                      name="description" 
                                      rows="4"
                                      placeholder="Nhập mô tả về thương hiệu..."
                                      maxlength="500"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i>
                            Hủy
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i>
                            Thêm thương hiệu
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Edit Brand Modal -->
    <div class="modal fade" id="editBrandModal" tabindex="-1" aria-labelledby="editBrandModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="manager-brand" method="post" id="editBrandForm">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editBrandModalLabel">
                            <i class="fas fa-edit"></i>
                            Chỉnh sửa thương hiệu
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="edit"/>
                        <input type="hidden" name="id" id="editBrandId"/>
                        <div class="mb-3">
                            <label for="editBrandName" class="form-label">
                                <i class="fas fa-tag me-1"></i>
                                Tên thương hiệu <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="editBrandName"
                                   name="name" 
                                   required
                                   maxlength="100"/>
                        </div>
                        <div class="mb-3">
                            <label for="editBrandDesc" class="form-label">
                                <i class="fas fa-align-left me-1"></i>
                                Mô tả
                            </label>
                            <textarea class="form-control" 
                                      id="editBrandDesc"
                                      name="description" 
                                      rows="4"
                                      maxlength="500"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i>
                            Hủy
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i>
                            Lưu thay đổi
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show edit modal with data
        function showEditModalFromButton(btn) {
            const id = btn.getAttribute('data-id');
            const name = btn.getAttribute('data-name');
            const desc = btn.getAttribute('data-desc');
            showEditModal(id, name, desc);
        }

        function showEditModal(id, name, desc) {
            document.getElementById('editBrandId').value = id;
            document.getElementById('editBrandName').value = name;
            document.getElementById('editBrandDesc').value = desc;
            
            const editModal = new bootstrap.Modal(document.getElementById('editBrandModal'));
            editModal.show();
        }

        // Enhanced delete confirmation
        function confirmDelete(brandName) {
            return confirm(`Bạn có chắc chắn muốn xóa thương hiệu "${brandName}"?\n\nHành động này không thể hoàn tác.`);
        }

        // Form validation and loading states
        document.addEventListener('DOMContentLoaded', function() {
            const forms = document.querySelectorAll('form');
            
            forms.forEach(form => {
                form.addEventListener('submit', function(e) {
                    const submitBtn = form.querySelector('button[type="submit"]');
                    if (submitBtn) {
                        submitBtn.classList.add('loading');
                        submitBtn.disabled = true;
                        
                        // Re-enable after 3 seconds to prevent permanent disability
                        setTimeout(() => {
                            submitBtn.classList.remove('loading');
                            submitBtn.disabled = false;
                        }, 3000);
                    }
                });
            });

            // Auto-dismiss alerts after 5 seconds
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                setTimeout(() => {
                    const bsAlert = new bootstrap.Alert(alert);
                    bsAlert.close();
                }, 5000);
            });

            // Clear form when modal is hidden
            const modals = document.querySelectorAll('.modal');
            modals.forEach(modal => {
                modal.addEventListener('hidden.bs.modal', function() {
                    const form = modal.querySelector('form');
                    if (form && form.id === 'addBrandForm') {
                        form.reset();
                    }
                });
            });
        });

        // Add smooth scrolling for better UX
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
    </script>
</body>
</html>