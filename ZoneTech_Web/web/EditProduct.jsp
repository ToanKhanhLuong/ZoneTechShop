<%-- 
    Document   : EditProduct
    Created on : Jun 29, 2025, 3:03:28 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Edit Product - Electronics Shop Manager</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="css/editproduct.css">

    </head>
    <body>
        <!-- Sidebar -->
        <div class="sidebar" id="sidebar">
            <div class="sidebar-header">
                <h3>
                    <div class="header-icon">
                        <i class="fas fa-cog"></i>
                    </div>
                    Bảng quản trị
                </h3>
            </div>
            <nav class="sidebar-nav">
                <a href="manager-product" class="active">
                    <i class="fas fa-box"></i>
                    Quản lý sản phẩm
                </a>


                <a href="manager-product">
                    <i class="fas fa-users-cog"></i>
                    Trở về
                </a>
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
                    Chỉnh sửa sản phẩm
                </h2>
                <p class="text-muted mt-2 mb-0">Cập nhật thông tin, hình ảnh và biến thể sản phẩm</p>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <c:remove var="successMessage" scope="session" />
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <c:remove var="errorMessage" scope="session" />
            </c:if>

            <!-- Form Container -->
            <div class="form-container fade-in">
                <form action="edit-product" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="productId" value="${product.product_id}">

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
                                <input type="text" class="form-control" id="name" name="name" value="${product.name}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="price" class="form-label required">
                                    <i class="fas fa-dollar-sign"></i> Giá gốc (VNĐ)
                                </label>
                                <input type="text" class="form-control" id="price" name="price" value="${product.price}" required oninput="formatNumberInput(this)">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="stock" class="form-label required">
                                    <i class="fas fa-boxes"></i> Số lượng tồn kho
                                </label>
                                <input type="number" class="form-control" id="stock" name="stock" min="0" value="${product.stock}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="warranty" class="form-label required">
                                    <i class="fas fa-shield-alt"></i> Bảo hành (tháng)
                                </label>
                                <input type="number" class="form-control" id="warranty" name="warrantyPeriod" min="0" value="${product.warranty_period}" required>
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
                                        <option value="${c.category_id}" ${product.category_id == c.category_id ? 'selected' : ''}>${c.name}</option>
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
                                        <option value="${b.brand_id}" ${product.brand_id == b.brand_id ? 'selected' : ''}>${b.name}</option>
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
                                        <option value="${s.supplierID}" ${product.supplier_id == s.supplierID ? 'selected' : ''}>${s.supplierName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="manufactureDate" class="form-label required">
                                    <i class="fas fa-calendar"></i> Ngày sản xuất
                                </label>
                                <input type="date" class="form-control" id="manufactureDate" name="manufactureDate" value="${product.manufacture_date}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="origin" class="form-label required">
                                    <i class="fas fa-globe"></i> Xuất xứ
                                </label>
                                <input type="text" class="form-control" id="origin" name="origin" value="${product.origin}" required pattern="[\p{L} ]+" title="Chỉ nhập chữ cái (có thể có dấu)">
                            </div>
                            <script>
                                document.addEventListener('DOMContentLoaded', function () {
                                    var originInput = document.getElementById('origin');
                                    if (originInput) {
                                        originInput.addEventListener('input', function () {
                                            var regex = /^[\p{L} ]+$/u;
                                            if (this.value && !regex.test(this.value)) {
                                                this.setCustomValidity('Chỉ nhập chữ cái, có thể có dấu tiếng Việt');
                                            } else {
                                                this.setCustomValidity('');
                                            }
                                        });
                                    }
                                });
                            </script>
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">
                                <i class="fas fa-align-left"></i> Mô tả sản phẩm
                            </label>
                            <textarea class="form-control" id="description" name="description" rows="4" placeholder="Nhập mô tả sản phẩm...">${product.description}</textarea>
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

                        <!-- Existing Images -->
                        <c:if test="${not empty product.images}">
                            <h6 class="mb-3">
                                <i class="fas fa-image"></i>
                                Ảnh hiện tại
                            </h6>
                            <c:forEach items="${product.images}" var="image" varStatus="status">
                                <div class="existing-image-container row align-items-center mb-2">
                                    <div class="col-md-3">
                                        <img src="${image.image_url}" alt="Product Image" class="existing-image" style="max-width:100px; max-height:100px; border-radius:8px; border:1px solid #eee;">
                                    </div>
                                    <div class="col-md-5">
                                        <input type="hidden" name="existingImageIds[]" value="${image.image_id}">
                                        <input type="hidden" name="removeExistingImageIds[]" value="" class="remove-existing-image-flag">
                                        <div class="form-check">
                                            <input class="form-check-input main-image" type="radio" name="mainImage" value="${status.index}" ${image.is_main ? 'checked' : ''}>
                                            <label class="form-check-label">Đặt làm ảnh chính</label>
                                        </div>
                                    </div>
                                    <div class="col-md-4 d-flex align-items-center">
                                        <button type="button" class="btn btn-danger btn-sm ms-2" onclick="removeExistingImage(this)">
                                            <i class="fas fa-trash-alt"></i> Xóa ảnh này
                                        </button>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:if>

                        <!-- New Images -->
                        <div id="imageContainer">
                            <div class="image-row">
                                <div class="row">
                                    <div class="col-md-6">
                                        <label class="form-label">
                                            <i class="fas fa-image"></i> Ảnh mới (không bắt buộc)
                                        </label>
                                        <input type="file" class="form-control" name="images[]" accept="image/*">
                                    </div>
                                    <div class="col-md-5">
                                        <label class="form-label">
                                            <i class="fas fa-star"></i> Ảnh chính
                                        </label>
                                        <div class="form-check">
                                            <input class="form-check-input main-image" type="radio" name="mainImage" value="new_0">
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
                                    <div id="variantContainer">
                                        <c:forEach items="${product.variants}" var="variant" varStatus="variantStatus">
                                            <div class="variant-row">
                                                <input type="hidden" name="variantIds[]" value="${variant.variantId}">
                                                <div class="row">
                                                    <div class="col-md-4">
                                                        <label class="form-label required">
                                                            <i class="fas fa-list"></i> Thông số
                                                        </label>
                                                        <input type="text" class="form-control" name="specs[]" value="${variant.spec}" required>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <label class="form-label required">
                                                            <i class="fas fa-dollar-sign"></i> Giá (VNĐ)
                                                        </label>
                                                        <input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" value="${variant.price}" required>
                                                    </div>
                                                    <div class="col-md-3">
                                                        <label class="form-label required">
                                                            <i class="fas fa-boxes"></i> Số lượng
                                                        </label>
                                                        <input type="number" class="form-control" name="variantStocks[]" min="0" value="${variant.stock}" required>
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
                                                            <input type="hidden" name="specVariantIndexes[]" value="${variantStatus.index}" class="spec-variant-index">
                                                            <span>${stype.display_name}</span>
                                                            <c:set var="foundValue" value=""/>
                                                            <c:forEach items="${variant.specs}" var="s">
                                                                <c:if test="${s.specTypeId == stype.spec_type_id}">
                                                                    <c:set var="foundValue" value="${s.specValue}"/>
                                                                </c:if>
                                                            </c:forEach>
                                                            <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị"
                                                                   value="${foundValue}">
                                                            <c:set var="foundOrder" value=""/>
                                                            <c:forEach items="${variant.specs}" var="s">
                                                                <c:if test="${s.specTypeId == stype.spec_type_id}">
                                                                    <c:set var="foundOrder" value="${s.displayOrder}"/>
                                                                </c:if>
                                                            </c:forEach>
                                                            <input type="number" class="form-control" name="displayOrders[]" placeholder="Thứ tự"
                                                                   value="${empty foundOrder ? loop.index + 1 : foundOrder}" min="1" style="width:90px;">
                                                        </div>
                                                    </c:forEach>
                                                </div>
                                            </div>
                                        </c:forEach>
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
                                <i class="fas fa-save"></i> Cập nhật sản phẩm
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
                                let variantIndex = 0;

// Hàm thêm ảnh mới vào form
                                function addImage() {
                                    const container = document.getElementById('imageContainer');
                                    const newImageRow = document.createElement('div');
                                    newImageRow.className = 'image-row fade-in';

                                    newImageRow.innerHTML = `
        <div class="row">
            <div class="col-md-6">
                <label class="form-label">
                    <i class="fas fa-image"></i> Ảnh mới (không bắt buộc)
                </label>
                <input type="file" class="form-control" name="images[]" accept="image/*">
            </div>
            <div class="col-md-5">
                <label class="form-label">
                    <i class="fas fa-star"></i> Ảnh chính
                </label>
                <div class="form-check">
                    <input class="form-check-input main-image" type="radio" name="mainImage" value="new_${imageIndex}">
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

// Hàm xóa ảnh
                                function removeImage(button) {
                                    const imageRow = button.closest('.image-row');
                                    const container = document.getElementById('imageContainer');

                                    // Không cho phép xóa ảnh cuối cùng nếu không có ảnh cũ
                                    const existingImages = document.querySelectorAll('.existing-image-container');
                                    if (container.children.length <= 1 && existingImages.length === 0) {
                                        alert('At least one image is required');
                                        return;
                                    }

                                    const wasMainImage = imageRow.querySelector('.main-image').checked;

                                    // Xóa ảnh với hiệu ứng fade-out
                                    imageRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                                    setTimeout(() => {
                                        imageRow.remove();

                                        // Nếu ảnh chính bị xóa, chọn ảnh khác làm ảnh chính
                                        if (wasMainImage) {
                                            const firstRadio = document.querySelector('.main-image');
                                            if (firstRadio) {
                                                firstRadio.checked = true;
                                            }
                                        }
                                    }, 300);
                                }

// Hàm xóa ảnh cũ
                                function removeExistingImage(button) {
                                    const imageContainer = button.closest('.existing-image-container');
                                    const wasMainImage = imageContainer.querySelector('.main-image').checked;

                                    // Đánh dấu ảnh cần xóa bằng cách set value cho input hidden
                                    const removeFlag = imageContainer.querySelector('.remove-existing-image-flag');
                                    if (removeFlag) {
                                        removeFlag.value = '1';
                                    }

                                    // Ẩn ảnh thay vì xóa khỏi DOM để giữ lại dữ liệu khi submit
                                    imageContainer.style.animation = 'fadeOut 0.3s ease-out forwards';
                                    setTimeout(() => {
                                        imageContainer.style.display = 'none';

                                        // Nếu ảnh chính bị xóa, chọn ảnh khác làm ảnh chính
                                        if (wasMainImage) {
                                            const firstRadio = document.querySelector('.main-image:not([disabled]):not([style*="display: none"])');
                                            if (firstRadio) {
                                                firstRadio.checked = true;
                                            }
                                        }
                                    }, 300);
                                }

// Hàm thêm biến thể mới vào form
                                function addVariant() {
                                    const container = document.getElementById('variantContainer');
                                    const firstVariant = container.querySelector('.variant-row');

                                    if (!firstVariant)
                                        return;

                                    // Clone biến thể đầu tiên
                                    const newVariantRow = firstVariant.cloneNode(true);
                                    newVariantRow.classList.add('fade-in');

                                    // Reset giá trị input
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

// Hàm xóa biến thể
                                function removeVariant(button) {
                                    const variantRow = button.closest('.variant-row');
                                    const container = document.getElementById('variantContainer');

                                    // Không cho phép xóa biến thể cuối cùng
                                    if (container.children.length <= 1) {
                                        alert('At least one variant is required');
                                        return;
                                    }

                                    variantRow.style.animation = 'fadeOut 0.3s ease-out forwards';
                                    setTimeout(() => {
                                        variantRow.remove();
                                    }, 300);
                                }

// Hàm reset form
                                function resetForm() {
                                    if (confirm('Are you sure you want to reset the form? All changes will be lost.')) {
                                        location.reload();
                                    }
                                }

// Kiểm tra và validate form trước khi gửi
                                document.querySelector('form').addEventListener('submit', function (e) {
                                    const mainImageChecked = document.querySelector('input[name="mainImage"]:checked');
                                    if (!mainImageChecked) {
                                        e.preventDefault();
                                        alert('Please select a main image');
                                        return false;
                                    }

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

                                    const submitBtn = document.querySelector('button[type="submit"]');
                                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
                                    submitBtn.disabled = true;
                                });

// Tự động thay đổi kích thước textarea khi người dùng gõ
                                document.querySelectorAll('textarea').forEach(textarea => {
                                    textarea.addEventListener('input', function () {
                                        this.style.height = 'auto';
                                        this.style.height = (this.scrollHeight) + 'px';
                                    });
                                });

// Kiểm tra giá trị giá và số lượng nhập vào
                                document.addEventListener('input', function (e) {
                                    if (e.target.type === 'number') {
                                        if (e.target.name.includes('Price') && parseFloat(e.target.value) < 0) {
                                            e.target.value = 0;
                                        }
                                        if (e.target.name.includes('Stock') && parseInt(e.target.value) < 0) {
                                            e.target.value = 0;
                                        }
                                    }
                                });

// Thêm CSS cho hiệu ứng fade-out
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
        <script>
function formatNumberInput(input) {
    let value = input.value.replace(/,/g, '');
    if (!isNaN(value) && value !== '') {
        input.value = Number(value).toLocaleString('en-US');
    } else if (value === '') {
        input.value = '';
    } else {
        input.value = input.value.replace(/[^\d,]/g, '');
    }
}
// Khi submit form, loại bỏ dấu phẩy trước khi gửi
const form = document.querySelector('form');
if (form) {
    form.addEventListener('submit', function(e) {
        const priceInput = document.getElementById('price');
        if (priceInput) {
            priceInput.value = priceInput.value.replace(/,/g, '');
        }
    });
}
</script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    var priceInput = document.getElementById('price');
    if (priceInput && priceInput.value) {
        priceInput.value = Number(priceInput.value.replace(/,/g, '')).toLocaleString('en-US');
    }
});
</script>
    </body>
</html>
