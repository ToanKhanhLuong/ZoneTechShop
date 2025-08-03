<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% StringBuilder queryString = new StringBuilder();
    java.util.Enumeration<String> paramNames
            = request.getParameterNames();
    while (paramNames.hasMoreElements()) {
        String param = paramNames.nextElement();
        if (!"page".equals(param)) {
            String[] values = request.getParameterValues(param);
            for (String value : values) {
                queryString.append("&").append(param).append("=").append(java.net.URLEncoder.encode(value,
                        "UTF-8"));
            }
        }
    }
    String queryStringStr = queryString.toString();
%>

<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản Lý Tin Tức</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap"
              rel="stylesheet">
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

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
                font-family: 'Roboto', 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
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

            /* Hiệu ứng hover cho bảng */
            .table-row-hover:hover {
                background-color: #f9fafb;
                transform: scale(1.02);
                transition: transform 0.2s ease-in-out;
            }

            /* Hiệu ứng hover cho các nút hành động */
            .action-button:hover {
                color: #1D4ED8;
                text-decoration: underline;
                cursor: pointer;
            }

            /* Hiển thị hình ảnh tin tức */
            .news-image {
                width: 80px;
                height: 80px;
                object-fit: cover;
                border-radius: 8px;
                border: 2px solid #e5e7eb;
            }

            /* Thêm viền và bo tròn cho tiêu đề bảng */
            .table-header {
                background-color: #E5E7EB;
                color: #111827;
                font-weight: 600;
            }

            /* CSS cho Popover */
            .news-popover {
                visibility: hidden;
                opacity: 0;
                position: fixed;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                background-color: white;
                border-radius: 8px;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
                padding: 25px;
                z-index: 1000;
                max-width: 600px;
                max-height: 80vh;
                overflow-y: auto;
                transition: opacity 0.3s ease-in-out, visibility 0.3s ease-in-out;
                display: flex;
                flex-direction: column;
            }

            .news-popover-header {
                font-size: 1.5rem;
                font-weight: bold;
                margin-bottom: 15px;
                color: #333;
                border-bottom: 1px solid #eee;
                padding-bottom: 10px;
            }

            .news-popover-content {
                font-size: 1rem;
                color: #555;
                line-height: 1.6;
                white-space: pre-wrap;
                max-height: 300px;
                overflow-y: auto;
            }

            .popover-close-btn {
                position: absolute;
                top: 10px;
                right: 15px;
                background: none;
                border: none;
                font-size: 1.8rem;
                cursor: pointer;
                color: #aaa;
                transition: color 0.2s;
            }

            .popover-close-btn:hover {
                color: #333;
            }

            /* Lớp phủ nền */
            .popover-overlay {
                visibility: hidden;
                opacity: 0;
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.5);
                z-index: 999;
                transition: opacity 0.3s ease-in-out, visibility 0.3s ease-in-out;
            }

            .popover-overlay.visible,
            .news-popover.visible {
                visibility: visible;
                opacity: 1;
            }

            /* Style cho ô vuông nhỏ hiển thị số lượng tin tức theo danh mục */
            .category-count-badge {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                background-color: #DBEAFE;
                color: #1E40AF;
                font-size: 0.75rem;
                font-weight: 600;
                padding: 0.1rem 0.5rem;
                border-radius: 9999px;
                margin-left: 0.5rem;
                min-width: 24px;
                height: 20px;
            }

            /* Thêm cuộn ngang cho bảng trên màn hình nhỏ */
            .table-responsive {
                overflow-x: auto;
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
                        <a href="add-news"><i class="fas fa-plus"></i> Thêm tin tức
                            mới</a>
                        <a href="manager-news" class="active"><i class="fas fa-list"></i> Danh sách tin
                            tức</a>
                        <a href="add-news-category"><i class="fas fa-folder-plus mr-2"></i> Thêm danh
                            mục mới</a>
                        <a href="category-list"><i class="fas fa-list"></i> Danh sách danh mục</a>
                        <a href="discount-management">
                            <i class="fas fa-percentage"></i>
                            Quản Lí Discount
                        </a>
                        <a href="banner-management" >
                            <i class="fas fa-image"></i>
                            Quản lí Banner
                        </a>
                        <a href="FeedbackProduct?serviceProduct=viewFeedback" >
                            <i class="fas fa-image"></i>
                            Quản lí Feedback Product
                        </a>
                        <a href="ContactManagementServlet?service=list" >
                            <i class="fas fa-image"></i>
                            Contact Us
                        </a>
                        <a href="messenger-chat">
                            <i class="fas fa-comment"></i>
                            Giao tiếp với khách hàng
                        </a>
                        <a href="LoginControl?service=logout"><i class="fas fa-home mr-2"></i> Về trang chủ</a>
                    </c:if>
                </nav>
            </div>
            <!-- Main Content -->
            <div class="flex-1" style="margin-left:280px;">
                <!-- Toàn bộ phần dashboard, form tìm kiếm, bảng, popover, ... -->
                <!-- Bắt đầu nội dung chính -->
                <h1 class="text-4xl font-extrabold text-center my-12 text-gray-800">
                    <i class="fas fa-newspaper text-blue-600 mr-3"></i>Quản lý tin tức
                </h1>
                <!-- Dashboard Statistics -->
                <div
                    class="container mx-auto mb-10 p-6 bg-white rounded-xl shadow-lg grid grid-cols-1 md:grid-cols-3 gap-6 text-center">
                    <div
                        class="bg-blue-50 border-l-4 border-blue-500 text-blue-800 p-4 rounded-lg flex flex-col items-center justify-center">
                        <p class="text-3xl font-bold">${fn:length(listNews)}</p>
                        <p class="text-lg font-semibold">Tổng số tin tức</p>
                    </div>
                    <div
                        class="bg-green-50 border-l-4 border-green-500 text-green-800 p-4 rounded-lg flex flex-col items-center justify-center">
                        <p class="text-3xl font-bold">
                            <c:set var="activeCount" value="0" />
                            <c:forEach var="news" items="${listNews}">
                                <c:if test="${news.status == 1}">
                                    <c:set var="activeCount" value="${activeCount + 1}" />
                                </c:if>
                            </c:forEach>
                            ${activeCount}
                        </p>
                        <p class="text-lg font-semibold">Tin tức hoạt động</p>
                    </div>
                    <div
                        class="bg-red-50 border-l-4 border-red-500 text-red-800 p-4 rounded-lg flex flex-col items-center justify-center">
                        <p class="text-3xl font-bold">
                            <c:set var="inactiveCount" value="0" />
                            <c:forEach var="news" items="${listNews}">
                                <c:if test="${news.status == 0}">
                                    <c:set var="inactiveCount" value="${inactiveCount + 1}" />
                                </c:if>
                            </c:forEach>
                            ${inactiveCount}
                        </p>
                        <p class="text-lg font-semibold">Tin tức ẩn</p>
                    </div>
                </div>
                <!-- Success/Error Messages -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="container mx-auto mb-6">
                        <div
                            class="alert-success border border-green-400 text-green-700 px-4 py-3 rounded flex items-center bg-green-100">
                            <i class="fas fa-check-circle mr-2"></i>
                            ${sessionScope.successMessage}
                            <button type="button" class="ml-auto text-green-700 hover:text-green-900"
                                    onclick="this.parentElement.remove()">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                    <% session.removeAttribute("successMessage"); %>
                </c:if>
                <c:if test="${not empty sessionScope.errorMessage}">
                    <div class="container mx-auto mb-6">
                        <div
                            class="alert-error border border-red-400 text-red-700 px-4 py-3 rounded flex items-center bg-red-100">
                            <i class="fas fa-exclamation-circle mr-2"></i>
                            ${sessionScope.errorMessage}
                            <button type="button" class="ml-auto text-red-700 hover:text-red-900"
                                    onclick="this.parentElement.remove()">
                                <i class="fas fa-times"></i>
                            </button>
                        </div>
                    </div>
                    <% session.removeAttribute("errorMessage");%>
                </c:if>
                <!-- Phần còn lại giữ nguyên như cũ (form, bảng, popover, script) -->
                <div class="container mx-auto px-4 mb-10 flex flex-col lg:flex-row lg:gap-8">
                    <!-- Left Column - Search Form -->
                    <div class="lg:w-1/3 mb-8 lg:mb-0">
                        <form method="post" action="manager-news"
                              class="bg-white p-6 rounded-xl shadow-lg flex flex-col gap-4">
                            <div class="flex flex-col gap-3">
                                <label for="title-search"
                                       class="text-base font-semibold text-gray-700">Tìm kiếm tiêu
                                    đề:</label>
                                <input type="text" id="title-search" name="title" value="${param.title}"
                                       placeholder="Tìm tin tức bạn muốn xem..."
                                       class="border border-gray-300 px-4 py-2 rounded-lg w-full text-base focus:ring-blue-500 focus:border-blue-500 transition duration-200 ease-in-out">
                            </div>

                            <div class="flex flex-col gap-3">
                                <label for="content-search"
                                       class="text-base font-semibold text-gray-700">Tìm kiếm nội
                                    dung:</label>
                                <input type="text" id="content-search" name="content"
                                       value="${param.content}" placeholder="Tìm trong nội dung..."
                                       class="border border-gray-300 px-4 py-2 rounded-lg w-full text-base focus:ring-blue-500 focus:border-blue-500 transition duration-200 ease-in-out">
                            </div>

                            <div class="flex flex-col gap-2">
                                <span class="text-base font-semibold text-gray-700">Lọc theo danh
                                    mục:</span>
                                <div class="flex flex-wrap gap-x-4 gap-y-2">
                                    <c:forEach var="category" items="${categories}">
                                        <label
                                            class="flex items-center gap-1 text-gray-700 text-sm cursor-pointer">
                                            <input type="checkbox" name="categoryID"
                                                   value="${category.newsCategoryID}" <c:if
                                                       test="${selectedCategories != null && selectedCategories.contains(category.newsCategoryID.toString())}">
                                                       checked
                                                   </c:if>
                                                   class="form-checkbox h-4 w-4 text-blue-600 rounded">
                                            <span>${category.categoryName}</span>
                                            <span class="category-count-badge">
                                                <c:set var="categoryCount" value="0" />
                                                <c:forEach var="news" items="${listNews}">
                                                    <c:if
                                                        test="${news.newsCategoryID == category.newsCategoryID}">
                                                        <c:set var="categoryCount"
                                                               value="${categoryCount + 1}" />
                                                    </c:if>
                                                </c:forEach>
                                                ${categoryCount}
                                            </span>
                                        </label>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="flex flex-col gap-2">
                                <span class="text-base font-semibold text-gray-700">Lọc theo trạng
                                    thái:</span>
                                <select name="status"
                                        class="border border-gray-300 px-4 py-2 rounded-lg text-base w-full">
                                    <option value="">Tất cả</option>
                                    <option value="1" <c:if test="${param.status == '1'}">selected
                                            </c:if>>Hoạt động</option>
                                    <option value="0" <c:if test="${param.status == '0'}">selected
                                            </c:if>>Ẩn</option>
                                </select>
                            </div>

                            <div class="flex flex-col gap-2">
                                <span class="text-base font-semibold text-gray-700">Lọc theo ngày
                                    tạo:</span>
                                <div class="flex flex-col sm:flex-row gap-3 items-center w-full">
                                    <input type="date" name="createdFrom" value="${param.createdFrom}"
                                           class="border border-gray-300 px-4 py-2 rounded-lg text-base w-full sm:w-1/2">
                                    <span class="text-base font-semibold text-gray-700">đến</span>
                                    <input type="date" name="createdTo" value="${param.createdTo}"
                                           class="border border-gray-300 px-4 py-2 rounded-lg text-base w-full sm:w-1/2">
                                </div>
                            </div>

                            <button type="submit"
                                    class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 w-fit text-base font-semibold transition duration-300 ease-in-out shadow-md">
                                <i class="fas fa-search mr-2"></i>Tìm kiếm
                            </button>
                        </form>


                    </div>

                    <!-- Right Column - News Table -->
                    <div class="lg:w-2/3 table-responsive">
                        <table
                            class="w-full table-auto border-collapse rounded-lg shadow-lg overflow-hidden">
                            <thead>
                                <tr class="table-header">
                                    <th class="py-3 px-6 text-left">Tiêu đề</th>
                                    <th class="py-3 px-6 text-left">Ngày tạo</th>
                                    <th class="py-3 px-6 text-left">Hình ảnh</th>
                                    <th class="py-3 px-6 text-left">Danh mục</th>
                                    <th class="py-3 px-6 text-left">Trạng thái</th>
                                    <th class="py-3 px-6 text-left">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="news" items="${listNews}">
                                    <tr class="table-row-hover">
                                        <td class="py-3 px-6 news-title-cell cursor-pointer"
                                            data-news-title="${news.title}"
                                            data-full-content="${news.content}">
                                            ${news.title}
                                        </td>
                                        <td class="py-3 px-6">
                                            <fmt:formatDate value="${news.createdAt}"
                                                            pattern="dd/MM/yyyy" />
                                        </td>
                                        <td class="py-3 px-6">
                                            <img src="${news.image}" alt="${news.title}"
                                                 class="news-image cursor-pointer"
                                                 data-title="${news.title}"
                                                 data-content="${news.content}"
                                                 data-image="${news.image}"
                                                 data-date="<fmt:formatDate value='${news.createdAt}' pattern='dd/MM/yyyy'/>"
                                                 data-category="${news.categoryName}"
                                                 onclick="showNewsDetail(this)"
                                                 onerror="this.src='https://via.placeholder.com/80x80?text=No+Image'" />
                                        </td>
                                        <td class="py-3 px-6">
                                            <span
                                                class="category-count-badge">${news.categoryName}</span>
                                        </td>
                                        <td class="py-3 px-6 whitespace-nowrap">
                                            <span
                                                class="px-2 py-1 rounded-full text-base font-medium ${news.status == 1 ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'}">
                                                ${news.status == 1 ? 'Hoạt động' : 'Ẩn'}
                                            </span>
                                        </td>
                                        <td class="py-3 px-6">
                                            <a href="view-news?id=${news.newsID}"
                                               class="text-blue-600 hover:text-blue-800 action-button mr-3">
                                                <i class="fas fa-eye mr-1"></i>Xem
                                            </a>
                                            <c:if
                                                test="${sessionScope.acc != null && sessionScope.acc.role_id == 3}">
                                                <a href="edit-news?id=${news.newsID}"
                                                   class="text-yellow-600 hover:text-yellow-800 action-button mr-3">
                                                    <i class="fas fa-edit mr-1"></i>Sửa
                                                </a>
                                                <a href="delete-news?id=${news.newsID}"
                                                   onclick="return confirm('Bạn chắc chắn muốn xóa tin tức này?');"
                                                   class="text-red-600 hover:text-red-800 action-button">
                                                    <i class="fas fa-trash mr-1"></i>Xóa
                                                </a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listNews}">
                                    <tr>
                                        <td colspan="6"
                                            class="py-6 px-6 text-center text-gray-500 text-lg">
                                            <i class="fas fa-newspaper text-4xl mb-4 block"></i>
                                            Không tìm thấy tin tức nào.
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>

                        <!-- Pagination -->
                        <c:if test="${not empty listNews}">
                            <div class="flex justify-center mt-6">
                                <c:if test="${currentPage > 1}">
                                    <a href="manager-news?page=${currentPage - 1}<%=queryStringStr%>"
                                       class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 mr-2">
                                        <i class="fas fa-chevron-left mr-1"></i>Trước
                                    </a>
                                </c:if>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <a href="manager-news?page=${i}<%=queryStringStr%>"
                                       class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 mr-2 ${i == currentPage ? 'bg-blue-800' : ''}">
                                        ${i}
                                    </a>
                                </c:forEach>

                                <c:if test="${currentPage < totalPages}">
                                    <a href="manager-news?page=${currentPage + 1}<%=queryStringStr%>"
                                       class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                                        Tiếp theo<i class="fas fa-chevron-right ml-1"></i>
                                    </a>
                                </c:if>
                            </div>
                        </c:if>
                    </div>
                </div>
                <!-- Popover Overlay and Content -->
                <div id="newsPopoverOverlay" class="popover-overlay"></div>
                <div id="newsPopover" class="news-popover">
                    <button id="closePopoverBtn" class="popover-close-btn">&times;</button>
                    <h3 id="popoverTitle" class="news-popover-header"></h3>
                    <div id="popoverContent" class="news-popover-content"></div>
                </div>
                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        const newsTitleCells = document.querySelectorAll('.news-title-cell');
                        const newsPopover = document.getElementById('newsPopover');
                        const popoverTitle = document.getElementById('popoverTitle');
                        const popoverContent = document.getElementById('popoverContent');
                        const closePopoverBtn = document.getElementById('closePopoverBtn');
                        const popoverOverlay = document.getElementById('newsPopoverOverlay');

                        // Click để mở popover
                        newsTitleCells.forEach(cell => {
                            cell.addEventListener('click', function () {
                                const title = this.getAttribute('data-news-title');
                                const fullContent = this.getAttribute('data-full-content');

                                if (title && fullContent) {
                                    popoverTitle.textContent = title;
                                    popoverContent.textContent = fullContent;

                                    // Hiển thị popover và overlay
                                    newsPopover.classList.add('visible');
                                    popoverOverlay.classList.add('visible');
                                    document.body.style.overflow = 'hidden';
                                }
                            });
                        });

                        // Đóng popover khi click nút đóng
                        closePopoverBtn.addEventListener('click', function () {
                            newsPopover.classList.remove('visible');
                            popoverOverlay.classList.remove('visible');
                            document.body.style.overflow = '';
                        });

                        // Đóng popover khi click overlay
                        popoverOverlay.addEventListener('click', function () {
                            newsPopover.classList.remove('visible');
                            popoverOverlay.classList.remove('visible');
                            document.body.style.overflow = '';
                        });

                        // Auto-hide alerts after 5 seconds (chỉ áp dụng cho alert-success, alert-error)
                        setTimeout(function () {
                            const alerts = document.querySelectorAll('.alert-success, .alert-error');
                            alerts.forEach(alert => {
                                alert.style.transition = 'opacity 0.5s ease-out';
                                alert.style.opacity = '0';
                                setTimeout(() => alert.remove(), 500);
                            });
                        }, 5000);
                    });
                </script>
            </div>
        </div>
        <div id="newsDetailModal"
             class="fixed inset-0 z-50 flex items-center justify-center bg-black bg-opacity-40 hidden">
            <div class="bg-white rounded-xl shadow-lg max-w-lg w-full p-6 relative">
                <button onclick="closeNewsDetail()"
                        class="absolute top-2 right-4 text-2xl text-gray-400 hover:text-gray-700">&times;</button>
                <img id="modalNewsImage" src="" alt="" class="w-full h-56 object-cover rounded mb-4">
                <h2 id="modalNewsTitle" class="text-2xl font-bold mb-2"></h2>
                <div class="text-gray-500 text-sm mb-2" id="modalNewsDate"></div>
                <div class="mb-2"><span
                        class="inline-block bg-blue-100 text-blue-700 px-3 py-1 rounded-full text-xs"
                        id="modalNewsCategory"></span></div>
                <div id="modalNewsContent" class="text-gray-700"></div>
            </div>
        </div>
        <script>
            function showNewsDetail(img) {
                document.getElementById('modalNewsImage').src = img.dataset.image;
                document.getElementById('modalNewsTitle').textContent = img.dataset.title;
                document.getElementById('modalNewsDate').textContent = 'Ngày tạo: ' + img.dataset.date;
                document.getElementById('modalNewsCategory').textContent = img.dataset.category;
                document.getElementById('modalNewsContent').textContent = img.dataset.content;
                document.getElementById('newsDetailModal').classList.remove('hidden');
            }
            function closeNewsDetail() {
                document.getElementById('newsDetailModal').classList.add('hidden');
            }

            document.addEventListener('DOMContentLoaded', function () {
                var modal = document.getElementById('newsDetailModal');
                modal.addEventListener('click', function (e) {
                    // Nếu click vào chính modal (overlay), chứ không phải nội dung bên trong
                    if (e.target === modal) {
                        closeNewsDetail();
                    }
                });
            });
        </script>
        <style>
            #newsDetailModal .max-w-lg {
                max-height: 90vh;
                overflow-y: auto;
            }
            #modalNewsTitle {
                font-size: 2rem;
            }
            #modalNewsContent {
                font-size: 1.15rem;
                line-height: 1.7;
                max-height: 50vh;
                overflow-y: auto;
            }
            #modalNewsDate, #modalNewsCategory {
                font-size: 1.1rem;
            }
        </style>



    </body>

</html>