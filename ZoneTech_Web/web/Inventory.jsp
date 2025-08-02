<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý hàng tồn kho</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
                background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                color: var(--text-primary);
                line-height: 1.6;
                min-height: 100vh;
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
            .sidebar-nav a i {
                width: 20px;
                font-size: 16px;
                text-align: center;
            }
            .main-content {
                margin-left: 280px;
                padding: 24px;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                min-height: 100vh;
            }
            h2 {
                color: #D10024;
                font-size: 2.2rem;
                font-weight: 700;
                margin-bottom: 32px;
                letter-spacing: 1px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                background: #fff;
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            }
            th, td {
                padding: 14px 16px;
                text-align: center;
            }
            th {
                background: #D10024;
                color: #fff;
                font-weight: 600;
                font-size: 1.1rem;
                border-bottom: 2px solid #f8fafc;
            }
            tr:nth-child(even) {
                background: #f8fafc;
            }
            tr:hover {
                background: #ffe5e9;
            }
            .low-stock {
                color: #d10024;
                font-weight: bold;
            }
            /* Bộ lọc inventory */
            .inventory-filter-form {
                display: flex;
                flex-wrap: wrap;
                gap: 20px 32px;
                align-items: flex-end;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                padding: 20px 24px 8px 24px;
                margin-bottom: 32px;
            }
            .inventory-filter-form > div {
                min-width: 180px;
                flex: 1 1 180px;
                display: flex;
                flex-direction: column;
                gap: 6px;
            }
            .inventory-filter-form .filter-btn-wrap {
                min-width: 120px;
                flex: 0 0 120px;
                display: flex;
                flex-direction: column;
                align-items: flex-end;
                justify-content: flex-end;
                margin-left: auto;
            }
            .inventory-filter-form label {
                font-size: 1rem;
                color: #111;
                font-weight: 500;
                margin-bottom: 2px;
            }
            .inventory-filter-form input,
            .inventory-filter-form select {
                font-size: 1rem;
                padding: 6px 10px;
                border-radius: 6px;
                border: 1px solid var(--border-color);
                background: var(--bg-tertiary);
                transition: border 0.2s;
            }
            .inventory-filter-form input:focus,
            .inventory-filter-form select:focus {
                border: 1.5px solid var(--primary-color);
                outline: none;
            }
            .inventory-filter-form button[type="submit"] {
                margin-top: 0;
                padding: 6px 22px;
                font-size: 1rem;
                font-weight: 600;
                border-radius: 6px;
                background: var(--primary-color);
                color: #fff;
                border: none;
                box-shadow: var(--shadow-sm);
                transition: background 0.2s;
                min-width: 90px;
            }
            .inventory-filter-form button[type="submit"]:hover {
                background: var(--primary-hover);
            }
            @media (max-width: 900px) {
                .inventory-filter-form {
                    flex-direction: column;
                    gap: 12px;
                    padding: 16px 8px 8px 8px;
                }
                .inventory-filter-form > div,
                .inventory-filter-form .filter-btn-wrap {
                    min-width: unset;
                    width: 100%;
                    align-items: stretch;
                }
                .inventory-filter-form .filter-btn-wrap {
                    margin-left: 0;
                    margin-top: 8px;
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

                <a href="inventory" class="active"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
                <c:choose>
                    <c:when test="${sessionScope.acc != null && sessionScope.acc.role_id == 4}">
                        <a href="manager"><i class="fas fa-home"></i> Về trang chủ</a>
                    </c:when>
                    <c:when test="${sessionScope.acc != null && sessionScope.acc.role_id == 6}">
                        <a href="manager-product"><i class="fas fa-home"></i> Về trang chủ</a>
                    </c:when>  
                    <c:otherwise>
                        <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
                    </c:otherwise>
                </c:choose>
            </nav>
        </div>
        <div class="main-content" id="main-content">
            <h2>Quản lý hàng tồn kho</h2>
            <form method="get" action="inventory" class="inventory-filter-form">
                <div>
                    <label for="name" style="font-weight: 500;">Tên sản phẩm</label>
                    <input type="text" class="form-control" id="name" name="name" value="${param.name}" placeholder="Nhập tên sản phẩm">
                </div>
                <div>
                    <label for="stock" style="font-weight: 500;">Số lượng tồn kho</label>
                    <select class="form-select" id="stock" name="stock">
                        <option value="">Tất cả</option>
                        <option value="0" ${param.stock == '0' ? 'selected' : ''}>Hết hàng</option>
                        <option value="lt10" ${param.stock == 'lt10' ? 'selected' : ''}>Sắp hết hàng (&lt; 10)</option>
                        <option value="gte10" ${param.stock == 'gte10' ? 'selected' : ''}>Còn nhiều (&ge; 10)</option>
                    </select>
                </div>
                <div>
                    <label style="font-weight: 500;">Khoảng giá (₫)</label>
                    <div style="display: flex; gap: 8px;">
                        <input type="number" class="form-control" name="price_min" value="${param.price_min}" placeholder="Từ" min="0">
                        <input type="number" class="form-control" name="price_max" value="${param.price_max}" placeholder="Đến" min="0">
                    </div>
                </div>
                <div class="filter-btn-wrap">
                    <button type="submit">Lọc</button>
                </div>
                <div style="width:100%"></div>
                <div>
                    <label style="font-weight: 500;">Tổng giá trị tồn kho (₫)</label>
                    <div style="display: flex; gap: 8px;">
                        <input type="number" class="form-control" name="total_min" value="${param.total_min}" placeholder="Từ" min="0">
                        <input type="number" class="form-control" name="total_max" value="${param.total_max}" placeholder="Đến" min="0">
                    </div>
                </div>
                <div>
                    <label style="font-weight: 500;">Ngày nhập kho</label>
                    <div style="display: flex; gap: 8px;">
                        <input type="date" class="form-control" name="date_from" value="${param.date_from}">
                        <input type="date" class="form-control" name="date_to" value="${param.date_to}">
                    </div>
                </div>
            </form>
            <table>
                <tr>
                    <th>Mã SP</th>
                    <th>Tên sản phẩm</th>
                    <th>Số lượng đã bán</th>
                    <th>Số lượng tồn kho</th>
                    <th>Giá</th>
                    <th>Tổng giá trị tồn kho</th>
                    <th>Ngày nhập kho</th>
                    <th>Voucher</th>
                </tr>
                <c:forEach var="p" items="${products}">
                    <tr>
                        <td>${p.product_id}</td>
                        <td>${p.name}</td>
                        <td>${p.soldQuantity}</td>
                        <td>
                            <span class="${p.stock lt 10 ? 'low-stock' : ''}">
                                ${p.stock}
                            </span>
                        </td>
                        <td><fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/> ₫</td>
                        <td><b><fmt:formatNumber value="${p.stock * p.price}" type="number" groupingUsed="true"/> ₫</b></td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty p.importDate}">
                                    <fmt:formatDate value="${p.importDate}" pattern="dd/MM/yyyy"/>
                                </c:when>
                                <c:otherwise>
                                    -
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="add-voucher?product_id=${p.product_id}" class="btn btn-sm btn-success">
                                <i class="fas fa-gift"></i> Thêm voucher
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </body>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const form = document.querySelector('.inventory-filter-form');
            const table = document.querySelector('table');
            const rows = table.querySelectorAll('tbody tr');

            function parseNumber(str) {
                if (!str)
                    return 0;
                return parseInt(str.replace(/[^\d]/g, '')) || 0;
            }

            function filterRows() {
                const name = form.name.value.trim().toLowerCase();
                const stockVal = form.stock.value;
                const priceMin = parseNumber(form.price_min.value);
                const priceMax = parseNumber(form.price_max.value);
                const totalMin = parseNumber(form.total_min.value);
                const totalMax = parseNumber(form.total_max.value);
                const dateFrom = form.date_from.value;
                const dateTo = form.date_to.value;

                rows.forEach(row => {
                    const tds = row.querySelectorAll('td');
                    if (tds.length < 7)
                        return;
                    let show = true;
                    // Tên sản phẩm
                    const rowName = tds[1].innerText.trim().toLowerCase();
                    if (name && !rowName.includes(name))
                        show = false;
                    // Số lượng tồn kho
                    const rowStock = parseNumber(tds[3].innerText);
                    if (stockVal === '0' && rowStock !== 0)
                        show = false;
                    if (stockVal === 'lt10' && !(rowStock < 10 && rowStock > 0))
                        show = false;
                    if (stockVal === 'gte10' && rowStock < 10)
                        show = false;
                    // Giá
                    const rowPrice = parseNumber(tds[4].innerText);
                    if (priceMin && rowPrice < priceMin)
                        show = false;
                    if (priceMax && rowPrice > priceMax)
                        show = false;
                    // Tổng giá trị tồn kho
                    const rowTotal = parseNumber(tds[5].innerText);
                    if (totalMin && rowTotal < totalMin)
                        show = false;
                    if (totalMax && rowTotal > totalMax)
                        show = false;
                    // Ngày nhập kho
                    const rowDate = tds[6].innerText.trim();
                    if (dateFrom && rowDate !== '-') {
                        const dFrom = new Date(dateFrom);
                        const dRow = rowDate.split('/').reverse().join('-');
                        if (new Date(dRow) < dFrom)
                            show = false;
                    }
                    if (dateTo && rowDate !== '-') {
                        const dTo = new Date(dateTo);
                        const dRow = rowDate.split('/').reverse().join('-');
                        if (new Date(dRow) > dTo)
                            show = false;
                    }
                    row.style.display = show ? '' : 'none';
                });
            }

            // Lọc khi thay đổi input
            form.addEventListener('input', filterRows);
            form.addEventListener('change', filterRows);
            // Lọc khi submit (ngăn reload)
            form.addEventListener('submit', function (e) {
                e.preventDefault();
                filterRows();
            });
            // Lọc ngay khi load trang nếu có giá trị
            filterRows();
        });
    </script>
</html>