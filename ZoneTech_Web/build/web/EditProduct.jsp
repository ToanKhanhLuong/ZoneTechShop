<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Product</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <style>
            .sidebar {
                height: 100vh;
                background-color: #343a40;
                padding-top: 20px;
            }
            .sidebar a {
                color: white;
                text-decoration: none;
                display: block;
                padding: 10px 20px;
            }
            .sidebar a:hover {
                background-color: #495057;
            }
            .sidebar i {
                margin-right: 10px;
            }
            .form-container {
                max-width: 800px;
                margin: 0 auto;
                padding: 20px;
            }
            .required::after {
                content: " *";
                color: red;
            }
            .variant-row, .image-row {
                background-color: #f8f9fa;
                padding: 10px;
                margin-bottom: 10px;
                border-radius: 5px;
            }
            .remove-btn {
                color: red;
                cursor: pointer;
            }
            .current-image {
                max-width: 100px;
                margin-bottom: 10px;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">Manager Menu</h3>
                    <a href="add-product" class="mb-2"><i class="fas fa-plus"></i> Add New Product</a>
                    <a href="manager-product" class="mb-2"><i class="fas fa-list"></i> Product List</a>
                    <a href="manager-category" class="mb-2"><i class="fas fa-tags"></i> Categories</a>
                    <a href="manager-brand" class="mb-2"><i class="fas fa-building"></i> Brands</a>
                    <a href="manager-supplier" class="mb-2"><i class="fas fa-truck"></i> Suppliers</a>
                    <a href="statistics" class="mb-2"><i class="fas fa-chart-bar"></i> Statistics</a>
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
                                <input type="number" class="form-control" id="price" name="price" step="0.01" min="0" value="${product.price}" required>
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

                            <div class="mb-3">
                                <label for="manufactureDate" class="form-label required">Manufacture Date</label>
                                <input type="date" class="form-control" id="manufactureDate" 
                                       name="manufactureDate" value="${product.manufactureDate}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="origin" class="form-label required">
                                    <i class="fas fa-globe"></i> Xuất xứ
                                </label>
                                <input type="text" class="form-control" id="origin" name="origin" value="${product.origin}" required>
                            </div>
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
                                <div class="existing-image-container">
                                    <input type="hidden" name="existingImageIds[]" value="${image.image_id}">
                                    <img src="${image.image_url}" alt="Product Image" class="existing-image">
                                    <div class="form-check">
                                        <input class="form-check-input main-image" type="radio" name="mainImage" value="${status.index}" ${image.is_main ? 'checked' : ''}>
                                        <label class="form-check-label">Đặt làm ảnh chính</label>
                                    </div>
                                    <button type="button" class="remove-btn" onclick="removeExistingImage(this)">
                                        <i class="fas fa-times"></i>
                                    </button>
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

                    <!-- Product Variants Section -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-cogs"></i>
                            </div>
                            <h4>Biến thể sản phẩm</h4>
                        </div>
                        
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
                                                    <c:if test="${s.spec_type_id == stype.spec_type_id}">
                                                        <c:set var="foundValue" value="${s.spec_value}"/>
                                                    </c:if>
                                                </c:forEach>
                                                <input type="text" class="form-control" name="specValues[]" placeholder="Nhập giá trị"
                                                    value="${foundValue}">
                                                <c:set var="foundOrder" value=""/>
                                                <c:forEach items="${variant.specs}" var="s">
                                                    <c:if test="${s.spec_type_id == stype.spec_type_id}">
                                                        <c:set var="foundOrder" value="${s.display_order}"/>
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
                        <button type="button" class="btn btn-outline-primary" onclick="addVariant()">
                            <i class="fas fa-plus"></i> Thêm biến thể
                        </button>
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
            // Function to add new image row
            function addImage() {
                const container = document.getElementById('imageContainer');
                const newRow = document.createElement('div');
                newRow.className = 'image-row';
                newRow.innerHTML = `
                    <div class="row">
                        <div class="col-md-6">
                            <label class="form-label required">Image</label>
                            <input type="file" class="form-control" name="images[]" accept="image/*" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">Is Main Image</label>
                            <div class="form-check">
                                <input class="form-check-input main-image" type="radio" name="mainImage" value="${container.children.length}">
                                <label class="form-check-label">Set as main image</label>
                            </div>
                        </div>
                        <div class="col-md-1 d-flex align-items-end">
                            <i class="fas fa-times remove-btn" onclick="removeImage(this)"></i>
                        </div>
                    </div>
                `;
                container.appendChild(newRow);
            }
            
            // Function to remove image row
            function removeImage(element) {
                const row = element.closest('.image-row');
                if (document.getElementsByClassName('image-row').length > 1) {
                    row.remove();
                    // Update main image radio values
                    document.querySelectorAll('.main-image').forEach((radio, index) => {
                        radio.value = index;
                    });
                } else {
                    alert('At least one image is required!');
                }
            }
            
            // Function to add new variant row
            function addVariant() {
                const container = document.getElementById('variantContainer');
                const newRow = document.createElement('div');
                newRow.className = 'variant-row';
                newRow.innerHTML = `
                    <div class="row">
                        <input type="hidden" name="variantIds[]" value="0">
                        <div class="col-md-4">
                            <label class="form-label required">Specification</label>
                            <input type="text" class="form-control" name="specs[]" placeholder="e.g., Color: Red, Size: M" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label required">Price ($)</label>
                            <input type="number" class="form-control" name="variantPrices[]" step="0.01" min="0" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label required">Stock</label>
                            <input type="number" class="form-control" name="variantStocks[]" min="0" required>
                        </div>
                        <div class="col-md-2 d-flex align-items-end">
                            <i class="fas fa-times remove-btn" onclick="removeVariant(this)"></i>
                        </div>
                    </div>
                `;
                container.appendChild(newRow);
            }
            
            // Function to remove variant row
            function removeVariant(element) {
                const row = element.closest('.variant-row');
                if (document.getElementsByClassName('variant-row').length > 1) {
                    row.remove();
                } else {
                    alert('At least one variant is required!');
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
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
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