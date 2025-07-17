<%-- 
    Document   : EditNews
    Created on : Jul 3, 2025, 4:02:14 AM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit News</title>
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
            #imageUrlError {
                color: red;
                display: none;
                font-size: 0.875em;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">News Manager</h3>
                    <a href="add-news" class="mb-2"><i class="fas fa-plus"></i> Add New News</a>
                    <a href="manager-news" class="mb-2 active"><i class="fas fa-list"></i> News List</a>
                    <a href="view-news" class="mb-2"><i class="fas fa-eye"></i> View News</a>
                    <a href="news-history" class="mb-2"><i class="fas fa-history"></i> News History</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <div class="form-container">
                        <h2 class="mb-4">Edit News</h2>
                        
                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        
                        <form action="edit-news" method="POST" enctype="multipart/form-data" onsubmit="return validateForm()">
                            <input type="hidden" name="id" value="${news.id}">
                            <!-- Basic News Information -->
                            <div class="mb-3">
                                <label for="title" class="form-label required">Title</label>
                                <input type="text" class="form-control" id="title" name="title" value="${news.title}" required>
                            </div>

                            <div class="mb-3">
                                <label for="content" class="form-label required">Content</label>
                                <textarea class="form-control" id="content" name="content" rows="8" required>${news.content}</textarea>
                            </div>

                            <div class="mb-3">
                                <label for="imageUrl" class="form-label">Image</label>
                                <input type="file" class="form-control" id="imageFile" name="imageFile" accept="image/*">
                                <c:if test="${not empty news.imageUrl}">
                                    <div class="mt-2">
                                        <img id="previewImage" src="${news.imageUrl}" alt="Current Image" style="max-width: 200px; max-height: 200px;">
                                    </div>
                                </c:if>
                                <input type="hidden" name="oldImageUrl" value="${news.imageUrl}">
                            </div>

                            <div class="mb-3">
                                <label for="shortDescription" class="form-label">Short Description</label>
                                <textarea class="form-control" id="shortDescription" name="shortDescription" rows="3">${news.shortDescription}</textarea>
                            </div>

                            <div class="mb-3">
                                <label for="category" class="form-label">Category</label>
                                <select class="form-control" id="category" name="category">
                                    <option value="Công nghệ" ${news.category == 'Công nghệ' ? 'selected' : ''}>Công nghệ</option>
                                    <option value="Sản phẩm mới" ${news.category == 'Sản phẩm mới' ? 'selected' : ''}>Sản phẩm mới</option>
                                    <option value="Khuyến mãi" ${news.category == 'Khuyến mãi' ? 'selected' : ''}>Khuyến mãi</option>
                                    <option value="Hướng dẫn" ${news.category == 'Hướng dẫn' ? 'selected' : ''}>Hướng dẫn</option>
                                    <option value="Tin tức thị trường" ${news.category == 'Tin tức thị trường' ? 'selected' : ''}>Tin tức thị trường</option>
                                    <option value="Đánh giá" ${news.category == 'Đánh giá' ? 'selected' : ''}>Đánh giá</option>
                                    <option value="Sự kiện" ${news.category == 'Sự kiện' ? 'selected' : ''}>Sự kiện</option>
                                    <option value="Bảo mật" ${news.category == 'Bảo mật' ? 'selected' : ''}>Bảo mật</option>
                                    <option value="Thủ thuật" ${news.category == 'Thủ thuật' ? 'selected' : ''}>Thủ thuật</option>
                                    <option value="Khác" ${news.category == 'Khác' ? 'selected' : ''}>Khác</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="author" class="form-label">Author</label>
                                <input type="text" class="form-control" id="author" name="author" value="${news.author}">
                            </div>
                            <div class="mb-3">
                                <label for="status" class="form-label">Status</label>
                                <select class="form-control" id="status" name="status">
                                    <option value="Published" ${news.status == 'Published' ? 'selected' : ''}>Published</option>
                                    <option value="Draft" ${news.status == 'Draft' ? 'selected' : ''}>Draft</option>
                                    <option value="Hidden" ${news.status == 'Hidden' ? 'selected' : ''}>Hidden</option>
                                </select>
                            </div>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save Changes
                                </button>
                                <a href="manager-news" class="btn btn-secondary">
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
            function validateImageUrl(input) {
                const url = input.value.trim();
                const errorDiv = document.getElementById('imageUrlError');
                
                if (url === '') {
                    errorDiv.style.display = 'none';
                    input.setCustomValidity('');
                    return true;
                }
                
                try {
                    new URL(url);
                    if (url.toLowerCase().match(/\.(jpg|jpeg|png|gif|bmp|webp)$/)) {
                        errorDiv.style.display = 'none';
                        input.setCustomValidity('');
                        return true;
                    } else {
                        throw new Error('Invalid image format');
                    }
                } catch (e) {
                    errorDiv.style.display = 'block';
                    input.setCustomValidity('Invalid image URL');
                    return false;
                }
            }

            function validateForm() {
                const imageUrl = document.getElementById('imageUrl');
                return validateImageUrl(imageUrl);
            }

            document.getElementById('imageFile').addEventListener('change', function(event) {
                const [file] = event.target.files;
                if (file) {
                    let preview = document.getElementById('previewImage');
                    if (!preview) {
                        preview = document.createElement('img');
                        preview.id = 'previewImage';
                        preview.style.maxWidth = '200px';
                        preview.style.maxHeight = '200px';
                        preview.className = 'mt-2';
                        event.target.parentNode.appendChild(preview);
                    }
                    preview.src = URL.createObjectURL(file);
                    preview.style.display = 'block';
                }
            });
        </script>
    </body>
</html> 
