<%-- 
    Document   : ManagerShop
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Shop Manager</title>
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
            .product-table img {
                max-width: 100px;
                height: auto;
            }
            .action-buttons .btn {
                margin: 0 2px;
            }
            .table td {
                vertical-align: middle;
            }
            .description-cell {
                max-width: 200px;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
        </style>
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <!-- Sidebar Menu -->
                <div class="col-md-2 sidebar">
                    <h3 class="text-white text-center mb-4">Manager Menu</h3>
                    <a href="add-product" class="mb-2"><i class="fas fa-plus"></i> Add New Product</a>
                    <a href="manager-product" class="mb-2"><i class="fas fa-list"></i> Product List</a>
                    <a href="manager-category" class="mb-2"><i class="fas fa-tags"></i> Categories</a>
                    <a href="manager-brand" class="mb-2"><i class="fas fa-building"></i> Brands</a>
                    <a href="manager-supplier" class="mb-2"><i class="fas fa-truck"></i> Suppliers</a>
                    <a href="statistics" class="mb-2"><i class="fas fa-chart-bar"></i> Statistics</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 p-4">
                    <h2>Product Management</h2>
                    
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
                        <a href="add-product" class="btn btn-primary"><i class="fas fa-plus"></i> Add New Product</a>
                    </div>
                    
                    <!-- Product List Table -->
                    <div class="table-responsive product-table">
                        <table class="table table-striped table-hover">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Description</th>
                                    <th>Price</th>
                                    <th>Stock</th>
                                    <th>Category</th>
                                    <th>Brand</th>
                                    <th>Supplier</th>
                                    <th>Manufacture Date</th>
                                    <th>Warranty</th>
                                    <th>Origin</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listProducts}" var="p">
                                    <tr>
                                        <td>${p.product_id}</td>
                                        <td>${p.name}</td>
                                        <td class="description-cell" title="${p.description}">${p.description}</td>
                                        <td>$${p.price}</td>
                                        <td>${p.stock}</td>
                                        <td>${p.category.name}</td>
                                        <td>${p.brand.name}</td>
                                        <td>${p.supplier_id}</td>
                                        <td>${p.manufacture_date}</td>
                                        <td>${p.warranty_period} months</td>
                                        <td>${p.origin}</td>
                                        <td class="action-buttons">
                                            <a href="view-product?id=${p.product_id}" class="btn btn-sm btn-info" title="View">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="edit-product?productId=${p.product_id}" class="btn btn-sm btn-warning" title="Edit">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <button class="btn btn-sm btn-danger" title="Delete" 
                                                    onclick="deleteProduct(${p.product_id}, '${p.name}')">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        <div class="mb-3">
                        <a href="HomePage.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Back to home</a>
                    </div>
                    </div>
                </div>
            </div>
            
        </div>
            
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            function deleteProduct(id, name) {
                if (confirm('Are you sure you want to delete product "' + name + '"?')) {
                    window.location.href = 'delete-product?id=' + id;
                }
            }
        </script>
        
    </body>
</html>
