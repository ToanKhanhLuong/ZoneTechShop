<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Admin Console</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700|Poppins:400,600&display=swap" rel="stylesheet">
        <!-- Bootstrap & AdminLTE -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/admin-lte/3.2.0/css/adminlte.min.css">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <!-- Custom CSS -->
        <link rel="stylesheet" href="css/admin-console.css">
    </head>
    <body class="hold-transition sidebar-mini">
        
        <div class="wrapper">
            <!-- Navbar -->
            <nav class="main-header navbar navbar-expand navbar-white navbar-light">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" data-widget="pushmenu" href="#"><i class="fas fa-bars"></i></a>
                    </li>
                    <li class="nav-item d-none d-sm-inline-block">
                        <a href="HomePage.jsp" class="nav-link">Home</a>
                    </li>
                </ul>
            </nav>

            <!-- Sidebar -->
            <aside class="main-sidebar sidebar-dark-primary elevation-4">
                <a href="#" class="brand-link">
                    <i class="fas fa-cog brand-image"></i>
                    <span class="brand-text font-weight-light">Admin Console</span>
                </a>
                <div class="sidebar">
                    <nav class="mt-2">
                        <ul class="nav nav-pills nav-sidebar flex-column">
                            <li class="nav-item">
                                <a href="AdminConsole.jsp" class="nav-link "><i class="nav-icon fas fa-tachometer-alt"></i><p>Dashboard</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=access" class="nav-link"><i class="nav-icon fas fa-user-shield"></i><p>Phân Quyền</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=products" class="nav-link active"><i class="nav-icon fas fa-box"></i><p>Products</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=orders" class="nav-link "><i class="nav-icon fas fa-shopping-cart"></i><p>Orders</p></a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </aside>
            
            <!-- Main Content -->
            <div class="content-wrapper">
                <section class="content-header">
                    <div class="container-fluid">
                        <div class="row mb-2">
                            <div class="col-sm-6">
                                <h1>Product Management</h1>
                            </div>
                            <div class="col-sm-6">
                                <ol class="breadcrumb float-sm-right">
                                    <li class="breadcrumb-item"><a href="AdminConsole.jsp">Dashboard</a></li>
                                    <li class="breadcrumb-item active">Products</li>
                                </ol>
                            </div>
                        </div>
                    </div>
                </section>
                
                <section class="content">
                    <div class="container-fluid">
                        <!-- Filter Section -->
                        <div class="card filter-section">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-filter"></i> Filters
                                </h3>
                            </div>
                            <div class="card-body">
                                <form action="admin-product" method="GET" id="filterForm">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label for="categoryFilter" class="form-label">
                                                    <i class="fas fa-tags"></i> Category
                                                </label>
                                                <select class="form-control" id="categoryFilter" name="categoryId" onchange="submitForm()">
                                                    <option value="">All Categories</option>
                                                    <c:forEach items="${categories}" var="category">
                                                        <option value="${category.category_id}" ${param.categoryId == category.category_id ? 'selected' : ''}>
                                                            ${category.name}
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label for="brandFilter" class="form-label">
                                                    <i class="fas fa-copyright"></i> Brand
                                                </label>
                                                <select class="form-control" id="brandFilter" name="brandId" onchange="submitForm()">
                                                    <option value="">All Brands</option>
                                                    <c:forEach items="${brands}" var="brand">
                                                        <option value="${brand.brand_id}" ${param.brandId == brand.brand_id ? 'selected' : ''}>
                                                            ${brand.name}
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label for="supplierFilter" class="form-label">
                                                    <i class="fas fa-truck"></i> Supplier
                                                </label>
                                                <select class="form-control" id="supplierFilter" name="supplierId" onchange="submitForm()">
                                                    <option value="">All Suppliers</option>
                                                    <c:forEach items="${suppliers}" var="supplier">
                                                        <option value="${supplier.supplierID}" ${param.supplierId == supplier.supplierID ? 'selected' : ''}>
                                                            ${supplier.supplierName}
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="col-md-3 d-flex align-items-end">
                                            <button type="button" class="btn btn-secondary btn-block" onclick="resetFilters()">
                                                <i class="fas fa-undo"></i> Reset Filters
                                            </button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <!-- Search Box -->
                        <div class="card search-box">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-search"></i> Search Products
                                </h3>
                            </div>
                            <div class="card-body">
                                <div class="input-group">
                                    <div class="input-group-prepend">
                                        <span class="input-group-text">
                                            <i class="fas fa-search"></i>
                                        </span>
                                    </div>
                                    <input type="text" class="form-control" id="searchInput" placeholder="Search by product name, description, category, or brand..." onkeyup="searchProducts()">
                                    <div class="input-group-append">
                                        <button class="btn btn-outline-secondary" type="button" onclick="clearSearch()">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Product List Table -->
                        <div class="card table-container">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-list"></i> Product List
                                </h3>
                                <div class="card-tools">
                                    <a href="admin-add-product" class="btn btn-primary">
                                        <i class="fas fa-plus"></i> Add New Product
                                    </a>
                                </div>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover">
                                        <thead class="thead-dark">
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
                                                <th><strong>Thông số kỹ thuật</strong></th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${listProducts}" var="p">
                                                <tr>
                                                    <td><span class="badge badge-info">${p.product_id}</span></td>
                                                    <td><strong>${p.name}</strong></td>
                                                    <td class="description-cell" title="${p.description}">${p.description}</td>
                                                    <td><span class="badge badge-success">$${p.price}</span></td>
                                                    <td>
                                                        <span class="badge ${p.stock > 0 ? 'badge-success' : 'badge-danger'}">
                                                            ${p.stock}
                                                        </span>
                                                    </td>
                                                    <td><span class="badge badge-secondary">${p.category.name}</span></td>
                                                    <td><span class="badge badge-primary">${p.brand.name}</span></td>
                                                    <td>${p.supplier_id}</td>
                                                    <td>${p.manufacture_date}</td>
                                                    <td><span class="badge badge-warning">${p.warranty_period} months</span></td>
                                                    <td>${p.origin}</td>
                                                    <td>
                                                        <c:if test="${not empty p.productVariant.specs}">
                                                            <c:set var="count" value="0" />
                                                            <c:forEach var="spec" items="${p.productVariant.specs}">
                                                                <c:if test="${spec.displayName == 'CPU' || spec.displayName == 'RAM' || spec.displayName == 'VGA'}">
                                                                    <span class="badge badge-info">${spec.displayName}: ${spec.specValue}</span>
                                                                    <c:set var="count" value="${count + 1}" />
                                                                </c:if>
                                                                <c:if test="${count == 3}">
                                                                    <c:break/>
                                                                </c:if>
                                                            </c:forEach>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <div class="btn-group" role="group">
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
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>

            <!-- Footer -->
            <footer class="main-footer footer">
                <strong>&copy; 2025 ZoneTech. All rights reserved.</strong>
            </footer>
        </div>
        
        <script>
            function searchProducts() {
                const searchInput = document.getElementById('searchInput');
                const filter = searchInput.value.toUpperCase().trim();
                const table = document.querySelector('.table tbody');
                const rows = table.getElementsByTagName('tr');

                // If search is empty, show all rows
                if (filter === '') {
                    for (let i = 0; i < rows.length; i++) {
                        rows[i].style.display = '';
                    }
                    return;
                }

                for (let i = 0; i < rows.length; i++) {
                    const row = rows[i];
                    const cells = row.getElementsByTagName('td');
                    let found = false;

                    // Search in specific columns: Name (index 1), Description (index 2), Category (index 5), Brand (index 6)
                    const searchableColumns = [1, 2, 5, 6]; // Name, Description, Category, Brand
                    
                    for (let j = 0; j < searchableColumns.length; j++) {
                        const cellIndex = searchableColumns[j];
                        if (cellIndex < cells.length) {
                            const cell = cells[cellIndex];
                            let cellText = '';
                            
                            // Get text content properly, handling nested elements
                            if (cell.querySelector('strong')) {
                                // For Name column with <strong> tag
                                cellText = cell.querySelector('strong').textContent || cell.querySelector('strong').innerText;
                            } else if (cell.querySelector('.badge')) {
                                // For Category and Brand columns with badge
                                cellText = cell.querySelector('.badge').textContent || cell.querySelector('.badge').innerText;
                            } else {
                                // For Description and other columns
                                cellText = cell.textContent || cell.innerText;
                            }
                            
                            // Clean the text and search
                            cellText = cellText.trim().toUpperCase();
                            if (cellText.indexOf(filter) > -1) {
                                found = true;
                                break;
                            }
                        }
                    }

                    // Show/hide row based on search result
                    row.style.display = found ? '' : 'none';
                }

                // Show message if no results found
                const visibleRows = table.querySelectorAll('tr[style=""]').length;
                const hiddenRows = table.querySelectorAll('tr[style="display: none;"]').length;
                
                if (hiddenRows > 0 && visibleRows === 0) {
                    // No results found
                    console.log('No products found matching: ' + filter);
                } else if (visibleRows > 0) {
                    console.log('Found ' + visibleRows + ' product(s) matching: ' + filter);
                }
            }

            function clearSearch() {
                document.getElementById('searchInput').value = '';
                searchProducts(); // Reset the search to show all rows
            }

            function submitForm() {
                document.getElementById('filterForm').submit();
            }

            function resetFilters() {
                document.getElementById('categoryFilter').value = '';
                document.getElementById('brandFilter').value = '';
                document.getElementById('supplierFilter').value = '';
                submitForm();
            }

            function deleteProduct(productId, productName) {
                if (confirm('Are you sure you want to delete product "' + productName + '"?')) {
                    // Add your delete logic here
                    console.log('Deleting product with ID:', productId);
                    // You can make an AJAX call here to delete the product
                }
            }

            // Add some nice animations and interactions
            $(document).ready(function() {
                // Add hover effects to table rows
                $('.table tbody tr').hover(
                    function() {
                        $(this).addClass('table-hover');
                    },
                    function() {
                        $(this).removeClass('table-hover');
                    }
                );

                // Add loading state to buttons
                $('.btn').click(function() {
                    var $btn = $(this);
                    var originalText = $btn.html();
                    $btn.html('<i class="fas fa-spinner fa-spin"></i> Loading...');
                    $btn.prop('disabled', true);
                    
                    // Re-enable after a short delay (you can remove this in production)
                    setTimeout(function() {
                        $btn.html(originalText);
                        $btn.prop('disabled', false);
                    }, 1000);
                });

                // Add tooltips
                $('[title]').tooltip();

                // Add search input event listeners
                $('#searchInput').on('input', function() {
                    searchProducts();
                });

                // Add keyboard shortcuts
                $(document).keydown(function(e) {
                    // Ctrl/Cmd + F to focus search
                    if ((e.ctrlKey || e.metaKey) && e.keyCode === 70) {
                        e.preventDefault();
                        $('#searchInput').focus();
                    }
                    // Escape to clear search
                    if (e.keyCode === 27) {
                        clearSearch();
                        $('#searchInput').blur();
                    }
                });
            });
        </script>
        
        <!-- Scripts -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/admin-lte/3.2.0/js/adminlte.min.js"></script>
    </body>
</html>
