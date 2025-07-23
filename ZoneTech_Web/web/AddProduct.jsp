<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add New Product - Electronics Shop Manager</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/addproduct.css">
            </head>
    <body>
        <!-- Sidebar Menu -->
        <div class="sidebar" id="sidebar">
            <div class="sidebar-header">
                <h3>
                    <div class="header-icon">
                        <i class="fas fa-microchip"></i>
                    </div>
                    Quản lý sản phẩm
                </h3>
            </div>
            <nav class="sidebar-nav">
                <a href="add-product"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
                <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
                <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
                <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
                <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
                <a href="warehouse-management"><i class="fas fa-warehouse"></i> Quản lý kho</a>
                <a href="ManagerImportBillServlet"><i class="fas fa-file-invoice"></i> Nhập bill</a>
                <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
                <a href="inventory"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
                <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content" id="main-content">
            <div class="page-header fade-in">
                <div class="d-flex justify-content-between align-items-center">
                    <h2>
                        <div class="header-icon">
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        Thêm sản phẩm mới
                    </h2>
                    <a href="manager-product" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Quay lại danh sách
                    </a>
                </div>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
</div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>

            <!-- Form Container -->
            <div class="form-container fade-in">
                <form action="add-product" method="POST" enctype="multipart/form-data">
                    <!-- Bill Code Field -->
                    <div class="form-section">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="billCode" class="form-label required">
                                    <i class="fas fa-file-invoice"></i> Mã bill nhập kho
                                </label>
                                <input type="text" class="form-control" id="billCode" name="billCode" required placeholder="Nhập mã bill hoặc mã bill mới">
                            </div>
                        </div>
                    </div>
                    <!-- Basic Product Information -->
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
                                    <i class="fas fa-tag"></i> Tên sản phẩm
                                </label>
                                <input type="text" class="form-control" id="name" name="name" required>
                            </div>
                            <div class="col-md-6">
                                <label for="price" class="form-label required">
                                    <i class="fas fa-dollar-sign"></i> Giá gốc (VNĐ)
                                </label>
                                <input type="number" class="form-control" id="price" name="price" step="0.01" min="0" required>
                            </div>
                        </div>
                        <!-- Chọn kho -->
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="warehouseId" class="form-label required">
                                    <i class="fas fa-warehouse"></i> Chọn kho
                                </label>
                                <select class="form-select" id="warehouseId" name="warehouseId" required>
                                    <option value="">-- Chọn kho --</option>
                                    <c:forEach var="w" items="${warehouses}">
                                        <option value="${w.warehouseId}">${w.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="stock" class="form-label required">
                                    <i class="fas fa-boxes"></i> Số lượng tồn kho
                                </label>
                                <input type="number" class="form-control" id="stock" name="stock" min="0" required>
                            </div>
                            <div class="col-md-6">
                                <label for="warranty" class="form-label required">
                                    <i class="fas fa-shield-alt"></i> Bảo hành (tháng)
                                </label>
                                <input type="number" class="form-control" id="warranty" name="warrantyPeriod" min="0" required>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-4">
<label for="category" class="form-label required">
                                    <i class="fas fa-tags"></i> Danh mục
                                </label>
                                <select class="form-select" id="category" name="categoryId" required>
                                    <option value="">Chọn danh mục</option>
                                    <c:forEach items="${categories}" var="c">
                                        <option value="${c.category_id}">${c.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="brand" class="form-label required">
                                    <i class="fas fa-building"></i> Thương hiệu
                                </label>
                                <select class="form-select" id="brand" name="brandId" required>
                                    <option value="">Chọn thương hiệu</option>
                                    <c:forEach items="${brands}" var="b">
                                        <option value="${b.brand_id}">${b.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="supplier" class="form-label required">
                                    <i class="fas fa-truck"></i> Nhà cung cấp
                                </label>
                                <select class="form-select" id="supplier" name="supplierId" required>
                                    <option value="">Chọn nhà cung cấp</option>
                                    <c:forEach items="${suppliers}" var="s">
                                        <option value="${s.supplierID}">${s.supplierName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="manufactureDate" class="form-label required">
                                    <i class="fas fa-calendar"></i> Ngày sản xuất
                                </label>
                                <input type="date" class="form-control" id="manufactureDate" name="manufactureDate" required>
                            </div>
                            <div class="col-md-6">
                                <label for="origin" class="form-label required">
                                    <i class="fas fa-globe"></i> Xuất xứ
                                </label>
                                <input type="text" class="form-control" id="origin" name="origin" required>
</div>
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">
                                <i class="fas fa-align-left"></i> Mô tả sản phẩm
                            </label>
                            <textarea class="form-control" id="description" name="description" rows="4" placeholder="Nhập mô tả sản phẩm..."></textarea>
                        </div>
                    </div>

                    <!-- Product Images Section -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-images"></i>
                            </div>
                            <h4>Hình ảnh sản phẩm</h4>
                        </div>
                        
                        <div id="imageContainer">
                            <div class="image-row">
                                <div class="row">
                                    <div class="col-md-6">
                                        <label class="form-label required">
                                            <i class="fas fa-image"></i> Ảnh
                                        </label>
                                        <input type="file" class="form-control" name="images[]" accept="image/*" required>
                                    </div>
                                    <div class="col-md-5">
                                        <label class="form-label">
                                            <i class="fas fa-star"></i> Ảnh chính
                                        </label>
                                        <div class="form-check">
                                            <input class="form-check-input main-image" type="radio" name="mainImage" value="0" checked>
                                            <label class="form-check-label">Đặt làm ảnh chính</label>
                                        </div>
                                    </div>
                                    <div class="col-md-1 d-flex align-items-end">
                                        <button type="button" class="remove-btn" onclick="removeImage(this)">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-primary" onclick="addImage()">
                            <i class="fas fa-plus"></i> Thêm ảnh
                        </button>
                    </div>

                    <!-- Product Variants Section as Modal Trigger Button -->
<button type="button" class="btn btn-info mb-3" data-bs-toggle="modal" data-bs-target="#variantModal">
                        <i class="fas fa-cogs"></i> Biến thể sản phẩm
                    </button>
                    
                    <!-- Modal for Product Variants (moved inside form) -->
                    <div class="modal fade" id="variantModal" tabindex="-1" aria-labelledby="variantModalLabel" aria-hidden="true">
                      <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                          <div class="modal-header">
                            <h5 class="modal-title" id="variantModalLabel"><i class="fas fa-cogs"></i> Biến thể sản phẩm</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                          </div>
                          <div class="modal-body">
                            <!-- Template for spec rows -->
                            <div id="specRowsTemplate" style="display:none">
                                <c:forEach items="${specTypes}" var="stype" varStatus="loop">
                                    <div class="spec-row">
                                        <input type="hidden" name="specTypeIds[]" value="${stype.spec_type_id}">
                                        <input type="hidden" name="specVariantIndexes[]" value="__VARIANT_INDEX__" class="spec-variant-index">
                                        <span>${stype.display_name}</span>
                                        <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị">
                                        <input type="number" class="form-control" name="displayOrders[]" placeholder="Thứ tự" value="${loop.index + 1}" min="1" style="width:90px;">
                                    </div>
                                </c:forEach>
                            </div>
                            <div id="variantContainer">
                                <div class="variant-row">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <label class="form-label required">
                                                <i class="fas fa-list"></i> Thông số
                                            </label>
                                            <input type="text" class="form-control" name="specs[]" placeholder="VD: Màu đỏ, Size: M" required>
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label required">
                                                <i class="fas fa-dollar-sign"></i> Giá (VNĐ)
                                            </label>
<input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" required>
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label required">
                                                <i class="fas fa-boxes"></i> Số lượng
                                            </label>
                                            <input type="number" class="form-control" name="variantStocks[]" min="0" required>
                                        </div>
                                        <div class="col-md-2 d-flex align-items-end">
                                            <button type="button" class="remove-btn" onclick="removeVariant(this)">
                                                <i class="fas fa-times"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <!-- Product Specs for this variant -->
                                    <div class="specs-container">
                                        <h6>
                                            <i class="fas fa-wrench"></i>
                                            Thông số kỹ thuật
                                        </h6>
                                        <c:forEach items="${specTypes}" var="stype" varStatus="loop">
                                            <div class="spec-row">
                                                <input type="hidden" name="specTypeIds[]" value="${stype.spec_type_id}">
                                                <input type="hidden" name="specVariantIndexes[]" value="0" class="spec-variant-index">
                                                <span>${stype.display_name}</span>
                                                <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị">
                                                <input type="number" class="form-control" name="displayOrders[]" placeholder="Thứ tự" value="${loop.index + 1}" min="1" style="width:90px;">
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-primary mt-3" onclick="addVariant()">
                                <i class="fas fa-plus"></i> Thêm biến thể
                            </button>
                          </div>
                          <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                          </div>
                        </div>
                      </div>
                    </div>
<!-- Form Actions -->
                    <div class="form-actions">
                        <div class="d-flex gap-3">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Lưu sản phẩm
                            </button>
                            <button type="button" class="btn btn-outline-primary" onclick="resetForm()">
                                <i class="fas fa-undo"></i> Đặt lại
                            </button>
                        </div>
                        <a href="manager-product" class="btn btn-secondary">
                            <i class="fas fa-times"></i> Hủy
                        </a>
                    </div>
                </form>
            </div>
        </div>


        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        
        <script>
            let imageIndex = 1;
            let variantIndex = 1;

            // Initialize form
            document.addEventListener('DOMContentLoaded', function() {
                // Set default manufacture date to today
                const today = new Date().toISOString().split('T')[0];
                document.getElementById('manufactureDate').value = today;
                
                // Initialize tooltips
                var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
                var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
                    return new bootstrap.Tooltip(tooltipTriggerEl);
                });
            });

            // Add new image row
            function addImage() {
                const container = document.getElementById('imageContainer');
                const newImageRow = document.createElement('div');
                newImageRow.className = 'image-row fade-in';
                newImageRow.innerHTML = `
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label required">
                                <i class="fas fa-image"></i> Ảnh
                            </label>
                            <input type="file" class="form-control" name="images[]" accept="image/*" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">
                                <i class="fas fa-star"></i> Ảnh chính
                            </label>
                            <div class="form-check">
                                <input class="form-check-input main-image" type="radio" name="mainImage" value="${imageIndex}">
                                <label class="form-check-label">Đặt làm ảnh chính</label>
                            </div>
                        </div>
                        <div class="col-md-1 d-flex align-items-end">
<button type="button" class="remove-btn" onclick="removeImage(this)">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                `;
                container.appendChild(newImageRow);
                imageIndex++;
            }

            // Remove image row
            function removeImage(button) {
                const imageRow = button.closest('.image-row');
                const container = document.getElementById('imageContainer');
                
                // Don't allow removing the last image
                if (container.children.length <= 1) {
                    alert('At least one image is required');
                    return;
                }
                
                // Check if this was the main image
                const mainImageRadio = imageRow.querySelector('.main-image');
                const wasMainImage = mainImageRadio && mainImageRadio.checked;
                
                // Remove the row
                imageRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                setTimeout(() => {
                    imageRow.remove();
                    
                    // If we removed the main image, set the first remaining image as main
                    if (wasMainImage) {
                        const firstRadio = container.querySelector('.main-image');
                        if (firstRadio) {
                            firstRadio.checked = true;
                        }
                    }
                }, 300);
            }

            function addVariant() {
    const container = document.getElementById('variantContainer');
    const firstVariant = container.querySelector('.variant-row');

    if (!firstVariant) return;

    // Clone first variant
    const newVariantRow = firstVariant.cloneNode(true);
    newVariantRow.classList.add('fade-in');

    // Reset input values
    newVariantRow.querySelectorAll('input').forEach(input => {
        if (input.type === 'text' || input.type === 'number') {
            input.value = '';
        }
        if (input.classList.contains('spec-variant-index')) {
            input.value = variantIndex;
        }
    });

    container.appendChild(newVariantRow);
    variantIndex++;
}
            // Remove variant row
            function removeVariant(button) {
                const variantRow = button.closest('.variant-row');
                const container = document.getElementById('variantContainer');
                
                // Don't allow removing the last variant
                if (container.children.length <= 1) {
                    alert('At least one variant is required');
                    return;
                }
                
                // Remove the row with animation
                variantRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                setTimeout(() => {
variantRow.remove();
                }, 300);
            }

            // Reset form
            function resetForm() {
                if (confirm('Are you sure you want to reset the form? All data will be lost.')) {
                    document.querySelector('form').reset();
                    
                    // Reset to default state - one image and one variant
                    const imageContainer = document.getElementById('imageContainer');
                    const variantContainer = document.getElementById('variantContainer');
                    
                    // Clear extra images
                    while (imageContainer.children.length > 1) {
                        imageContainer.removeChild(imageContainer.lastChild);
                    }
                    
                    // Clear extra variants
                    while (variantContainer.children.length > 1) {
                        variantContainer.removeChild(variantContainer.lastChild);
                    }
                    
                    // Reset counters
                    imageIndex = 1;
                    variantIndex = 1;
                    
                    // Set default manufacture date
                    const today = new Date().toISOString().split('T')[0];
                    document.getElementById('manufactureDate').value = today;
                    
                    // Ensure first image is marked as main
                    const firstMainImage = document.querySelector('.main-image');
                    if (firstMainImage) {
                        firstMainImage.checked = true;
                    }
                }
            }

            // Form validation
            document.querySelector('form').addEventListener('submit', function(e) {
                // Check if at least one main image is selected
                const mainImageChecked = document.querySelector('input[name="mainImage"]:checked');
                if (!mainImageChecked) {
                    e.preventDefault();
                    alert('Please select a main image');
                    return false;
                }
                
                // Validate all required fields
                const requiredFields = document.querySelectorAll('[required]');
                let isValid = true;
                
                requiredFields.forEach(field => {
                    if (!field.value.trim()) {
                        field.classList.add('is-invalid');
                        isValid = false;
                    } else {
                        field.classList.remove('is-invalid');
                    }
                });
                
                if (!isValid) {
                    e.preventDefault();
                    alert('Please fill in all required fields');
                    return false;
                }
                
                // Show loading state
const submitBtn = document.querySelector('button[type="submit"]');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
                submitBtn.disabled = true;
            });

            // Auto-resize textareas
            document.querySelectorAll('textarea').forEach(textarea => {
                textarea.addEventListener('input', function() {
                    this.style.height = 'auto';
                    this.style.height = (this.scrollHeight) + 'px';
                });
            });

            // Price and stock validation
            document.addEventListener('input', function(e) {
                if (e.target.type === 'number') {
                    if (e.target.name.includes('Price') && parseFloat(e.target.value) < 0) {
                        e.target.value = 0;
                    }
                    if (e.target.name.includes('Stock') && parseInt(e.target.value) < 0) {
                        e.target.value = 0;
                    }
                }
            });

            // Sidebar toggle for mobile
            function toggleSidebar() {
                const sidebar = document.getElementById('sidebar');
                const mainContent = document.getElementById('main-content');
                sidebar.classList.toggle('collapsed');
                mainContent.classList.toggle('expanded');
            }

            // Add fade-out animation CSS
            const style = document.createElement('style');
            style.textContent = `
                @keyframes fadeOut {
                    from {
                        opacity: 1;
                        transform: translateY(0);
                    }
                    to {
                        opacity: 0;
                        transform: translateY(-20px);
                    }
                }
                
                .is-invalid {
                    border-color: var(--danger) !important;
                    box-shadow: 0 0 0 0.2rem rgba(239, 68, 68, 0.25) !important;
                }
            `;
            document.head.appendChild(style);
        </script>
    </body>
</html>