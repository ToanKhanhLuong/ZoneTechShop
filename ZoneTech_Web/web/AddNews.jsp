<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add New News</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
        <style>
            :root {
                --primary-color: #D10024;
                --primary-hover: #a8001a;
                --secondary-color: #0f172a;
                --secondary-light: #1e293b;
                --accent-color: #ff3b3f;
                --accent-light: #ffb3b5;
                --text-primary: #0f172a;
                --text-secondary: #64748b;
                --text-muted: #94a3b8;
                --bg-primary: #ffffff;
                --bg-secondary: #f8fafc;
                --bg-tertiary: #f1f5f9;
                --border-color: #e2e8f0;
                --border-light: #f1f5f9;
                --success: #10b981;
                --warning: #f59e0b;
                --danger: #ef4444;
                --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
                --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
                --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
                --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
            }

            body {
                font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
                background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                color: var(--text-primary);
                line-height: 1.6;
                min-height: 100vh;
            }

            .sidebar {
                position: fixed;
                top: 0;
                left: 0;
                height: 100vh;
                width: 280px;
                background: linear-gradient(180deg, var(--secondary-color) 0%, var(--secondary-light) 100%);
                padding: 0;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                box-shadow: var(--shadow-xl);
                z-index: 1000;
                overflow-y: auto;
            }

            .sidebar-header {
                padding: 24px 20px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                background: rgba(0, 0, 0, 0.2);
            }

            .sidebar-header h3 {
                color: var(--bg-primary);
                font-size: 1.25rem;
                font-weight: 700;
                margin: 0;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .sidebar-header .header-icon {
                width: 32px;
                height: 32px;
                background: var(--primary-color);
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 16px;
            }

            .sidebar-nav {
                padding: 20px 0;
            }

            .sidebar-nav a {
                display: flex;
                align-items: center;
                gap: 12px;
                color: rgba(255, 255, 255, 0.8);
                text-decoration: none;
                padding: 12px 20px;
                margin: 2px 16px;
                border-radius: 8px;
                transition: all 0.2s ease;
                font-weight: 500;
                position: relative;
            }

            .sidebar-nav a:hover {
                background: rgba(255, 255, 255, 0.1);
                color: var(--bg-primary);
                transform: translateX(4px);
            }

            .sidebar-nav a.active {
                background: var(--primary-color);
                color: var(--bg-primary);
                box-shadow: var(--shadow-md);
            }

            .sidebar i {
                margin-right: 10px;
            }

            .form-container {
                max-width: 900px;
                min-width: 400px;
                margin: 56px auto 0 auto;
                padding: 44px 48px 40px 48px;
                background: #fff;
                border-radius: 18px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.10);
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
                <div class="sidebar" id="sidebar">
                    <div class="sidebar-header">
                        <h3>
                            <div class="header-icon">
                                <i class="fas fa-newspaper"></i>
                            </div>
                            News Manager
                        </h3>
                    </div>
                    <nav class="sidebar-nav">
                        <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 3}">
                            <a href="add-news" class="active"><i class="fas fa-plus"></i> Thêm tin tức mới</a>
                            <a href="manager-news"><i class="fas fa-list"></i> Danh sách tin tức</a>
                            <a href="add-news-category"><i class="fas fa-folder-plus mr-2"></i> Thêm danh mục
                                mới</a>
                            <a href="category-list"><i class="fas fa-list"></i> Danh sách danh mục</a>
                            <a href="discount-management">
                                <i class="fas fa-percentage"></i>
                                Quản Lí Discount
                            </a>
                            <a href="banner-management" >
                                <i class="fas fa-image"></i>
                                Quản lí Banner
                            </a>
                            <a href="LoginControl?service=logout"><i class="fas fa-home mr-2"></i> Về trang chủ</a>

                        </c:if>
                    </nav>
                </div>

                <!-- Main Content -->
                <div class="flex-1 p-8" style="margin-left:280px;">
                    <div class="form-container">
                        <h2 class="mb-4 text-center" style="font-size:2rem;font-weight:700;letter-spacing:0.5px;">
                            <i class="fa fa-plus"
                               style="font-size: 22px; background-color: #007bff; color: white; padding: 7px; border-radius: 7px;"></i>
                            Add New News
                        </h2>


                        <!-- Error Message -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${errorMessage}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"
                                        aria-label="Close"></button>
                            </div>
                        </c:if>

                        <c:if test="${sessionScope.acc != null && sessionScope.acc.role_id == 3}">
                            <form action="add-news" method="post" enctype="multipart/form-data">
                                <!-- Basic News Information -->
                                <div class="mb-3">
                                    <label for="title" class="form-label required">Title</label>
                                    <input type="text" class="form-control" id="title" name="title" required>
                                </div>

                                <div class="mb-3">
                                    <label for="content" class="form-label required">Content</label>
                                    <textarea class="form-control" id="content" name="content" rows="8"
                                              required></textarea>
                                </div>

                                <div class="mb-3">
                                    <label for="imageFile" class="form-label">Image</label>
                                    <input type="file" class="form-control" id="imageFile" name="imageFile"
                                           accept="image/*" onchange="previewImage(event)">
                                    <img id="imagePreview" src="#" alt="Image Preview"
                                         style="display:none; max-width: 300px; margin-top: 10px;" />
                                </div>

                                <div class="mb-3">
                                    <label for="newsCategoryID" class="form-label">Category</label>
                                    <select class="form-control" id="newsCategoryID" name="newsCategoryID">
                                        <c:forEach items="${categories}" var="category">
                                            <option value="${category.newsCategoryID}">${category.categoryName}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label for="authorID" class="form-label">Author ID</label>
                                    <input type="number" class="form-control" id="authorID" name="authorID"
                                           value="1" min="1">
                                </div>

                                <div class="mb-3">
                                    <label for="status" class="form-label">Status</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="1">Active</option>
                                        <option value="0" selected>Inactive</option>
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
                        </c:if>
                        <c:if test="${sessionScope.acc == null || sessionScope.acc.role_id != 3}">
                            <div class="alert alert-danger mt-4">Bạn không có quyền truy cập chức năng này.</div>
                        </c:if>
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
                                                    reader.onload = function (e) {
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