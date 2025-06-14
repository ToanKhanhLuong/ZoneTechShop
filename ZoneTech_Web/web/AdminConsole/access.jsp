<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Admin Console - Access Management</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700|Poppins:400,600&display=swap" rel="stylesheet">
        <!-- Bootstrap & AdminLTE -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/admin-lte/3.2.0/css/adminlte.min.css">
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <!-- Custom CSS -->
        <link rel="stylesheet" href="../css/admin-console.css">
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
                <a href="../AdminConsole.jsp" class="brand-link">
                    <i class="fas fa-cog brand-image"></i>
                    <span class="brand-text font-weight-light">Admin Console</span>
                </a>
                <div class="sidebar">
                    <nav class="mt-2">
                        <ul class="nav nav-pills nav-sidebar flex-column">
                            <li class="nav-item">
                                <a href="AdminConsole.jsp" class="nav-link active"><i class="nav-icon fas fa-tachometer-alt"></i><p>Dashboard</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=access" class="nav-link"><i class="nav-icon fas fa-user-shield"></i><p>Phân Quyền</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=products" class="nav-link"><i class="nav-icon fas fa-box"></i><p>Products</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=orders" class="nav-link"><i class="nav-icon fas fa-shopping-cart"></i><p>Orders</p></a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </aside>

            <!-- Main Content -->
            <div class="content-wrapper">
                <section class="content-header">
                    <h1>Access Management</h1>
                </section>
                <section class="content">
                    <div class="container-fluid">
                        <!-- Access Management Content -->
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">User Access Control</h3>
                            </div>
                            <div class="card-body">
                                <!-- Add your access management content here -->
                                <p>This is where you can manage user access and permissions.</p>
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

        <!-- Scripts -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/admin-lte/3.2.0/js/adminlte.min.js"></script>
    </body>
</html>
