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
        
        <style>
            .item-stock {
                font-size: 0.9em;
                margin-top: 5px;
                padding: 3px 8px;
                border-radius: 4px;
                font-weight: 500;
            }
            .stock-ok {
                color: #28a745;
                background-color: #d4edda;
                border: 1px solid #c3e6cb;
            }
            .stock-low {
                color: #dc3545;
                background-color: #f8d7da;
                border: 1px solid #f5c6cb;
            }
            .btn-pack:disabled {
                background-color: #6c757d;
                cursor: not-allowed;
                opacity: 0.6;
            }
            .item-details {
                display: flex;
                flex-direction: column;
                gap: 5px;
            }
            .order-total {
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: bold;
                font-size: 1.1em;
            }
            .stock-warning-icon {
                color: #dc3545;
                font-size: 1.2em;
                animation: pulse 2s infinite;
            }
            
            .action-note-icon {
                color: #ffc107;
                font-size: 1.2em;
                margin-left: 8px;
            }
            
            .action-note-icon:hover {
                color: #e0a800;
                transform: scale(1.1);
            }
            
            .status-pending {
                background: rgba(13, 110, 253, 0.3);
                color: #0d6efd;
            }
            @keyframes pulse {
                0% { opacity: 1; }
                50% { opacity: 0.5; }
                100% { opacity: 1; }
            }
        </style>
        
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
                                <option value="pending" ${param.status == 'pending' ? 'selected' : ''}>Chờ xử lý</option>
                                <option value="confirmed" ${param.status == 'confirmed' ? 'selected' : ''}>Đã xác nhận (Chờ đóng gói)</option>
                                <option value="packed" ${param.status == 'packed' ? 'selected' : ''}>Đã đóng gói</option>
                                <option value="shipping" ${param.status == 'shipping' ? 'selected' : ''}>Đã gửi shipper</option>
                                <option value="cancelled" ${param.status == 'cancelled' ? 'selected' : ''}>Đã hủy đơn</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="dateFilter" class="form-label">
                                <i class="fas fa-calendar me-1"></i>Ngày đặt hàng
                            </label>
                            <select class="form-select" id="dateFilter" name="dateRange" onchange="filterOrders()">
                                <option value="">Tất cả ngày</option>
                                <option value="today" ${param.dateRange == 'today' ? 'selected' : ''}>Hôm nay</option>
                                <option value="week" ${param.dateRange == 'week' ? 'selected' : ''}>Tuần này</option>
                                <option value="month" ${param.dateRange == 'month' ? 'selected' : ''}>Tháng này</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="priorityFilter" class="form-label">
                                <i class="fas fa-exclamation-triangle me-1"></i>Độ ưu tiên
                            </label>
                            <select class="form-select" id="priorityFilter" name="priority" onchange="submitForm()">
                                <option value="">Tất cả</option>
                                <option value="high" ${param.priority == 'high' ? 'selected' : ''}>Cao</option>
                                <option value="normal" ${param.priority == 'normal' ? 'selected' : ''}>Bình thường</option>
                                <option value="low" ${param.priority == 'low' ? 'selected' : ''}>Thấp</option>
                            </select>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <label for="stockFilter" class="form-label">
                                <i class="fas fa-boxes me-1"></i>Tình trạng stock
                            </label>
                            <select class="form-select" id="stockFilter" name="stockStatus" onchange="filterOrders()">
                                <option value="">Tất cả</option>
                                <option value="outOfStock" ${param.stockStatus == 'outOfStock' ? 'selected' : ''}>Có sản phẩm hết hàng</option>
                                <option value="inStock" ${param.stockStatus == 'inStock' ? 'selected' : ''}>Đủ hàng</option>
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

            <!-- Stock Warning Alert -->
            <c:set var="totalOutOfStockOrders" value="0"/>
            <c:if test="${not empty confirmedOrders}">
                <c:forEach var="order" items="${confirmedOrders}">
                    <c:set var="hasOutOfStockInOrder" value="false"/>
                    <c:if test="${not empty orderItemsMap[order.orderId]}">
                        <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                            <c:if test="${item.currentStock ne null and !item.hasEnoughStock and !hasOutOfStockInOrder}">
                                <c:set var="hasOutOfStockInOrder" value="true"/>
                                <c:set var="totalOutOfStockOrders" value="${totalOutOfStockOrders + 1}"/>
                            </c:if>
                        </c:forEach>
                    </c:if>
                </c:forEach>
            </c:if>
            <c:if test="${totalOutOfStockOrders > 0}">
                <div class="alert alert-warning alert-dismissible fade show fade-in" role="alert">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    <strong>Cảnh báo!</strong> Có <strong>${totalOutOfStockOrders}</strong> đơn hàng chứa sản phẩm hết hàng. 
                    Vui lòng kiểm tra và bổ sung stock trước khi đóng gói.
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
                </div>
            </c:if>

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
                    <!-- Đơn hàng Chờ xử lý (Pending) -->
                    
                    <c:if test="${not empty pendingOrders}">
                      <c:forEach var="order" items="${pendingOrders}">
                        <div class="order-card status-pending" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>" data-order-id="${order.orderId}">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-pending">${order.status}</span>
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
                            <c:if test="${not empty orderItemsMap[order.orderId]}">
                              <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                                <div class="order-item" data-product-id="${item.productId}">
                                  <img src="${item.imageUrl}" alt="Ảnh SP" class="item-image" onerror="this.src='img/logoWebsite.jpg'"/>
                                  <div class="item-details">
                                    <div class="item-name">${item.productName}</div>
                                    <div class="item-quantity">Số lượng: ${item.quantity}</div>
                                    <div class="item-price">Giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></div>
                                    <!-- Hiển thị thông tin stock cho từng sản phẩm -->
                                    <c:if test="${item.currentStock ne null}">
                                      <div class="item-stock ${item.hasEnoughStock ? 'stock-ok' : 'stock-low'}">
                                        <i class="fas ${item.hasEnoughStock ? 'fa-check-circle' : 'fa-exclamation-triangle'}"></i>
                                        Kho: ${item.currentStock} ${item.hasEnoughStock ? '' : '(Không đủ)'}
                                      </div>
                                    </c:if>
                                  </div>
                                </div>
                              </c:forEach>
                            </c:if>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                            <!-- Biểu tượng cảnh báo khi có sản phẩm hết hàng -->
                            <c:set var="hasOutOfStockItems" value="false"/>
                            <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                              <c:if test="${item.currentStock ne null and !item.hasEnoughStock}">
                                <c:set var="hasOutOfStockItems" value="true"/>
                              </c:if>
                            </c:forEach>
                            <c:if test="${hasOutOfStockItems}">
                              <span class="stock-warning-icon" title="Có sản phẩm hết hàng!" onclick="showStockWarningDetails(${order.orderId})" style="cursor: pointer;">
                                <i class="fas fa-exclamation-triangle"></i>
                              </span>
                            </c:if>
                            <!-- Biểu tượng action note từ Manager -->
                            <c:if test="${not empty orderActionNotesMap[order.orderId]}">
                              <span class="action-note-icon" title="Ghi chú từ Manager" onclick="showActionNote(<c:out value='${order.orderId}'/>)" style="cursor: pointer;">
                                <i class="fas fa-sticky-note"></i>
                              </span>
                            </c:if>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-pack" onclick="packOrder(<c:out value='${order.orderId}'/>)" 
                                    <c:set var="hasInsufficientStock" value="false"/>
                                    <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                                      <c:if test="${item.currentStock ne null and !item.hasEnoughStock}">
                                        <c:set var="hasInsufficientStock" value="true"/>
                                      </c:if>
                                    </c:forEach>
                                    <c:if test="${hasInsufficientStock}">disabled</c:if>>
                              <i class="fas fa-box"></i> Đóng gói
                            </button>
                            <button class="btn btn-view" onclick="viewOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>
                    </c:if>

                    <!-- Đơn hàng Đã xác nhận (Confirmed) - Chờ đóng gói -->
                    
                    <c:if test="${not empty confirmedOrders}">
                      <c:forEach var="order" items="${confirmedOrders}">
                        <div class="order-card status-confirmed" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>" data-order-id="${order.orderId}">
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
                            <c:if test="${not empty orderItemsMap[order.orderId]}">
                              <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                                <div class="order-item" data-product-id="${item.productId}">
                                  <img src="${item.imageUrl}" alt="Ảnh SP" class="item-image" onerror="this.src='img/logoWebsite.jpg'"/>
                                  <div class="item-details">
                                    <div class="item-name">${item.productName}</div>
                                    <div class="item-quantity">Số lượng: ${item.quantity}</div>
                                    <div class="item-price">Giá: <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫"/></div>
                                    <!-- Hiển thị thông tin stock cho từng sản phẩm -->
                                    <c:if test="${item.currentStock ne null}">
                                      <div class="item-stock ${item.hasEnoughStock ? 'stock-ok' : 'stock-low'}">
                                        <i class="fas ${item.hasEnoughStock ? 'fa-check-circle' : 'fa-exclamation-triangle'}"></i>
                                        Kho: ${item.currentStock} ${item.hasEnoughStock ? '' : '(Không đủ)'}
                                      </div>
                                    </c:if>
                                  </div>
                                </div>
                              </c:forEach>
                            </c:if>
                          </div>
                          <div class="order-total">
                            Tổng: <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="₫"/>
                            <!-- Biểu tượng cảnh báo khi có sản phẩm hết hàng -->
                            <c:set var="hasOutOfStockItems" value="false"/>
                            <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                              <c:if test="${item.currentStock ne null and !item.hasEnoughStock}">
                                <c:set var="hasOutOfStockItems" value="true"/>
                              </c:if>
                            </c:forEach>
                            <c:if test="${hasOutOfStockItems and order.status ne 'Confirmed'}">
                              <span class="stock-warning-icon" title="Có sản phẩm hết hàng!" onclick="showStockWarningDetails(${order.orderId})" style="cursor: pointer;">
                                <i class="fas fa-exclamation-triangle"></i>
                              </span>
                            </c:if>
                            <!-- Biểu tượng action note từ Manager -->
                            <c:if test="${not empty orderActionNotesMap[order.orderId]}">
                              <span class="action-note-icon" title="Ghi chú từ Manager" onclick="showActionNote(<c:out value='${order.orderId}'/>)" style="cursor: pointer;">
                                <i class="fas fa-sticky-note"></i>
                              </span>
                            </c:if>
                          </div>
                          <div class="order-actions">
                            <button class="btn btn-pack" onclick="packOrder(<c:out value='${order.orderId}'/>)" 
                                    <c:set var="hasInsufficientStock" value="false"/>
                                    <c:forEach var="item" items="${orderItemsMap[order.orderId]}">
                                      <c:if test="${item.currentStock ne null and !item.hasEnoughStock}">
                                        <c:set var="hasInsufficientStock" value="true"/>
                                      </c:if>
                                    </c:forEach>
                                    <c:if test="${hasInsufficientStock}">disabled</c:if>>
                              <i class="fas fa-box"></i> Đóng gói
                            </button>
                            <button class="btn btn-view" onclick="viewOrder(<c:out value='${order.orderId}'/>)">
                              <i class="fas fa-eye"></i> Xem
                            </button>
                          </div>
                        </div>
                      </div>
                    </c:forEach>
                    </c:if>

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
                              <div class="order-item" data-product-id="${item.productId}">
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
                              <div class="order-item" data-product-id="${item.productId}">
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

                    <!-- Đơn hàng Đã hủy (Cancelled) -->
                    
                    <c:forEach var="order" items="${cancelledOrders}">
                      <div class="order-card status-cancelled" data-date="<fmt:formatDate value='${order.orderDate}' pattern='yyyy-MM-dd'/>">
                        <div class="order-header">
                          <div>
                            <div class="order-number">#${order.orderId}</div>
                            <div class="order-date"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></div>
                          </div>
                          <span class="order-status status-cancelled">${order.status}</span>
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
                              <div class="order-item" data-product-id="${item.productId}">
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
        
        <!-- Backup script để đảm bảo showActionNote function có sẵn -->
        <script>
            // Đảm bảo showActionNote function có sẵn
            if (typeof window.showActionNote !== 'function') {
                console.log('Defining showActionNote function in backup script');
                window.showActionNote = function(orderId) {
                    console.log('showActionNote called with orderId:', orderId);
                    console.log('orderId type:', typeof orderId);
                    console.log('orderId value:', orderId);
                    
                    // Kiểm tra orderId có hợp lệ không
                    if (!orderId || orderId === '' || orderId === 'undefined' || orderId === 'null') {
                        console.error('Invalid orderId:', orderId);
                        Swal.fire('Lỗi', 'OrderId không hợp lệ!', 'error');
                        return;
                    }
                    
                    // Gửi AJAX để lấy action note từ server
                    const url = 'order-packing?service=getActionNote&orderId=' + orderId;
                    console.log('Fetching URL:', url);
                    
                    fetch(url)
                    .then(res => res.json())
                    .then(data => {
                        console.log('Response from server:', data);
                        
                        if (data.success && data.actionNote) {
                            Swal.fire({
                                title: 'Ghi chú từ Manager',
                                html: `<div style="text-align: left;">
                                        <p><strong>Đơn hàng #${orderId}</strong></p>
                                        <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; margin: 10px 0; border-left: 4px solid #ffc107;">
                                            <i class="fas fa-sticky-note" style="color: #ffc107; margin-right: 8px;"></i>
                                            ${data.actionNote}
                                        </div>
                                       </div>`,
                                icon: 'info',
                                confirmButtonText: 'Đã hiểu',
                                confirmButtonColor: '#ffc107'
                            });
                        } else {
                            Swal.fire('Thông báo', 'Không có ghi chú cho đơn hàng này.', 'info');
                        }
                    })
                    .catch((error) => {
                        console.error('Error fetching action note:', error);
                        Swal.fire('Lỗi', 'Không thể tải ghi chú.', 'error');
                    });
                };
            }
            
            // Debug: Kiểm tra function có sẵn không
            console.log('Backup script loaded, showActionNote available:', typeof window.showActionNote);
        </script>
        

    </body>
</html>