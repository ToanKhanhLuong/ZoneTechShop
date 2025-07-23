<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    StringBuilder queryString = new StringBuilder();
    java.util.Enumeration<String> paramNames = request.getParameterNames();
    while (paramNames.hasMoreElements()) {
        String param = paramNames.nextElement();
        if (!"page".equals(param)) {
            String[] values = request.getParameterValues(param);
            for (String value : values) {
                queryString.append("&").append(param).append("=").append(java.net.URLEncoder.encode(value, "UTF-8"));
            }
        }
    }
    String queryStringStr = queryString.toString();
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title>ZoneTech</title>

        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>

        <!-- nouislider -->
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css"/>

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css"> 

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
        
        
        
    <title>Tin tức mới nhất</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Roboto', sans-serif; }
        .news-card-hover { transition: transform 0.3s, box-shadow 0.3s; }
        .news-card-hover:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.15); }
        .category-count-badge { background: #e0e7ff; color: #3b82f6; padding: 0.1rem 0.4rem; border-radius: 9999px; font-size: 0.75rem; font-weight: 500; }
        .new-news-card img { height: 80px; }

        /* Tăng kích thước form tìm kiếm */
        #searchForm label,
        #searchForm span {
            font-size: 1.3rem !important;
        }
        #searchForm input[type="text"],
        #searchForm input[type="date"] {
            font-size: 1.2rem;
            padding: 0.75rem 1rem;
            height: 3rem;
        }
        #searchForm .form-checkbox {
            width: 1.5rem;
            height: 1.5rem;
        }
        #searchForm button[type="submit"] {
            font-size: 1.2rem;
            padding: 0.75rem 2rem;
            height: 3rem;
        }
        /* Tăng kích thước danh mục tin tức và tin tức mới nhất */
        .sidebar-news-block h2 {
            font-size: 2rem;
        }
        .sidebar-news-block ul li,
        .sidebar-news-block .font-semibold,
        .sidebar-news-block .flex-grow {
            font-size: 1.2rem;
        }
        .sidebar-news-block img,
        .sidebar-news-block .w-16,
        .sidebar-news-block .h-16 {
            width: 4.5rem !important;
            height: 4.5rem !important;
        }
        .sidebar-news-block .p-3 {
            padding: 1.2rem !important;
        }
        .sidebar-news-block .new-news-card h3 {
            font-size: 1.1rem;
        }
        .sidebar-news-block .new-news-card img {
            height: 6rem !important;
        }
        .sidebar-news-block .p-8 {
            padding: 2.5rem !important;
        }
        /* Tăng mạnh kích thước Tin Tức Mới Nhất */
        .sidebar-news-block .new-news-card img {
            height: 8rem !important;
            width: 8rem !important;
            max-width: 100%;
            object-fit: cover;
        }
        .sidebar-news-block .new-news-card h3 {
            font-size: 1.35rem;
            font-weight: bold;
            margin-top: 0.5rem;
        }
        .sidebar-news-block .new-news-card p {
            font-size: 1.1rem;
            margin-top: 0.3rem;
        }
        .sidebar-news-block .new-news-card {
            padding: 1.5rem !important;
        }
        .sidebar-news-block .grid {
            gap: 2rem !important;
        }
    </style>
</head>
<body class="bg-gray-100">
<jsp:include page="HomePage/Header.jsp" />


<!-- Nút quay lại trang chủ -->
<div class="container mx-auto px-4 mt-6 mb-2 flex justify-start">
    <a href="productList" class="inline-flex items-center px-8 py-4 bg-blue-600 hover:bg-blue-700 text-white rounded-xl font-bold text-2xl shadow-lg transition-all duration-200">
        <i class="fa fa-arrow-left mr-3"></i>Quay lại trang chủ
    </a>
</div>

<h1 class="text-3xl font-extrabold text-center my-12 text-gray-800">
    <span class="text-blue-600">📰</span> Tin tức mới nhất
</h1>

<div class="container mx-auto px-4 mb-10">
    <form action="news-list" method="get" id="searchForm" class="bg-white p-6 rounded-xl shadow-lg flex flex-col gap-4">
        <div class="flex flex-col gap-3">
            <label for="title-search" class="text-lg font-semibold text-gray-700">Tìm kiếm tiêu đề:</label>
            <input type="text" id="title-search" name="title" value="${param.title}" placeholder="Tìm tin tức bạn muốn xem..." class="border border-gray-300 px-4 py-2 rounded-lg w-full text-lg focus:ring-blue-500 focus:border-blue-500 transition duration-200 ease-in-out">
        </div>
        <div class="flex flex-col gap-2">
            <span class="text-lg font-semibold text-gray-700">Lọc theo danh mục:</span>
            <div class="flex flex-wrap gap-x-4 gap-y-2">
                <c:forEach var="c" items="${categories}">
                    <label class="flex items-center gap-1 text-gray-700 text-lg cursor-pointer">
                        <input type="checkbox" name="categoryID" value="${c.newsCategoryID}" <c:if test="${selectedCategories != null && selectedCategories.contains(c.newsCategoryID.toString())}">checked</c:if> class="form-checkbox h-5 w-5 text-blue-600 rounded">
                        <span>${c.categoryName}</span>
                    </label>
                </c:forEach>
            </div>
        </div>
        <div class="flex flex-col gap-2">
            <span class="text-lg font-semibold text-gray-700">Lọc theo ngày tạo:</span>
            <div class="flex flex-col sm:flex-row gap-3 items-center w-full">
                <input type="date" name="createdFrom" value="${param.createdFrom}" class="border border-gray-300 px-4 py-2 rounded-lg text-lg w-full sm:w-1/2">
                <span class="text-lg font-semibold text-gray-700">đến</span>
                <input type="date" name="createdTo" value="${param.createdTo}" class="border border-gray-300 px-4 py-2 rounded-lg text-lg w-full sm:w-1/2">
            </div>
        </div>
        <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 w-fit text-lg font-semibold transition duration-300 ease-in-out shadow-md">Tìm kiếm</button>
    </form>
</div>

<c:if test="${fn:length(listNews) == 0}">
    <div class="text-center py-10 text-2xl text-red-600 font-medium">Không có tin tức nào được tìm thấy.</div>
</c:if>

<div class="container mx-auto px-4 pb-12">
    <div class="flex flex-col lg:flex-row lg:space-x-8">
        <div class="w-full lg:w-3/4 px-0 lg:px-4">
            <div class="grid gap-10 grid-cols-1 md:grid-cols-2 lg:grid-cols-2 xl:grid-cols-2">
                <c:forEach var="n" items="${listNews}">
                    <div class="bg-white rounded-xl shadow-lg overflow-hidden news-card-hover">
                        <img src="${n.image}" alt="${n.title}" class="w-full h-64 object-cover">
                        <div class="p-6">
                            <h2 class="text-2xl font-bold text-gray-800 mb-2">${n.title}</h2>
                            <p class="text-sm text-gray-500 mb-3">
                                <fmt:formatDate value="${n.createdAt}" pattern="dd/MM/yyyy" />
                            </p>
                            <a href="newsdetail?newsId=${n.newsID}" class="text-blue-600 hover:text-blue-800 mt-2 inline-block font-semibold">Đọc thêm &rarr;</a>
                        </div>
                    </div>
                </c:forEach>
            </div>
            <!-- PHÂN TRANG -->
            <c:if test="${totalPages > 1}">
                <div class="flex justify-center mt-8">
                    <c:if test="${currentPage > 1}">
                        <a href="news-list?page=${currentPage - 1}<%=queryStringStr%>"
                           class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 mr-2">
                            <i class="fa fa-chevron-left mr-1"></i>Trước
                        </a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <a href="news-list?page=${i}<%=queryStringStr%>"
                           class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 mr-2 ${i == currentPage ? 'bg-blue-800' : ''}">
                            ${i}
                        </a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="news-list?page=${currentPage + 1}<%=queryStringStr%>"
                           class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                            Tiếp theo<i class="fa fa-chevron-right ml-1"></i>
                        </a>
                    </c:if>
                </div>
            </c:if>
        </div>
        <div class="w-full lg:w-1/4 px-0 lg:px-4 mt-8 lg:mt-0">
            <div class="bg-white shadow-md rounded-lg p-8 mb-8 sidebar-news-block">
                <h2 class="text-2xl font-bold text-gray-800 mb-4">Danh Mục Tin Tức</h2>
                <ul class="space-y-4">
                    <c:forEach var="cat" items="${categories}">
                        <li>
                            <a href="news-list?categoryID=${cat.newsCategoryID}" class="flex items-center gap-4 p-3 rounded-lg hover:bg-gray-50 transition duration-200">
                                <c:choose>
                                    <c:when test="${not empty cat.image}">
                                        <img src="${cat.image}" alt="${cat.categoryName}" class="w-16 h-16 object-cover rounded shadow-sm">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="w-16 h-16 flex items-center justify-center bg-blue-100 text-blue-600 rounded text-xl font-bold">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z" />
                                            </svg>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <span class="font-semibold text-base flex-grow">${cat.categoryName}</span>
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>
            <div class="bg-white shadow-md rounded-lg p-8 mb-8 sidebar-news-block">
                <h2 class="text-2xl font-bold text-gray-800 mb-4">Tin Tức Mới Nhất</h2>
                <div class="grid grid-cols-2 gap-6">
                    <c:forEach var="newsItem" items="${listNews}" begin="0" end="3">
                        <a href="newsdetail?newsId=${newsItem.newsID}" class="group flex flex-col items-center bg-gray-50 rounded-lg p-3 hover:shadow-md transition duration-200 new-news-card">
                            <img src="${newsItem.image}" alt="${newsItem.title}" class="w-full h-28 object-cover rounded-md mb-2">
                            <div class="text-center">
                                <h3 class="text-base font-semibold text-gray-800 group-hover:text-blue-700 line-clamp-2">${newsItem.title}</h3>
                                <p class="text-gray-500 text-xs mt-1"><fmt:formatDate value="${newsItem.createdAt}" pattern="dd/MM/yyyy" /></p>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="HomePage/Footer.jsp" />
</body>
</html> 