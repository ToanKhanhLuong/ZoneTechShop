 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Product</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <style>
            body {
                background: linear-gradient(135deg, #f8f9fa 0%, #fff 100%);
                min-height: 100vh;
            }
            .sidebar {
                height: 100vh;
                background: linear-gradient(135deg, #2c2c54 0%, #23235b 100%);
                padding-top: 30px;
                border-radius: 20px 0 0 20px;
                box-shadow: 2px 0 20px rgba(44,44,84,0.08);
            }
            .sidebar a {
                color: #fff;
                text-decoration: none;
                display: block;
                padding: 14px 28px;
                font-size: 1.1em;
                border-radius: 8px;
                margin-bottom: 10px;
                transition: all 0.2s;
                font-weight: 500;
            }
            .sidebar a:hover, .sidebar a.active {
                background: linear-gradient(90deg, #d10024 0%, #e94560 100%);
                color: #fff;
                transform: translateX(8px) scale(1.04);
            }
            .sidebar i {
                margin-right: 14px;
                font-size: 1.2em;
            }
            .form-container {
                max-width: 900px;
                margin: 0 auto;
                padding: 32px 32px 24px 32px;
                background: #fff;
                border-radius: 18px;
                box-shadow: 0 8px 32px rgba(44,44,84,0.10);
            }
            .form-label, h4 {
                font-weight: 600;
                color: #23235b;
            }
            .required::after {
                content: " *";
                color: #d10024;
            }
            .form-control, .form-select {
                border-radius: 8px;
                border: 2px solid #e4e7ed;
                font-size: 1.05em;
                padding: 12px 16px;
                margin-bottom: 6px;
                transition: border 0.2s, box-shadow 0.2s;
            }
            .form-control:focus, .form-select:focus {
                border-color: #d10024;
                box-shadow: 0 0 0 2px rgba(209,0,36,0.08);
            }
            .variant-row, .image-row {
                background: #f8f9fa;
                padding: 16px 12px;
                margin-bottom: 14px;
                border-radius: 10px;
                box-shadow: 0 2px 8px rgba(44,44,84,0.04);
            }
            .remove-btn {
                color: #e94560;
                cursor: pointer;
                font-size: 1.3em;
                transition: color 0.2s, transform 0.2s;
            }
            .remove-btn:hover {
                color: #d10024;
                transform: scale(1.2);
            }
            .current-image {
                max-width: 110px;
                border-radius: 10px;
                box-shadow: 0 2px 8px rgba(44,44,84,0.10);
                margin-bottom: 10px;
                transition: transform 0.2s;
            }
            .current-image:hover {
                transform: scale(1.08);
            }
            .btn-primary, .btn-outline-primary {
                background: linear-gradient(90deg, #d10024 0%, #e94560 100%);
                border: none;
                color: #fff;
                font-weight: 600;
                border-radius: 8px;
                padding: 12px 28px;
                font-size: 1.1em;
                box-shadow: 0 2px 8px rgba(209,0,36,0.08);
                transition: background 0.2s, transform 0.2s;
            }
            .btn-outline-primary {
                background: #fff;
                color: #d10024;
                border: 2px solid #d10024;
            }
            .btn-primary:hover, .btn-outline-primary:hover {
                background: linear-gradient(90deg, #e94560 0%, #d10024 100%);
                color: #fff;
                transform: translateY(-2px) scale(1.04);
            }
            .btn-secondary {
                background: #23235b;
                color: #fff;
                border-radius: 8px;
                font-weight: 600;
                padding: 12px 28px;
                font-size: 1.1em;
                border: none;
                transition: background 0.2s, transform 0.2s;
            }
            .btn-secondary:hover {
                background: #2c2c54;
                color: #fff;
                transform: translateY(-2px) scale(1.04);
            }
            .toast {
                font-size: 1.1em;
                border-radius: 10px;
                box-shadow: 0 4px 16px rgba(44,44,84,0.12);
            }
            @media (max-width: 900px) {
                .form-container { padding: 18px 4vw; }
            }
            @media (max-width: 600px) {
                .sidebar { border-radius: 0; }
                .form-container { padding: 10px 2vw; }
                h2 { font-size: 1.3em; }
            }
        </style>
    </head>
    <body>
        <!-- HEADER -->
     
        <!-- /HEADER -->
        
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
                <div class="col-md-10 p-4">
                    <div class="form-container">
                        <h2 class="mb-4">Edit Product</h2>
                        
                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        
                        <c:if test="${selectedComponents == null}">
                            <c:set var="selectedComponents" value="${emptyList}"/>
                        </c:if>
                        
                        <c:set var="emptyList" value="<%= new java.util.ArrayList() %>" />
                        
                        <c:if test="${not empty successMessage}">
                            <div id="successToast" class="toast align-items-center text-bg-success border-0 show position-fixed top-0 end-0 m-4" role="alert" aria-live="assertive" aria-atomic="true" style="z-index: 9999; min-width: 250px;">
                                <div class="d-flex">
                                    <div class="toast-body">
                                        <i class="fas fa-check-circle me-2"></i> ${successMessage}
                                    </div>
                                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                                </div>
                            </div>
                        </c:if>
                        
                        <form action="edit-product" method="POST" enctype="multipart/form-data">
                            <input type="hidden" name="productId" value="${product.product_id}">
                            
                            <!-- Basic Product Information -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="name" class="form-label required">Product Name</label>
                                    <input type="text" class="form-control" id="name" name="name" 
                                           value="${product.name}" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="price" class="form-label required">Base Price ($)</label>
                                    <input type="number" class="form-control" id="price" name="price" 
                                           value="${product.price}" step="0.01" min="0" required>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="stock" class="form-label required">Base Stock</label>
                                    <input type="number" class="form-control" id="stock" name="stock" 
                                           value="${product.stock}" min="0" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="warranty" class="form-label required">Warranty Period (months)</label>
                                    <input type="number" class="form-control" id="warranty" name="warrantyPeriod" 
                                           value="${product.warranty_period}" min="0" required>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="category" class="form-label required">Category</label>
                                    <select class="form-select" id="category" name="categoryId" required>
                                        <option value="">Select Category</option>
                                        <c:forEach items="${categories}" var="c">
                                            <option value="${c.category_id}" 
                                                    ${c.category_id == product.category_id ? 'selected' : ''}>
                                                ${c.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="brand" class="form-label required">Brand</label>
                                    <select class="form-select" id="brand" name="brandId" required>
                                        <option value="">Select Brand</option>
                                        <c:forEach items="${brands}" var="b">
                                            <option value="${b.brand_id}" 
                                                    ${b.brand_id == product.brand_id ? 'selected' : ''}>
                                                ${b.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="supplier" class="form-label required">Supplier</label>
                                    <select class="form-select" id="supplier" name="supplierId" required>
                                        <option value="">Select Supplier</option>
                                        <c:forEach items="${suppliers}" var="s">
                                            <option value="${s.supplierID}" 
                                                    ${s.supplierID == product.supplier_id ? 'selected' : ''}>
                                                ${s.supplierName}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="manufactureDate" class="form-label required">Manufacture Date</label>
                                <input type="date" class="form-control" id="manufactureDate" 
                                       name="manufactureDate" value="${product.manufacture_date}" required>
                            </div>

                            <div class="mb-3">
                                <label for="origin" class="form-label required">Origin</label>
                                <input type="text" class="form-control" id="origin" 
                                       name="origin" value="${product.origin}" required>
                            </div>

                            <div class="mb-3">
                                <label for="description" class="form-label">Description</label>
                                <textarea class="form-control" id="description" 
                                          name="description" rows="4">${product.description}</textarea>
                            </div>

                            <!-- Product Images Section -->
                            <h4 class="mt-4 mb-3">Product Images</h4>
                            <div id="imageContainer">
                                <c:forEach items="${product.images}" var="image" varStatus="status">
                                    <div class="image-row">
                                        <div class="row">
                                            <div class="col-md-2">
                                                <img src="${image.image_url}" alt="Product Image" class="current-image">
                                                <input type="hidden" name="existingImageIds[]" value="${image.image_id}">
                                            </div>
                                            <div class="col-md-4">
                                                <label class="form-label">New Image (optional)</label>
                                                <input type="file" class="form-control" name="images[]" accept="image/*">
                                            </div>
                                            <div class="col-md-5">
                                                <label class="form-label">Is Main Image</label>
                                                <div class="form-check">
                                                    <input class="form-check-input main-image" type="radio" 
                                                           name="mainImage" value="${status.index}" 
                                                           ${image.is_main ? 'checked' : ''}>
                                                    <label class="form-check-label">Set as main image</label>
                                                </div>
                                            </div>
                                            <div class="col-md-1 d-flex align-items-center">
                                                <i class="fas fa-times remove-btn" onclick="removeImage(this)"></i>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addImage()">
                                <i class="fas fa-plus"></i> Add More Images
                            </button>

                            <!-- Product Variants Section -->
                            <h4 class="mt-4 mb-3">Product Variants</h4>
                            <div id="variantContainer">
                                <c:forEach items="${product.variants}" var="variant">
                                    <div class="variant-row">
                                        <div class="row">
                                            <input type="hidden" name="variantIds[]" value="${variant.variantId}">
                                            <div class="col-md-4">
                                                <label class="form-label required">Specification</label>
                                                <input type="text" class="form-control" name="specs[]" 
                                                       value="${variant.spec}" required>
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label required">Price ($)</label>
                                                <input type="number" class="form-control" name="variantPrices[]" 
                                                       value="${variant.price}" step="0.01" min="0" required>
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label required">Stock</label>
                                                <input type="number" class="form-control" name="variantStocks[]" 
                                                       value="${variant.stock}" min="0" required>
                                            </div>
                                            <div class="col-md-2 d-flex align-items-end">
                                                <i class="fas fa-times remove-btn" onclick="removeVariant(this)"></i>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <button type="button" class="btn btn-outline-primary mb-4" onclick="addVariant()">
                                <i class="fas fa-plus"></i> Add More Variants
                            </button>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save Changes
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

        <!-- FOOTER -->
     
        <!-- /FOOTER -->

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
                                <input class="form-check-input main-image" type="radio" name="mainImage">
                                <label class="form-check-label">Set as main image</label>
                            </div>
                        </div>
                        <div class="col-md-1 d-flex align-items-end">
                            <i class="fas fa-times remove-btn" onclick="removeImage(this)"></i>
                        </div>
                    </div>
                `;
                container.appendChild(newRow);
                updateMainImageRadioValues();
            }
            
            // Function to remove image row
            function removeImage(element) {
                const row = element.closest('.image-row');
                if (document.getElementsByClassName('image-row').length > 1) {
                    row.remove();
                    updateMainImageRadioValues();
                } else {
                    alert('At least one image is required!');
                }
            }
            
            function updateMainImageRadioValues() {
                document.querySelectorAll('.main-image').forEach((radio, index) => {
                    radio.value = index;
                });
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

            function addToSelected(productId) {
                if (!productId) {
                    alert('Lỗi: Không xác định được productId!');
                    return;
                }
                const form = document.createElement('form');
                form.method = 'post';
                form.action = 'pc-config';
                form.style.display = 'none';
                form.innerHTML = `<input name="action" value="add"/><input name="productId" value="${productId}"/>`;
                document.body.appendChild(form);
                form.submit();
            }

            // Toast auto-hide for success message
            window.addEventListener('DOMContentLoaded', function() {
                var toastEl = document.getElementById('successToast');
                if (toastEl) {
                    var toast = new bootstrap.Toast(toastEl, { delay: 2500 });
                    toast.show();
                }
            });
        </script>
    </body>
</html> 