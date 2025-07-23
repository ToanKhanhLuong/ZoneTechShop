<%-- 
    Document   : NewsDetail
    Created on : Jun 17, 2025, 10:00:00 PM
    Author     : Your Name
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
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
        <!-- Custom styles -->
        <style>
            body {
                font-family: Arial, sans-serif;
                line-height: 1.6;
                color: #333;
                font-size: 1.25rem;
            }

            .container {
                max-width: 1200px;
                margin-top: 10px;
            }

            /* Tạo một container cho bố cục hai cột */
            .news-detail-container {
                display: flex;
                flex-wrap: wrap;
                gap: 30px;
            }

            /* Phần chi tiết tin tức (bên trái) */
            .news-detail-card {
                flex: 3;
                border: 1px solid #e0e0e0;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
                padding: 30px;
                background-color: #fff;
            }

            /* Phần sidebar (bên phải) */
            .sidebar {
                flex: 1;
                background-color: #fff;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
                padding: 30px;
                border-radius: 8px;
            }

            /* Các phần tử tiêu đề và nội dung tin tức */
            .news-title {
                color: #333;
                font-size: 2.7em;
                margin-bottom: 15px;
            }

            .news-meta {
                color: #777;
                font-size: 1.15em;
                margin-bottom: 20px;
                border-bottom: 1px solid #eee;
                padding-bottom: 10px;
            }

            .news-image {
                max-width: 100%;
                height: auto;
                border-radius: 5px;
                margin-bottom: 25px;
            }

            .news-content {
                font-size: 1.22em;
                margin-bottom: 25px;
            }

            .news-category {
                font-style: italic;
                color: #555;
                margin-top: 20px;
                padding-top: 15px;
                border-top: 1px solid #eee;
                font-size: 1.15em;
            }

            .back-button {
                margin-top: 30px;
            }

            /* Sidebar font size lớn hơn */
            .sidebar-newsbox h2, .sidebar-newsbox .h5 {
                font-size: 1.35em !important;
                font-weight: bold;
            }

            .sidebar-newsbox ul, .sidebar-newsbox li, .sidebar-newsbox a, .sidebar-newsbox .flex-grow-1 {
                font-size: 1.05em !important;
            }

            .sidebar-newsbox img {
                width: 38px !important;
                height: 38px !important;
            }

            @media (max-width: 768px) {
                .news-detail-container {
                    flex-direction: column;
                }
            }
        </style>
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->
        
        <!-- Nút quay lại trang chủ -->
<div class="container mx-auto px-4 mt-6 mb-2 flex justify-start">
    <a href="HomePage.jsp" class="inline-flex items-center px-8 py-4 bg-blue-600 hover:bg-blue-700 text-white rounded-xl font-bold text-2xl shadow-lg transition-all duration-200">
        <i class="fa fa-arrow-left mr-3"></i>Quay lại trang chủ
    </a>
</div>

        <div class="container-fluid px-5" style="max-width:1600px; margin:0 auto; padding-top: 30px;">
            <div class="news-detail-container">
                <!-- Main News Content (left side) -->
                <c:choose>
                    <c:when test="${news != null}">
                        
                        <div class="news-detail-card">
                            <h1 class="news-title">${news.title}</h1>
                            <div class="news-meta">
                                Created: ${news.createdAt} | Last Updated: ${news.updatedAt} |
                            </div>
                            <c:if test="${not empty news.image}">
                                <img src="${news.image}" alt="News Image" class="news-image">
                            </c:if>
                            <div class="news-content">
                                ${news.content}
                            </div>
                            <c:if test="${not empty news.categoryName}">
                                <p class="news-category">Category: ${news.categoryName}</p>
                            </c:if>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:choose>
                            <c:when test="${not empty listNews}">
                                <div class="news-detail-card">
                                    <h1 class="news-title">${listNews[0].title}</h1>
                                    <div class="news-meta">
                                        Created: ${listNews[0].createdAt} | Last Updated: ${listNews[0].updatedAt} |
                                    </div>
                                    <c:if test="${not empty listNews[0].image}">
                                        <img src="${listNews[0].image}" alt="News Image" class="news-image">
                                    </c:if>
                                    <div class="news-content">
                                        ${listNews[0].content}
                                    </div>
                                    <c:if test="${not empty listNews[0].categoryName}">
                                        <p class="news-category">Category: ${listNews[0].categoryName}</p>
                                    </c:if>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-danger" role="alert">
                                    News not found or an error occurred.
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </c:otherwise>
                </c:choose>

                <!-- Sidebar (right side) -->
                <div class="sidebar">
                    <!-- Danh Mục Tin Tức -->
                    <div class="category-box">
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

                    <!-- Tin Tức Mới Nhất -->
                    <div class="latest-news-box">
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

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->
        <style>
    /* Tạo khoảng cách giữa các box */
    .sidebar {
        display: flex;
        flex-direction: column;
        gap: 30px;
    }

    /* Box cho Danh Mục Tin Tức */
    .category-box {
        background-color: #fff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    /* Box cho Tin Tức Mới Nhất */
    .latest-news-box {
        background-color: #fff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    /* Điều chỉnh layout tin tức */
    .new-news-card img {
        width: 100%;
        height: auto;
    }

    .new-news-card h3,
    .news-mini-title {
        font-size: 1.18em !important;
        font-weight: 700 !important;
    }
    .new-news-card p,
    .news-mini-date {
        font-size: 1.05em !important;
        font-weight: 500 !important;
    }

    /* Điều chỉnh khi màn hình nhỏ */
    @media (max-width: 768px) {
        .sidebar {
            flex-direction: column;
        }
    }
    .category-box span,
    .category-box .font-semibold {
        font-size: 1.13em !important;
        font-weight: 600 !important;
    }
    .category-box h2 {
        font-size: 1.5em !important;
        font-weight: 800 !important;
    }
    .category-box img,
    .category-box .w-16.h-16 {
        width: 72px !important;
        height: 72px !important;
        min-width: 72px !important;
        min-height: 72px !important;
    }
</style>

    </body>
</html>
