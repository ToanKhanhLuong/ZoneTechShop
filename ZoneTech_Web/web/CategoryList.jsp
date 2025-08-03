<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Danh sách danh mục</title>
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
                        <a href="add-news-category"><i class="fas fa-folder-plus mr-2"></i> Thêm danh mục mới</a>
                        <a href="category-list" class="active"><i class="fas fa-list"></i> Danh sách danh mục</a>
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
                <h1 class="text-3xl font-bold text-center mb-8">
                    <i class="fas fa-newspaper text-blue-600 mr-3"></i>Danh sách danh mục tin tức
                </h1>
                <div class="bg-white rounded-xl shadow-lg p-6">
                    <table class="w-full table-auto border-collapse rounded-lg shadow-lg overflow-hidden">
                        <thead>
                            <tr class="bg-gray-100 text-gray-700 font-semibold">
                                <th class="py-3 px-6 text-left">Tên danh mục</th>
                                <th class="py-3 px-6 text-left">Mô tả</th>
                                <th class="py-3 px-6 text-left">Hình ảnh</th>
                                <th class="py-3 px-6 text-left">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="category" items="${categories}">
                                <tr class="hover:bg-gray-50">
                                    <td class="py-3 px-6">${category.categoryName}</td>
                                    <td class="py-3 px-6">${category.description}</td>
                                    <td class="py-3 px-6">
                                        <img src="${category.image}" alt="${category.categoryName}"
                                             class="w-16 h-16 object-cover rounded border"
                                             onerror="this.src='https://via.placeholder.com/64x64?text=No+Image'" />
                                    </td>
                                    <td class="py-3 px-6">
                                        <a href="edit-news-category?id=${category.newsCategoryID}"
                                           class="text-yellow-600 hover:text-yellow-800 action-button mr-3">
                                            <i class="fas fa-edit mr-1"></i>Sửa
                                        </a>
                                        <a href="delete-news-category?id=${category.newsCategoryID}"
                                           onclick="return confirm('Có muốn xóa danh mục này?');"
                                           class="text-red-600 hover:text-red-800 action-button">
                                            <i class="fas fa-trash mr-1"></i>Xóa
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty categories}">
                                <tr>
                                    <td colspan="4" class="py-6 px-6 text-center text-gray-500 text-lg">
                                        <i class="fas fa-folder-open text-4xl mb-4 block"></i>
                                        Không có danh mục nào.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>

</html>