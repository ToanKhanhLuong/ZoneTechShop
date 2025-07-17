<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add New News</title>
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
                    <a href="add-news" class="mb-2 active"><i class="fas fa-plus"></i> Add New News</a>
                    <a href="manager-news" class="mb-2"><i class="fas fa-list"></i> News List</a>
                    <a href="view-news" class="mb-2"><i class="fas fa-eye"></i> View News</a>
                    <a href="news-history" class="mb-2"><i class="fas fa-history"></i> News History</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <div class="form-container">
                        <h2 class="mb-4">Add New News</h2>
                        
                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        </c:if>
                        
                        <form action="add-news" method="post" >
                            <!-- Basic News Information -->
                            <div class="mb-3">
                                <label for="title" class="form-label required">Title</label>
                                <input type="text" class="form-control" id="title" name="title" required>
                            </div>

                            <div class="mb-3">
                                <label for="content" class="form-label required">Content</label>
                                <textarea class="form-control" id="content" name="content" rows="8" required></textarea>
                            </div>

                            <div class="mb-3">
                                <label for="imageFile" class="form-label">Image</label>
                                <input type="file" class="form-control" id="imageFile" name="imageFile" accept="image/*" onchange="previewImage(event)">
                                <img id="imagePreview" src="#" alt="Image Preview" style="display:none; max-width: 300px; margin-top: 10px;"/>
                            </div>

                            <div class="mb-3">
                                <label for="shortDescription" class="form-label">Short Description</label>
                                <textarea class="form-control" id="shortDescription" name="shortDescription" rows="3"></textarea>
                            </div>

                            <div class="mb-3">
                                <label for="category" class="form-label">Category</label>
                                <select class="form-control" id="category" name="category">
                                    <option value="Công nghệ">Công nghệ</option>
                                    <option value="Sản phẩm mới">Sản phẩm mới</option>
                                    <option value="Khuyến mãi">Khuyến mãi</option>
                                    <option value="Hướng dẫn">Hướng dẫn</option>
                                    <option value="Tin tức thị trường">Tin tức thị trường</option>
                                    <option value="Đánh giá">Đánh giá</option>
                                    <option value="Sự kiện">Sự kiện</option>
                                    <option value="Bảo mật">Bảo mật</option>
                                    <option value="Thủ thuật">Thủ thuật</option>
                                    <option value="Khác">Khác</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="author" class="form-label">Author</label>
                                <input type="text" class="form-control" id="author" name="author">
                            </div>

                            <div class="mb-3">
                                <label for="status" class="form-label">Status</label>
                                <select class="form-control" id="status" name="status">
                                    <option value="Published">Published</option>
                                    <option value="Draft" selected>Draft</option>
                                    <option value="Hidden">Hidden</option>
                                </select>
                            </div>

                            <div class="d-flex justify-content-between">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save News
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
            function previewImage(event) {
                const input = event.target;
                const preview = document.getElementById('imagePreview');
                if (input.files && input.files[0]) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        preview.src = e.target.result;
                        preview.style.display = 'block';
                    }
                    reader.readAsDataURL(input.files[0]);
                } else {
                    preview.src = '#';
                    preview.style.display = 'none';
                }
            }
        </script>
    </body>
</html> 