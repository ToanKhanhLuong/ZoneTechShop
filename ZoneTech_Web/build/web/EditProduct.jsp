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
                                                    ${s.supplierID == product.supplierID ? 'selected' : ''}>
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

                            <!-- Product Specs Section -->
                            <h4 class="mt-4 mb-3">Product Specifications</h4>
                            <div id="specContainer">
                                <c:choose>
                                    <c:when test="${not empty product.specs}">
                                        <c:forEach items="${product.specs}" var="spec" varStatus="status">
                                            <div class="row mb-2 spec-row">
                                                <div class="col-md-4">
                                                    <label class="form-label required">Spec Type</label>
                                                    <select class="form-select" name="specTypeIds[]">
                                                        <option value="">Select Spec Type</option>
                                                        <c:forEach items="${specTypes}" var="type">
                                                            <option value="${type.specTypeId}" ${type.specTypeId == spec.specTypeId ? 'selected' : ''} >${type.displayName}</option>
                                                        </c:forEach>
                                                    </select>
                                                </div>
                                                <div class="col-md-4">
                                                    <label class="form-label required">Spec Value</label>
                                                    <input type="text" class="form-control" name="specValues[]" value="${spec.specValue}" required>
                                                </div>
                                                <div class="col-md-2">
                                                    <label class="form-label">Display Order</label>
                                                    <input type="number" class="form-control" name="displayOrders[]" min="1" value="${spec.displayOrder}">
                                                </div>
                                                <div class="col-md-2 d-flex align-items-end">
                                                    <input type="hidden" name="variantIds[]" value="${spec.variantId}">
                                                    <button type="button" class="btn btn-danger remove-spec-btn" onclick="removeSpec(this)">X</button>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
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
                                    </c:otherwise>
                                </c:choose>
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

            function addSpec() {
                const container = document.getElementById('specContainer');
                const newRow = document.createElement('div');
                newRow.className = 'row mb-2 spec-row';
                // Lấy option từ select ẩn
                var specTypeOptions = document.getElementById('specTypeTemplate').innerHTML;
                newRow.innerHTML = `
                    <div class="col-md-4">
                        <label class="form-label required">Spec Type</label>
                        <select class="form-select" name="specTypeIds[]">
                            ${specTypeOptions}
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label required">Spec Value</label>
                        <input type="text" class="form-control" name="specValues[]" required>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">Display Order</label>
                        <input type="number" class="form-control" name="displayOrders[]" min="1">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <input type="hidden" name="variantIds[]" value="">
                        <button type="button" class="btn btn-danger remove-spec-btn" onclick="removeSpec(this)">X</button>
                    </div>
                `;
                container.appendChild(newRow);
            }

            function removeSpec(btn) {
                const row = btn.closest('.spec-row');
                if (document.getElementsByClassName('spec-row').length > 1) {
                    row.remove();
                } else {
                    alert('At least one spec is required!');
                }
            }
        </script>
    </body>
</html> 