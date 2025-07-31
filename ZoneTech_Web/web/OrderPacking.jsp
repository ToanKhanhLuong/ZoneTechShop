<%-- 
    Document   : OrderPacking
    Created on : Jun 2, 2025, 9:25:16 PM
    Author     : admin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đóng gói đơn hàng</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        
        <!--        css của trang này -->
        <link rel="stylesheet" href="css/order-packing.css"/>
        
    </head>
    <body>
        <!-- Toggle Button -->
        <button class="toggle-btn" onclick="toggleSidebar()">
            <i class="fas fa-bars" id="toggleIcon"></i>
        </button>

        <!-- Sidebar Menu -->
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
                <a href="order-packing?service=order-control" class="active"><i class="fas fa-box"></i> Đơn hàng</a>
                <a href="manager-product"><i class="fas fa-home"></i> Quay lại</a>
            </nav>
        </div>

        <!-- Main Content -->
        <div class="main-content" id="main-content">
            <div class="page-header fade-in">
                <h2>
                    <div class="header-icon">
                        <i class="fas fa-box"></i>
                    </div>
                    Quản lý đóng gói đơn hàng
                </h2>
                <div class="d-flex gap-2">
                    <button class="btn btn-success" onclick="packAllOrders()">
                        <i class="fas fa-boxes"></i> Đóng gói tất cả
                    </button>
                    <button class="btn btn-primary" onclick="shipAllOrders()">
                        <i class="fas fa-shipping-fast"></i> Gửi cho shipper
                    </button>
                </div>
            </div>

            <!-- Filter Section -->
            <div class="filter-section fade-in">
                <form action="order-packing?service=order-control" method="GET" id="filterForm">
                    <div class="row">
                        <div class="col-lg-3 col-md-6">
                            <label for="statusFilter" class="form-label">
                                <i class="fas fa-filter me-1"></i>Trạng thái
                            </label>
                            <select class="form-select" id="statusFilter" name="status" onchange="filterOrders()">
                                <option value="">Tất cả trạng thái</option>
                                <option value="confirmed">Chờ đóng gói</option>
                                <option value="packed">Đã đóng gói</option>
                                <option value="shipping">Đã gửi shipper</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="dateFilter" class="form-label">
                                <i class="fas fa-calendar me-1"></i>Ngày đặt hàng
                            </label>
                            <select class="form-select" id="dateFilter" name="dateRange" onchange="filterOrders()">
                                <option value="">Tất cả ngày</option>
                                <option value="today">Hôm nay</option>
                                <option value="week">Tuần này</option>
                                <option value="month">Tháng này</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="priorityFilter" class="form-label">
                                <i class="fas fa-exclamation-triangle me-1"></i>Độ ưu tiên
                            </label>
                            <select class="form-select" id="priorityFilter" name="priority" onchange="submitForm()">
                                <option value="">Tất cả</option>
                                <option value="high">Cao</option>
                                <option value="normal">Bình thường</option>
                                <option value="low">Thấp</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6 d-flex align-items-end">
                            <button type="button" class="btn btn-reset w-100" onclick="resetFilters()">
                                <i class="fas fa-refresh"></i> Đặt lại bộ lọc
                            </button>
                        </div>
                    </div>
                </form>
            </div>

            <!-- Success Message -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-check-circle me-2"></i>${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("successMessage"); %>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
                <% session.removeAttribute("errorMessage"); %>
            </c:if>

            <!-- Search Container -->
            <div class="search-container fade-in">
                <div class="search-box">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" id="searchInput" placeholder="Tìm kiếm đơn hàng..." onkeyup="searchOrders()">
                </div>
            </div>

            <!-- Order List -->
            <div class="orders-container fade-in">
                <div class="order-grid">
                    <!-- Đơn hàng Chờ đóng gói (Confirmed) -->
                    
                    <c:forEach var="order" items="${confirmedOrders}">
                      <div class="order-card status-confirmed" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-confirmed">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <!-- Danh sách sản phẩm -->
                          <div class="order-items">
                            <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                              <div class="order-item">
                                <img src="${item.imageUrl}" alt="Ảnh SP" class="item-image" onerror="this.src='img/logoWebsite.jpg'"/>
                                <div class="item-details">
                                  <div class="item-name">${item.productName}</div>
                                  <div class="item-quantity">Số lượng: ${item.quantity}</div>
                                  <div class="item-price">Giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></div>
                                </div>
                              </div>
                            </c:forEach>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-pack" onclick="packOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-box"></i> Đóng gói
                            </button>
                            <button class="btn btn-view" onclick="viewOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>

                    <!-- Đơn hàng Đã đóng gói (Packed) -->
                    
                    <c:forEach var="order" items="${packedOrders}">
                      <div class="order-card status-packed" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-packed">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <!-- Danh sách sản phẩm -->
                          <div class="order-items">
                            <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                              <div class="order-item">
                                <img src="${item.imageUrl}" alt="Ảnh SP" class="item-image" onerror="this.src='img/logoWebsite.jpg'"/>
                                <div class="item-details">
                                  <div class="item-name">${item.productName}</div>
                                  <div class="item-quantity">Số lượng: ${item.quantity}</div>
                                  <div class="item-price">Giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></div>
                                </div>
                              </div>
                            </c:forEach>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-ship send-to-shipper-btn" data-order-id="${order.orderId}">
                              <i class="fas fa-shipping-fast"></i> Gửi shipper
                            </button>
                            <button class="btn btn-view" onclick="viewOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>

                    <!-- Đơn hàng Đã gửi shipper (Shipping) -->
                    
                    <c:forEach var="order" items="${shippingOrders}">
                      <div class="order-card status-shipping" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-shipping">${order.status}</span>
                        </div>
                        <div class="order-content">
                          <div class="customer-info">
                            <div class="customer-name">${order.userName}</div>
                            <div class="customer-details">
                              <i class="fas fa-map-marker-alt me-1"></i>
                              ${order.userAddress}, ${order.ward}, ${order.district}, ${order.province}
                            </div>
                          </div>
                          <!-- Danh sách sản phẩm -->
                          <div class="order-items">
                            <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                              <div class="order-item">
                                <img src="${item.imageUrl}" alt="Ảnh SP" class="item-image" onerror="this.src='img/logoWebsite.jpg'"/>
                                <div class="item-details">
                                  <div class="item-name">${item.productName}</div>
                                  <div class="item-quantity">Số lượng: ${item.quantity}</div>
                                  <div class="item-price">Giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></div>
                                </div>
                              </div>
                            </c:forEach>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-view" onclick="viewOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <!-- Thêm SweetAlert2 CDN vào head -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="js/order-packing.js"></script>
    </body>
</html>