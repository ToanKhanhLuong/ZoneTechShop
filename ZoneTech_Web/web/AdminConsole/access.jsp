<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
        <!--        access css-->
        <link rel="stylesheet" href="../css/acesss.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto|Varela+Round">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css">
        <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>
        <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/js/bootstrap.min.js"></script>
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
                        <a href="productList" class="nav-link">Home</a>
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
                                <a href="AdminConsole.jsp" class="nav-link"><i class="nav-icon fas fa-tachometer-alt"></i><p>Dashboard</p></a>
                            </li>
                            <li class="nav-item">
                                <a href="editProfile?service=access" class="nav-link active"><i class="nav-icon fas fa-user-shield"></i><p>Phân Quyền</p></a>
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
                <section class="content">
                    <div class="container-fluid">
                        <c:if test="${not empty message}">
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                ${message}
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                ${error}
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                            </div>
                        </c:if>
                        <!-- Main Content -->
                        <div class="container-xl">
                            <div class="table-responsive">
                                <div class="table-wrapper">
                                    <div class="table-title">
                                        <div class="row">
                                            <div class="col-sm-6">
                                                <h2>Phân Quyền <b>Người Dùng</b></h2>
                                            </div>
                                            <div class="col-sm-6">
                                                <a href="#addEmployeeModal" class="btn btn-success" data-toggle="modal"><i class="material-icons">&#xE147;</i> <span>Add New User</span></a>
                                                <a href="#deleteEmployeeModal" class="btn btn-danger" data-toggle="modal"><i class="material-icons">&#xE15C;</i> <span>Delete</span></a>						
                                            </div>
                                        </div>
                                    </div>
                                    <table class="table table-striped table-hover">
                                        <thead>
                                            <tr>
                                                <th>
                                                    <span class="custom-checkbox">
                                                        <input type="checkbox" id="selectAll">
                                                        <label for="selectAll"></label>
                                                    </span>
                                                </th>
                                                <th>User_id</th>
                                                <th>Avatar</th>
                                                <th>Name</th>
                                                <th>Email</th>
                                                <th>Address</th>
                                                <th>Phone</th>
                                                <th>Role_id</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${listUser}" var="u">
                                                <tr>
                                                    <td>
                                                        <span class="custom-checkbox">
                                                            <input type="checkbox" id="checkbox1" name="options[]" value="1">
                                                            <label for="checkbox1"></label>
                                                        </span>
                                                    </td>
                                                    <td>${u.user_id}</td>
                                                    <td><img src="${u.avatar}" alt="alt" style="width: 50px; height: 50px; object-fit: cover; border-radius: 50%;"/></td>
                                                    <td>${u.name}</td>
                                                    <td>${u.email}</td>
                                                    <td>${u.address}</td>
                                                    <td>${u.ward}</td>
                                                    <td>${u.district}</td>
                                                    <td>${u.province}</td>
                                                    <td>${u.phone}</td>
                                                    <td>${u.role_id}</td>
                                                    <td>
                                                        <a href="#editEmployeeModal" class="edit" data-toggle="modal" data-id="${u.user_id}" data-roleid="${u.role_id}"><i class="material-icons" data-toggle="tooltip" title="Edit">&#xE254;</i></a>
                                                        <a href="#deleteEmployeeModal" class="delete" data-toggle="modal" data-id="${u.user_id}"><i class="material-icons" data-toggle="tooltip" title="Delete">&#xE872;</i></a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                    <!--                                    <div class="clearfix">
                                                                            <div class="hint-text">Showing <b>5</b> out of <b>25</b> entries</div>
                                                                            <ul class="pagination">
                                                                                <li class="page-item disabled"><a href="#">Previous</a></li>
                                                                                <li class="page-item"><a href="#" class="page-link">1</a></li>
                                                                                <li class="page-item"><a href="#" class="page-link">2</a></li>
                                                                                <li class="page-item active"><a href="#" class="page-link">3</a></li>
                                                                                <li class="page-item"><a href="#" class="page-link">4</a></li>
                                                                                <li class="page-item"><a href="#" class="page-link">5</a></li>
                                                                                <li class="page-item"><a href="#" class="page-link">Next</a></li>
                                                                            </ul>
                                                                        </div>-->
                                </div>
                            </div>        
                        </div>
                        <!-- Edit Modal HTML -->
                        <div id="addEmployeeModal" class="modal fade">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <form>
                                        <div class="modal-header">						
                                            <h4 class="modal-title">Add Employee</h4>
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                                        </div>
                                        <div class="modal-body">					
                                            <div class="form-group">
                                                <label>Name</label>
                                                <input type="text" class="form-control" required>
                                            </div>
                                            <div class="form-group">
                                                <label>Email</label>
                                                <input type="email" class="form-control" required>
                                            </div>
                                            <div class="form-group">
                                                <label>Address</label>
                                                <textarea class="form-control" required></textarea>
                                            </div>
                                            <div class="form-group">
                                                <label>Phone</label>
                                                <input type="text" class="form-control" required>
                                            </div>					
                                        </div>
                                        <div class="modal-footer">
                                            <input type="button" class="btn btn-default" data-dismiss="modal" value="Cancel">
                                            <input type="submit" class="btn btn-success" value="Add">
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <!-- Edit Modal HTML -->
                        <div id="editEmployeeModal" class="modal fade">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <form action="editProfile?service=updateUserRole" method="POST">
                                        <div class="modal-header">						
                                            <h4 class="modal-title">Edit User Role</h4>
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                                        </div>
                                        <div class="modal-body">					
                                            <input type="hidden" name="user_id" id="edit_user_id">
                                            <div class="form-group">
                                                <label>Role ID</label>
                                                <input type="number" class="form-control" name="role_id" id="edit_role_id" required>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <input type="button" class="btn btn-default" data-dismiss="modal" value="Cancel">
                                            <input type="submit" class="btn btn-info" value="Save">
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <!-- Delete Modal HTML -->
                        <div id="deleteEmployeeModal" class="modal fade">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <form action="editProfile?service=deleteUser" method="POST">
                                        <div class="modal-header">						
                                            <h4 class="modal-title">Delete User</h4>
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                                        </div>
                                        <div class="modal-body">					
                                            <input type="hidden" name="user_id" id="delete_user_id">
                                            <p>Are you sure you want to delete this user?</p>
                                            <p class="text-warning"><small>This action cannot be undone.</small></p>
                                        </div>
                                        <div class="modal-footer">
                                            <input type="button" class="btn btn-default" data-dismiss="modal" value="Cancel">
                                            <input type="submit" class="btn btn-danger" value="Delete">
                                        </div>
                                    </form>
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

        <!-- Scripts -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/admin-lte/3.2.0/js/adminlte.min.js"></script>
        <script>
            $(document).ready(function () {
                // Khi click vào nút Edit
                $(document).on("click", ".edit", function () {
                    var userId = $(this).data("id");
                    var roleId = $(this).data("roleid");

                    // Gán giá trị vào modal
                    $("#edit_user_id").val(userId);
                    $("#edit_role_id").val(roleId);

                    // Hiển thị modal
                    $("#editEmployeeModal").modal("show");
                });

                // Khi click vào nút Delete (thêm đoạn này)
                $(document).on("click", ".delete", function () {
                    var userId = $(this).data("id");

                    // Gán vào input ẩn trong modal
                    $("#delete_user_id").val(userId);

                    // Hiển thị modal
                    $("#deleteEmployeeModal").modal("show");
                });
            });
        </script>

    </body>
</html>
