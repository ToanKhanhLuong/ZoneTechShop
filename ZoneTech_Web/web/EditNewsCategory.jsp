<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <title>Sửa danh mục tin tức</title>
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
                            <a href="HomePage.jsp"><i class="fas fa-home mr-2"></i> Về trang chủ</a>
                        </c:if>
                    </nav>
                </div>
                <!-- Main Content -->
                <div class="flex-1 flex justify-center items-center min-h-screen" style="margin-left:280px;">
                    <div class="bg-white p-8 rounded-xl shadow-lg w-full max-w-lg">
                        <h1 class="text-2xl font-bold mb-6 text-center text-blue-600">
                            <i class="fas fa-edit mr-2"></i>Sửa danh mục tin tức
                        </h1>
                        <form action="edit-news-category" method="post" enctype="multipart/form-data">
                            <input type="hidden" name="id" value="${category.newsCategoryID}" />
                            <div class="mb-4">
                                <label class="block text-gray-700 font-semibold mb-2">Tên danh mục</label>
                                <input type="text" name="name" value="${category.categoryName}"
                                    class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400"
                                    required />
                            </div>
                            <div class="mb-4">
                                <label class="block text-gray-700 font-semibold mb-2">Mô tả</label>
                                <textarea name="description"
                                    class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400"
                                    rows="3" required>${category.description}</textarea>
                            </div>
                            <div class="mb-4">
                                <label class="block text-gray-700 font-semibold mb-2">Hình ảnh hiện tại</label>
                                <img src="${category.image}" alt="${category.categoryName}"
                                    class="w-24 h-24 object-cover rounded border mb-2"
                                    onerror="this.src='https://via.placeholder.com/96x96?text=No+Image'" />
                                <input type="hidden" name="oldImage" value="${category.image}" />
                            </div>
                            <div class="mb-6">
                                <label class="block text-gray-700 font-semibold mb-2">Chọn hình ảnh mới (nếu muốn thay
                                    đổi)</label>
                                <input type="file" name="image" accept="image/*" class="w-full" />
                            </div>
                            <div class="flex justify-between">
                                <a href="category-list"
                                    class="px-4 py-2 bg-gray-300 text-gray-700 rounded hover:bg-gray-400 transition">Quay
                                    lại</a>
                                <button type="submit"
                                    class="px-6 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 transition font-semibold">
                                    <i class="fas fa-save mr-2"></i>Lưu thay đổi
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </body>

        </html>