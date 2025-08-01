<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Thêm danh mục mới</title>
        <script src="https://cdn.tailwindcss.com"></script>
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
        </style>
    </head>

    <body class="bg-gray-100">
        <div class="flex">
            <!-- Sidebar -->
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
                        <a href="add-news"><i class="fas fa-plus"></i> Thêm tin tức mới</a>
                        <a href="manager-news"><i class="fas fa-list"></i> Danh sách tin tức</a>
                        <a href="add-news-category" class="active"><i class="fas fa-folder-plus mr-2"></i> Thêm danh mục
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
            <div class="flex-1 flex items-center justify-center min-h-screen">
                <div class="max-w-xl w-full bg-white p-8 rounded-xl shadow-lg mt-10 mb-10">
                    <h1 class="text-2xl font-bold mb-6 text-center ">
                        <i class="fas fa-folder-plus text-blue-600 mr-2"></i>Thêm danh mục tin tức mới
                    </h1>
                    <form action="add-news-category" method="post" enctype="multipart/form-data"
                          class="flex flex-col gap-4">
                        <div>
                            <label class="block font-semibold mb-1">Tên danh mục <span
                                    class="text-red-500">*</span></label>
                            <input type="text" name="categoryName" required
                                   class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-blue-500 focus:border-blue-500">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1">Mô tả</label>
                            <textarea name="description" rows="3"
                                      class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-blue-500 focus:border-blue-500"></textarea>
                        </div>
                        <div>
                            <label class="block font-semibold mb-1">Hình ảnh</label>
                            <input type="file" name="imageFile" accept="image/*" id="imageInput"
                                   class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-blue-500 focus:border-blue-500">
                            <img id="imagePreview" src="#" alt="Preview" class="mt-2 rounded shadow max-h-40 hidden" />
                        </div>
                        <button type="submit"
                                class="bg-blue-600 text-white py-2 rounded-lg font-semibold hover:bg-blue-700 transition">
                            <i class="fas fa-plus mr-1"></i>Thêm danh mục
                        </button>
                    </form>
                    <script>
                        document.getElementById('imageInput').addEventListener('change', function (event) {
                            const [file] = event.target.files;
                            const preview = document.getElementById('imagePreview');
                            if (file) {
                                preview.src = URL.createObjectURL(file);
                                preview.classList.remove('hidden');
                            } else {
                                preview.src = '#';
                                preview.classList.add('hidden');
                            }
                        });
                    </script>
                </div>
            </div>
        </div>
    </body>

</html>