<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý kho hàng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background: #f8fafc; }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 280px;
            background: linear-gradient(180deg, var(--secondary-color, #0f172a) 0%, var(--secondary-light, #1e293b) 100%);
            padding: 0;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
            z-index: 1000;
            overflow-y: auto;
        }
        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            background: rgba(0, 0, 0, 0.2);
        }
        .sidebar-header h3 {
            color: #fff;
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
            background: #D10024;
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
            color: #fff;
            transform: translateX(4px);
        }
        .sidebar-nav a.active {
            background: #D10024;
            color: #fff;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
        }
        .sidebar-nav a i {
            width: 20px;
            font-size: 16px;
            text-align: center;
        }
        .main-content {
            margin-left: 280px;
            padding: 32px;
            min-height: 100vh;
            background: #f8fafc;
        }
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
            background: #fff;
            padding: 32px;
            border-radius: 16px;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            border: 1px solid #f1f5f9;
        }
        .page-header h2 {
            font-size: 2rem;
            font-weight: 700;
            color: #D10024;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .table {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            overflow: hidden;
        }
        .table th {
            background: #D10024;
            color: #fff;
            font-weight: 600;
            font-size: 1.1rem;
            border-bottom: 2px solid #f8fafc;
            text-align: center;
        }
        .table td {
            text-align: center;
            vertical-align: middle;
        }
        .btn-add {
            background: #D10024;
            color: #fff;
            border: none;
            font-weight: 600;
            border-radius: 6px;
            padding: 8px 24px;
            transition: background 0.2s;
        }
        .btn-add:hover {
            background: #a8001a;
        }
        .btn-warning, .btn-danger {
            font-weight: 500;
            border-radius: 6px;
        }
        @media (max-width: 900px) {
            .main-content {
                margin-left: 0;
                padding: 16px 4px;
            }
            .sidebar {
                width: 100%;
                position: static;
                height: auto;
            }
        }
    </style>
</head>
<body>
    <div class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <h3>
                <div class="header-icon">
                    <i class="fas fa-microchip"></i>
                </div>
                Quản lý sản phẩm
            </h3>
        </div>
        <nav class="sidebar-nav">
            <a href="add-product"><i class="fas fa-plus-circle"></i> Thêm sản phẩm mới</a>
            <a href="manager-product"><i class="fas fa-mobile-alt"></i> Danh sách sản phẩm</a>
            <a href="manager-category"><i class="fas fa-tags"></i> Danh mục</a>
            <a href="manager-brand"><i class="fas fa-building"></i> Thương hiệu</a>
            <a href="manager-supplier"><i class="fas fa-truck"></i> Nhà cung cấp</a>
            <a href="warehouse-management" class="active"><i class="fas fa-warehouse"></i> Quản lý kho</a>
            <a href="ManagerImportBillServlet"><i class="fas fa-file-invoice"></i> Nhập bill</a>
            <a href="statistics"><i class="fas fa-chart-line"></i> Thống kê</a>
            <a href="inventory"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
            <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
        </nav>
    </div>
    <div class="main-content">
        <div class="page-header">
            <h2><i class="fas fa-warehouse me-2"></i>Quản lý kho hàng</h2>
        </div>
        <!-- Form thêm/sửa kho -->
        <div class="mb-4">
            <c:choose>
                <c:when test="${not empty editWarehouse}">
                    <form method="post" action="warehouse-management" class="row g-3 align-items-end">
                        <input type="hidden" name="action" value="edit"/>
                        <input type="hidden" name="id" value="${editWarehouse.warehouseId}"/>
                        <div class="col-md-3">
                            <label class="form-label">Tên kho</label>
                            <input type="text" class="form-control" name="name" value="${editWarehouse.name}" required />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Địa chỉ</label>
                            <input type="text" class="form-control" name="location" value="${editWarehouse.location}" required />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Người quản lý</label>
                            <select class="form-select" name="user_id" required>
                                <option value="">-- Chọn người quản lý --</option>
                                <c:forEach var="u" items="${allUsers}">
                                    <option value="${u.user_id}" ${editWarehouse.userId == u.user_id ? 'selected' : ''}>${u.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-2 d-flex gap-2">
                            <button type="submit" class="btn btn-warning"><i class="fas fa-save"></i> Lưu sửa</button>
                            <a href="warehouse-management" class="btn btn-secondary">Hủy</a>
                        </div>
                    </form>
                </c:when>
                <c:otherwise>
                    <form method="post" action="warehouse-management" class="row g-3 align-items-end">
                        <input type="hidden" name="action" value="add"/>
                        <div class="col-md-3">
                            <label class="form-label">Tên kho</label>
                            <input type="text" class="form-control" name="name" required />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Địa chỉ</label>
                            <input type="text" class="form-control" name="location" required />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label">Người quản lý</label>
                            <select class="form-select" name="user_id" required>
                                <option value="">-- Chọn người quản lý --</option>
                                <c:forEach var="u" items="${allUsers}">
                                    <option value="${u.user_id}">${u.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <button type="submit" class="btn btn-add w-100"><i class="fas fa-plus"></i> Thêm kho</button>
                        </div>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Tên kho</th>
                    <th>Địa chỉ</th>
                    <th>Người quản lý</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty warehouses}">
                        <c:forEach var="w" items="${warehouses}">
                            <tr>
                                <td>${w.warehouseId}</td>
                                <td>${w.name}</td>
                                <td>${w.location}</td>
                                <td>${userNameMap[w.userId]}</td>
                                <td>
                                    <form method="get" action="warehouse-management" style="display:inline">
                                        <input type="hidden" name="action" value="edit"/>
                                        <input type="hidden" name="id" value="${w.warehouseId}"/>
                                        <button class="btn btn-sm btn-warning" type="submit"><i class="fas fa-edit"></i> Sửa</button>
                                    </form>
                                    <form method="get" action="warehouse-products" style="display:inline">
                                        <input type="hidden" name="warehouseId" value="${w.warehouseId}"/>
                                        <button class="btn btn-sm btn-info" type="submit"><i class="fas fa-eye"></i> Xem sản phẩm</button>
                                    </form>
                                    <form method="post" action="warehouse-management" style="display:inline" onsubmit="return confirm('Bạn có chắc muốn xóa kho này?');">
                                        <input type="hidden" name="action" value="delete"/>
                                        <input type="hidden" name="id" value="${w.warehouseId}"/>
                                        <button class="btn btn-sm btn-danger" type="submit"><i class="fas fa-trash"></i> Xóa</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr><td colspan="5">Không có kho nào trong hệ thống.</td></tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
</body>
</html> 