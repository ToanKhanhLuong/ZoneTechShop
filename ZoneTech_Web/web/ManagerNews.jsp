<%-- 
    Document   : ManagerNews
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sale Console</title>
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
            .news-table img {
                max-width: 100px;
                height: auto;
            }
            .action-buttons .btn {
                margin: 0 2px;
            }
            .table td {
                vertical-align: middle;
            }
            .content-cell {
                max-width: 200px;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
            .action-buttons {
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                gap: 6px;
                height: 100%;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">Sale Console</h3>
                    <a href="add-news" class="mb-2"><i class="fas fa-plus"></i> Add New News</a>
                    <a href="manager-news" class="mb-2"><i class="fas fa-list"></i> News List</a>
                    <a href="view-news" class="mb-2"><i class="fas fa-eye"></i> View News</a>
                    <a href="news-history" class="mb-2"><i class="fas fa-history"></i> News History</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <h2>News Management</h2>
                    
                    <!-- Success Message -->
                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            ${sessionScope.successMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("successMessage"); %>
                    </c:if>
                    
                    <!-- Error Message -->
                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ${sessionScope.errorMessage}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                        <% session.removeAttribute("errorMessage"); %>
                    </c:if>

                    <div class="mb-3">
                        <!-- Filter Form -->
                        <form method="post" action="manager-news" class="row g-2 align-items-end">
                            <div class="col-auto"><input type="text" name="id" class="form-control" placeholder="ID" value="${param.id}"></div>
                            <div class="col-auto"><input type="text" name="title" class="form-control" placeholder="Title" value="${param.title}"></div>
                            <div class="col-auto"><input type="text" name="content" class="form-control" placeholder="Content" value="${param.content}"></div>
                            <div class="col-auto"><input type="date" name="createdFrom" class="form-control" placeholder="Created From" value="${param.createdFrom}"></div>
                            <div class="col-auto"><input type="date" name="createdTo" class="form-control" placeholder="Created To" value="${param.createdTo}"></div>
                            <div class="col-auto">
                                <select name="category" class="form-control">
                                    <option value="">All Categories</option>
                                    <option value="Công nghệ" ${param.category == 'Công nghệ' ? 'selected' : ''}>Công nghệ</option>
                                    <option value="Sản phẩm mới" ${param.category == 'Sản phẩm mới' ? 'selected' : ''}>Sản phẩm mới</option>
                                    <option value="Khuyến mãi" ${param.category == 'Khuyến mãi' ? 'selected' : ''}>Khuyến mãi</option>
                                    <option value="Hướng dẫn" ${param.category == 'Hướng dẫn' ? 'selected' : ''}>Hướng dẫn</option>
                                    <option value="Tin tức thị trường" ${param.category == 'Tin tức thị trường' ? 'selected' : ''}>Tin tức thị trường</option>
                                    <option value="Đánh giá" ${param.category == 'Đánh giá' ? 'selected' : ''}>Đánh giá</option>
                                    <option value="Sự kiện" ${param.category == 'Sự kiện' ? 'selected' : ''}>Sự kiện</option>
                                    <option value="Bảo mật" ${param.category == 'Bảo mật' ? 'selected' : ''}>Bảo mật</option>
                                    <option value="Thủ thuật" ${param.category == 'Thủ thuật' ? 'selected' : ''}>Thủ thuật</option>
                                    <option value="Khác" ${param.category == 'Khác' ? 'selected' : ''}>Khác</option>
                                </select>
                            </div>
                            <div class="col-auto"><input type="text" name="author" class="form-control" placeholder="Author" value="${param.author}"></div>
                            <div class="col-auto">
                                <select name="status" class="form-control">
                                    <option value="">All Status</option>
                                    <option value="Published" ${param.status == 'Published' ? 'selected' : ''}>Published</option>
                                    <option value="Draft" ${param.status == 'Draft' ? 'selected' : ''}>Draft</option>
                                    <option value="Hidden" ${param.status == 'Hidden' ? 'selected' : ''}>Hidden</option>
                                </select>
                            </div>
                            <div class="col-auto">
                                <button type="submit" class="btn btn-primary"><i class="fas fa-filter"></i> Filter</button>
                            </div>
                        </form>
                    </div>
                    
                    <!-- News List Table -->
                    <div class="table-responsive news-table">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Title</th>
                                    <th>Content</th>
                                    <th>Created At</th>
                                    <th>Updated At</th>
                                    <th>Image URL</th>
                                    <th>Short Description</th>
                                    <th>Category</th>
                                    <th>Author</th>
                                    <th>Status</th>
                                   <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listNews}" var="news">
                                    <tr>
                                        <td>${news.id}</td>
                                        <td>${news.title}</td>
                                        <td class="content-cell" title="${news.content}">${news.content}</td>
                                        <td>${news.createdAt}</td>
                                        <td>${news.updatedAt}</td>
                                        <td><img src="${news.imageUrl}" alt="News Image" style="max-width: 100px; height: auto;"></td>
                                        <td>${news.shortDescription}</td>
                                        <td>${news.category}</td>
                                        <td>${news.author}</td>
                                        <td>${news.status}</td>
                                        <td class="action-buttons">
                                            <a href="view-news?id=${news.id}" class="btn btn-sm btn-info" title="View">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="edit-news?id=${news.id}" class="btn btn-sm btn-warning" title="Edit">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <button class="btn btn-sm btn-danger" title="Delete" 
                                                    data-news-id="${news.id}" data-news-title="${news.title}" onclick="deleteNews(this)">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
            
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            function deleteNews(buttonElement) {
                const id = buttonElement.dataset.newsId;
                const title = buttonElement.dataset.newsTitle;
                if (confirm('Are you sure you want to delete news "' + title + '"?')) {
                    window.location.href = 'delete-news?id=' + id;
                }
            }
        </script>
    </body>
</html>
