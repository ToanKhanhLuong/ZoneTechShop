<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Nhà cung cấp</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <link rel="stylesheet" href="css/style.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/managersupplier.css">

</head>
<body>
    <div class="container py-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-truck me-2"></i>Quản lý Nhà cung cấp</h2>
            <a href="manager-product" class="btn btn-back"><i class="fas fa-arrow-left me-1"></i> Trở về Quản lý sản phẩm</a>
        </div>
        <div class="main-container">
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
            <div class="content-card fade-in">
                <div class="card-header">
                    <h2 class="card-title">
                        <i class="fas fa-list me-2"></i>
                        Danh sách nhà cung cấp
                    </h2>
                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addSupplierModal">
                        <i class="fas fa-plus-circle"></i>
                        Thêm nhà cung cấp
                    </button>
                </div>
                <div class="table-container">
                    <c:choose>
                        <c:when test="${not empty suppliers}">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th style="width: 80px;">ID</th>
                                        <th>Tên nhà cung cấp</th>
                                        <th>ID Kho</th>
                                        <th>Số điện thoại</th>
                                        <th>Email</th>
                                        <th style="width: 200px;">Hành động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${suppliers}" var="supplier">
                                        <tr>
                                            <td>
                                                <span class="supplier-id">${supplier.supplierID}</span>
                                            </td>
                                            <td>
                                                <div class="supplier-name">${supplier.supplierName}</div>
                                            </td>
                                            <td>${supplier.warehouseId}</td>
                                            <td>${supplier.phone}</td>
                                            <td>${supplier.email}</td>
                                            <td>
                                                <div class="action-buttons">
                                                    <button class="btn btn-warning btn-sm" 
                                                            data-id="${supplier.supplierID}"
                                                            data-name="${supplier.supplierName}"
                                                            data-warehouse="${supplier.warehouseId}"
                                                            data-phone="${supplier.phone}"
                                                            data-email="${supplier.email}"
                                                            onclick="showEditModalFromButton(this)"
                                                            title="Chỉnh sửa nhà cung cấp">
                                                        <i class="fas fa-edit"></i>
                                                        Sửa
                                                    </button>
                                                    <form action="manager-supplier" method="post" class="d-inline" 
                                                          onsubmit="return confirmDelete('${supplier.supplierName}')">
                                                        <input type="hidden" name="action" value="delete"/>
                                                        <input type="hidden" name="id" value="${supplier.supplierID}"/>
                                                        <button type="submit" class="btn btn-danger btn-sm" 
                                                                title="Xóa nhà cung cấp">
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
                                <i class="fas fa-truck"></i>
                                <h3>Chưa có nhà cung cấp nào</h3>
                                <p>Hãy thêm nhà cung cấp đầu tiên để bắt đầu quản lý.</p>
                                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addSupplierModal">
                                    <i class="fas fa-plus-circle"></i>
                                    Thêm nhà cung cấp đầu tiên
                                </button>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
    <!-- Add Supplier Modal -->
    <div class="modal fade" id="addSupplierModal" tabindex="-1" aria-labelledby="addSupplierModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="manager-supplier" method="post" id="addSupplierForm">
                    <div class="modal-header">
                        <h5 class="modal-title" id="addSupplierModalLabel">
                            <i class="fas fa-plus-circle"></i>
                            Thêm nhà cung cấp mới
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="add"/>
                        <div class="mb-3">
                            <label for="addSupplierName" class="form-label">
                                <i class="fas fa-tag me-1"></i>
                                Tên nhà cung cấp <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="addSupplierName"
                                   name="name" 
                                   placeholder="Nhập tên nhà cung cấp..."
                                   required
                                   maxlength="100"/>
                        </div>
                        <div class="mb-3">
                            <label for="addSupplierWarehouse" class="form-label">
                                <i class="fas fa-warehouse me-1"></i>
                                ID Kho <span class="text-danger">*</span>
                            </label>
                            <input type="number" 
                                   class="form-control" 
                                   id="addSupplierWarehouse"
                                   name="warehouse_id" 
                                   placeholder="Nhập ID kho..."
                                   required/>
                        </div>
                        <div class="mb-3">
                            <label for="addSupplierPhone" class="form-label">
                                <i class="fas fa-phone me-1"></i>
                                Số điện thoại <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="addSupplierPhone"
                                   name="phone" 
                                   placeholder="Nhập số điện thoại..."
                                   required
                                   maxlength="20"
                                   pattern="0[0-9]{9,}" 
                                   title="Số điện thoại phải bắt đầu bằng 0 và chỉ gồm số"/>
<script>
document.addEventListener('DOMContentLoaded', function() {
    var phoneInput = document.getElementById('addSupplierPhone');
    if (phoneInput) {
        phoneInput.addEventListener('input', function() {
            var regex = /^0[0-9]{9,}$/;
            if (this.value && !regex.test(this.value)) {
                this.setCustomValidity('Số điện thoại phải bắt đầu bằng 0 và chỉ gồm số, tối thiểu 10 số');
            } else {
                this.setCustomValidity('');
            }
        });
    }
});
</script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    var phoneInput = document.getElementById('addSupplierPhone');
    if (phoneInput) {
        phoneInput.addEventListener('input', function() {
            var regex = /^[0-9]+$/;
            if (this.value && !regex.test(this.value)) {
                this.setCustomValidity('Chỉ nhập số điện thoại');
            } else {
                this.setCustomValidity('');
            }
        });
    }
});
</script>
                        </div>
                        <div class="mb-3">
                            <label for="addSupplierEmail" class="form-label">
                                <i class="fas fa-envelope me-1"></i>
                                Email <span class="text-danger">*</span>
                            </label>
                            <input type="email" 
                                   class="form-control" 
                                   id="addSupplierEmail"
                                   name="email" 
                                   placeholder="Nhập email..."
                                   required
                                   maxlength="100"/>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i>
                            Hủy
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i>
                            Thêm nhà cung cấp
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <!-- Edit Supplier Modal -->
    <div class="modal fade" id="editSupplierModal" tabindex="-1" aria-labelledby="editSupplierModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="manager-supplier" method="post" id="editSupplierForm">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editSupplierModalLabel">
                            <i class="fas fa-edit"></i>
                            Chỉnh sửa nhà cung cấp
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="action" value="edit"/>
                        <input type="hidden" name="id" id="editSupplierId"/>
                        <div class="mb-3">
                            <label for="editSupplierName" class="form-label">
                                <i class="fas fa-tag me-1"></i>
                                Tên nhà cung cấp <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="editSupplierName"
                                   name="name" 
                                   required
                                   maxlength="100"/>
                        </div>
                        <div class="mb-3">
                            <label for="editSupplierWarehouse" class="form-label">
                                <i class="fas fa-warehouse me-1"></i>
                                ID Kho <span class="text-danger">*</span>
                            </label>
                            <input type="number" 
                                   class="form-control" 
                                   id="editSupplierWarehouse"
                                   name="warehouse_id" 
                                   required/>
                        </div>
                        <div class="mb-3">
                            <label for="editSupplierPhone" class="form-label">
                                <i class="fas fa-phone me-1"></i>
                                Số điện thoại <span class="text-danger">*</span>
                            </label>
                            <input type="text" 
                                   class="form-control" 
                                   id="editSupplierPhone"
                                   name="phone" 
                                   required
                                   maxlength="20"
                                   pattern="0[0-9]{9,}" 
                                   title="Số điện thoại phải bắt đầu bằng 0 và chỉ gồm số"/>
<script>
document.addEventListener('DOMContentLoaded', function() {
    var phoneInput = document.getElementById('editSupplierPhone');
    if (phoneInput) {
        phoneInput.addEventListener('input', function() {
            var regex = /^0[0-9]{9,}$/;
            if (this.value && !regex.test(this.value)) {
                this.setCustomValidity('Số điện thoại phải bắt đầu bằng 0 và chỉ gồm số, tối thiểu 10 số');
            } else {
                this.setCustomValidity('');
            }
        });
    }
});
</script>
                        </div>
                        <div class="mb-3">
                            <label for="editSupplierEmail" class="form-label">
                                <i class="fas fa-envelope me-1"></i>
                                Email <span class="text-danger">*</span>
                            </label>
                            <input type="email" 
                                   class="form-control" 
                                   id="editSupplierEmail"
                                   name="email" 
                                   required
                                   maxlength="100"/>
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
            const warehouse = btn.getAttribute('data-warehouse');
            const phone = btn.getAttribute('data-phone');
            const email = btn.getAttribute('data-email');
            showEditModal(id, name, warehouse, phone, email);
        }
        function showEditModal(id, name, warehouse, phone, email) {
            document.getElementById('editSupplierId').value = id;
            document.getElementById('editSupplierName').value = name;
            document.getElementById('editSupplierWarehouse').value = warehouse;
            document.getElementById('editSupplierPhone').value = phone;
            document.getElementById('editSupplierEmail').value = email;
            const editModal = new bootstrap.Modal(document.getElementById('editSupplierModal'));
            editModal.show();
        }
        // Enhanced delete confirmation
        function confirmDelete(supplierName) {
            return confirm(`Bạn có chắc chắn muốn xóa nhà cung cấp "${supplierName}"?\n\nHành động này không thể hoàn tác.`);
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
                    if (form && form.id === 'addSupplierForm') {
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