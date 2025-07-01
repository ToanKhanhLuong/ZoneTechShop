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
                                    <label for="stock" class="form-label required">Base Stock</label>
                                    <input type="number" class="form-control" id="stock" name="stock" min="0" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="warranty" class="form-label required">Warranty Period (months)</label>
                                    <input type="number" class="form-control" id="warranty" name="warrantyPeriod" min="0" required>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="category" class="form-label required">Category</label>
                                    <select class="form-select" id="category" name="categoryId" required>
                                        <option value="">Select Category</option>
                                        <c:forEach items="${categories}" var="c">
                                            <option value="${c.category_id}">${c.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="brand" class="form-label required">Brand</label>
                                    <select class="form-select" id="brand" name="brandId" required>
                                        <option value="">Select Brand</option>
                                        <c:forEach items="${brands}" var="b">
                                            <option value="${b.brand_id}">${b.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="supplier" class="form-label required">Supplier</label>
                                    <select class="form-select" id="supplier" name="supplierId" required>
                                        <option value="">Select Supplier</option>
                                        <c:forEach items="${suppliers}" var="s">
                                            <option value="${s.supplierID}">${s.supplierName}</option>
                                        </c:forEach>
                                    </select>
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
                                <label for="description" class="form-label">Description</label>
                                <textarea class="form-control" id="description" name="description" rows="4"></textarea>
                            </div>

                            <!-- Product Images Section -->
                            <h4 class="mt-4 mb-3">Product Images</h4>
                            <div id="imageContainer">
                                <div class="image-row">
                                    <div class="row">
                                        <div class="col-md-6">
                                            <label class="form-label required">Image</label>
                                            <input type="file" class="form-control" name="images[]" accept="image/*" required>
                                        </div>
                                        <div class="col-md-5">
                                            <label class="form-label">Is Main Image</label>
                                            <div class="form-check">
                                                <input class="form-check-input main-image" type="radio" name="mainImage" value="0" checked>
                                                <label class="form-check-label">Set as main image</label>
                                            </div>
                                        </div>
                                        <div class="col-md-1 d-flex align-items-end">
                                            <i class="fas fa-times remove-btn" onclick="removeImage(this)"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addImage()">
                                <i class="fas fa-plus"></i> Add More Images
                            </button>

                            <!-- Product Variants Section -->
                            <h4 class="mt-4 mb-3">Product Variants</h4>
                            <div id="variantContainer">
                                <div class="variant-row">
                                    <div class="row">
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
                                </div>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addVariant()">
                                <i class="fas fa-plus"></i> Add More Variants
                            </button>

                            <!-- Product Specs Section -->
                            <h4 class="mt-4 mb-3">Product Specifications</h4>
                            <div id="specContainer">
                                <c:forEach begin="0" end="4" varStatus="status">
                                    <div class="row mb-2 spec-row">
                                        <div class="col-md-4">
                                            <label class="form-label required">Spec Type</label>
                                            <select class="form-select" name="specTypeIds[]">
                                                <option value="">Select Spec Type</option>
                                                <c:forEach items="${specTypes}" var="type">
                                                    <option value="${type.specTypeId}">${type.displayName}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label required">Spec Value</label>
                                            <input type="text" class="form-control" name="specValues[]" required>
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Display Order</label>
                                            <input type="number" class="form-control" name="displayOrders[]" min="1" value="${status.index + 1}">
                                        </div>
                                        <div class="col-md-2 d-flex align-items-end">
                                            <input type="hidden" name="variantIds[]" value="">
                                            <button type="button" class="btn btn-danger remove-spec-btn" onclick="removeSpec(this)">X</button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addSpec()">
                                <i class="fas fa-plus"></i> Thêm thông số
                            </button>

                            <!-- Ẩn template option để lấy bằng JS -->
                            <select id="specTypeTemplate" style="display:none">
                                <option value="">Select Spec Type</option>
                                <c:forEach items="${specTypes}" var="type">
                                    <option value="${type.specTypeId}">${type.displayName}</option>
                                </c:forEach>
                            </select>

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
            `;
            document.head.appendChild(style);
        </script>
    </body>
</html> 