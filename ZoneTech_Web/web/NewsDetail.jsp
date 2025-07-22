<%-- 
    Document   : NewsDetail
    Created on : Jun 17, 2025, 10:00:00 PM
    Author     : Your Name
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>News Detail</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <style>
            body {
                font-family: Arial, sans-serif;
                line-height: 1.6;
                color: #333;
            }
            .container {
                max-width: 960px;
                margin-top: 30px;
            }
            .news-detail-card {
                border: 1px solid #e0e0e0;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
                padding: 30px;
                background-color: #fff;
            }
            .news-title {
                color: #333;
                font-size: 2.5em;
                margin-bottom: 15px;
            }
            .news-meta {
                color: #777;
                font-size: 0.9em;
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
                font-size: 1.1em;
                margin-bottom: 25px;
            }
            .news-short-description {
                font-style: italic;
                color: #555;
                margin-top: 20px;
                padding-top: 15px;
                border-top: 1px solid #eee;
            }
            .back-button {
                margin-top: 30px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <c:if test="${news != null}">
                <div class="news-detail-card">
                    <h1 class="news-title">${news.title}</h1>
                    <div class="news-meta">
                        Created: ${news.createdAt} | Last Updated: ${news.updatedAt}
                    </div>
                    <c:if test="${not empty news.imageUrl}">
                        <img src="${news.imageUrl}" alt="News Image" class="news-image">
                    </c:if>
                    <div class="news-content">
                        ${news.content}
                    </div>
                    <c:if test="${not empty news.shortDescription}">
                        <p class="news-short-description">${news.shortDescription}</p>
                    </c:if>
                </div>
            </c:if>
            <c:if test="${news == null}">
                <div class="alert alert-danger" role="alert">
                    News not found or an error occurred.
                </div>
            </c:if>
            <div class="text-center back-button">
                <a href="productList" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Back to News List</a>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 