<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add New Product</title>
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
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">Manager Menu</h3>
                    <a href="add-product" class="mb-2 active"><i class="fas fa-plus"></i> Add New Product</a>
                    <a href="manager-product" class="mb-2"><i class="fas fa-list"></i> Product List</a>
                    <a href="manager-category" class="mb-2"><i class="fas fa-tags"></i> Categories</a>
                    <a href="manager-brand" class="mb-2"><i class="fas fa-building"></i> Brands</a>
                    <a href="manager-supplier" class="mb-2"><i class="fas fa-truck"></i> Suppliers</a>
                    <a href="statistics" class="mb-2"><i class="fas fa-chart-bar"></i> Statistics</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <div class="form-container">
                        <h2 class="mb-4">Add New Product</h2>
                        
                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        
                        <form action="add-product" method="POST" enctype="multipart/form-data">
                            <!-- Basic Product Information -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="name" class="form-label required">Product Name</label>
                                    <input type="text" class="form-control" id="name" name="name" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="price" class="form-label required">Base Price ($)</label>
                                    <input type="number" class="form-control" id="price" name="price" step="0.01" min="0" required>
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

                            <div class="mb-3">
                                <label for="manufactureDate" class="form-label required">Manufacture Date</label>
                                <input type="date" class="form-control" id="manufactureDate" name="manufactureDate" required>
                            </div>

                            <div class="mb-3">
                                <label for="origin" class="form-label required">Origin</label>
                                <input type="text" class="form-control" id="origin" name="origin" required>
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

                    <!-- Product Variants Section -->
                    <div class="form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-cogs"></i>
                            </div>
                            <h4>Biến thể sản phẩm</h4>
                        </div>
                        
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
                        <button type="button" class="btn btn-outline-primary" onclick="addVariant()">
                            <i class="fas fa-plus"></i> Thêm biến thể
                        </button>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <div class="d-flex gap-3">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Lưu sản phẩm
                            </button>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save Product
                                </button>
                                <a href="manager-product" class="btn btn-secondary">
                                    <i class="fas fa-times"></i> Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // Set today as the default manufacture date
            document.getElementById('manufactureDate').valueAsDate = new Date();
            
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
            }
        </script>
    </body>
</html> 