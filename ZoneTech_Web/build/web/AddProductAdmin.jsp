<%-- 
    Document   : AddProduct
    Created on : Jun 18, 2025, 11:54:34 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Add Product</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700|Poppins:400,600&display=swap" rel="stylesheet">
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <!-- Custom CSS -->
        <link rel="stylesheet" href="css/admin-console.css">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
            }
            
            .main-container {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(10px);
                margin: 20px;
                padding: 30px;
            }
            
            .page-header {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 20px 30px;
                border-radius: 15px;
                margin-bottom: 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            
            .page-header h2 {
                margin: 0;
                font-weight: 700;
                font-size: 1.8rem;
            }
            
            .back-btn {
                background: rgba(255, 255, 255, 0.2);
                border: 2px solid rgba(255, 255, 255, 0.3);
                color: white;
                padding: 10px 20px;
                border-radius: 25px;
                text-decoration: none;
                transition: all 0.3s ease;
                font-weight: 600;
            }
            
            .back-btn:hover {
                background: rgba(255, 255, 255, 0.3);
                border-color: rgba(255, 255, 255, 0.5);
                color: white;
                transform: translateY(-2px);
            }
            
            .form-section {
                background: white;
                border-radius: 15px;
                padding: 25px;
                margin-bottom: 25px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
                border: 1px solid #e9ecef;
            }
            
            .section-title {
                color: #495057;
                font-weight: 700;
                font-size: 1.3rem;
                margin-bottom: 20px;
                padding-bottom: 10px;
                border-bottom: 3px solid #667eea;
                display: flex;
                align-items: center;
            }
            
            .section-title i {
                margin-right: 10px;
                color: #667eea;
            }
            
            .form-label {
                font-weight: 600;
                color: #495057;
                margin-bottom: 8px;
                font-size: 0.95rem;
            }
            
            .form-control, .form-select {
                border: 2px solid #e9ecef;
                border-radius: 10px;
                padding: 12px 15px;
                font-size: 0.95rem;
                transition: all 0.3s ease;
            }
            
            .form-control:focus, .form-select:focus {
                border-color: #667eea;
                box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
            }
            
            .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
                border-radius: 25px;
                padding: 12px 30px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            
            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
            }
            
            .btn-secondary {
                background: linear-gradient(135deg, #6c757d 0%, #495057 100%);
                border: none;
                border-radius: 25px;
                padding: 12px 30px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            
            .btn-secondary:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(108, 117, 125, 0.4);
            }
            
            .btn-outline-primary {
                border: 2px solid #667eea;
                color: #667eea;
                border-radius: 20px;
                padding: 8px 20px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            
            .btn-outline-primary:hover {
                background: #667eea;
                color: white;
                transform: translateY(-2px);
            }
            
            .image-row, .variant-row {
                background: #f8f9fa;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 15px;
                border: 1px solid #e9ecef;
                position: relative;
            }
            
            .remove-btn {
                color: #dc3545;
                cursor: pointer;
                font-size: 1.2rem;
                transition: all 0.3s ease;
                padding: 5px;
                border-radius: 50%;
            }
            
            .remove-btn:hover {
                background: #dc3545;
                color: white;
                transform: scale(1.1);
            }
            
            .form-check-input:checked {
                background-color: #667eea;
                border-color: #667eea;
            }
            
            .alert {
                border-radius: 10px;
                border: none;
                font-weight: 600;
            }
            
            .alert-danger {
                background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
                color: white;
            }
            
            .required::after {
                content: " *";
                color: #dc3545;
                font-weight: bold;
            }
            
            .form-actions {
                background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
                border-radius: 15px;
                padding: 25px;
                margin-top: 30px;
                border: 1px solid #dee2e6;
            }
            
            @media (max-width: 768px) {
                .main-container {
                    margin: 10px;
                    padding: 20px;
                }
                
                .page-header {
                    flex-direction: column;
                    gap: 15px;
                    text-align: center;
                }
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="main-container">
                <!-- Page Header -->
                <div class="page-header">
                    <h2><i class="fas fa-plus-circle"></i> Add New Product</h2>
                    <a href="editProfile?service=products" class="back-btn">
                        <i class="fas fa-arrow-left"></i> Back to Products
                    </a>
                </div>

                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> ${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="admin-add-product" method="POST" enctype="multipart/form-data">
                    <!-- Basic Product Information -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-info-circle"></i> Basic Product Information
                        </h3>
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

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="manufactureDate" class="form-label required">Manufacture Date</label>
                                <input type="date" class="form-control" id="manufactureDate" name="manufactureDate" required>
                            </div>
                            <div class="col-md-6">
                                <label for="origin" class="form-label required">Origin</label>
                                <input type="text" class="form-control" id="origin" name="origin" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">Description</label>
                            <textarea class="form-control" id="description" name="description" rows="4" placeholder="Enter product description..."></textarea>
                        </div>
                    </div>

                    <!-- Product Images Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-images"></i> Product Images
                        </h3>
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
                                        <i class="fas fa-times remove-btn" onclick="removeImage(this)" title="Remove Image"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-primary" onclick="addImage()">
                            <i class="fas fa-plus"></i> Add More Images
                        </button>
                    </div>

                    <!-- Product Variants Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="fas fa-cogs"></i> Product Variants
                        </h3>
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
                                        <i class="fas fa-times remove-btn" onclick="removeVariant(this)" title="Remove Variant"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-primary" onclick="addVariant()">
                            <i class="fas fa-plus"></i> Add More Variants
                        </button>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <div class="d-flex justify-content-between align-items-center">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Save Product
                            </button>
                            <a href="editProfile?service=products" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Cancel
                            </a>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        
        <script>
            let imageIndex = 1;
            let variantIndex = 1;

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
                                <input class="form-check-input main-image" type="radio" name="mainImage" value="${imageIndex}">
                                <label class="form-check-label">Set as main image</label>
                            </div>
                        </div>
                        <div class="col-md-1 d-flex align-items-end">
                            <i class="fas fa-times remove-btn" onclick="removeImage(this)" title="Remove Image"></i>
                        </div>
                    </div>
                `;
                container.appendChild(newRow);
                imageIndex++;
            }

            function removeImage(element) {
                element.closest('.image-row').remove();
            }

            function addVariant() {
                const container = document.getElementById('variantContainer');
                const newRow = document.createElement('div');
                newRow.className = 'variant-row';
                newRow.innerHTML = `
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
                            <i class="fas fa-times remove-btn" onclick="removeVariant(this)" title="Remove Variant"></i>
                        </div>
                    </div>
                `;
                container.appendChild(newRow);
                variantIndex++;
            }

            function removeVariant(element) {
                element.closest('.variant-row').remove();
            }

            // Add some nice animations
            $(document).ready(function() {
                // Add loading state to submit button
                $('form').on('submit', function() {
                    $('button[type="submit"]').html('<i class="fas fa-spinner fa-spin"></i> Saving...');
                    $('button[type="submit"]').prop('disabled', true);
                });

                // Add tooltips
                $('[title]').tooltip();

                // Add smooth scrolling
                $('html, body').animate({
                    scrollTop: 0
                }, 500);
            });
        </script>
    </body>
</html>
