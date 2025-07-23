<%@page import="entity.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%
    List<Product> compareList = (List<Product>) session.getAttribute("compareList");
    if (compareList == null) compareList = new java.util.ArrayList<>();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>So Sánh Sản Phẩm - TechStore Pro</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css"/>
    <link rel="stylesheet" href="css/compare.css">

</head>
<body>
    <div class="container">
        <div class="page-header fade-in">
            <h1 class="page-title">
                <i class="fas fa-balance-scale"></i>
                So Sánh Sản Phẩm
            </h1>
            <p class="page-subtitle">Phân tích chi tiết để đưa ra quyết định thông minh</p>
        </div>

        <div class="main-card slide-up">
            <div class="card-header">
                <h2 class="card-title">
                    <i class="fas fa-chart-line"></i>
                    Bảng So Sánh Chi Tiết
                </h2>
                <p class="card-description">Đối chiếu thông số kỹ thuật và giá cả</p>
            </div>

            <div class="compare-content">
                <% if (compareList.size() == 0) { %>
                    <!-- Empty State -->
                    <div class="empty-state">
                        <div class="empty-icon">
                            <i class="fas fa-inbox"></i>
                        </div>
                        <h3 class="empty-title">Chưa có sản phẩm để so sánh</h3>
                        <p class="empty-description">
                            Hãy thêm ít nhất 2 sản phẩm vào danh sách để bắt đầu so sánh
                        </p>
                        <a href="PCConfig.jsp" class="btn btn-primary">
                            <i class="fas fa-plus"></i>
                            Thêm Sản Phẩm
                        </a>
                    </div>
                
                <% } else if (compareList.size() == 1) { %>
                    <!-- Single Product State -->
                    <div class="single-product">
                        <div class="single-product-card">
                            <div class="waiting-icon">
                                <i class="fas fa-clock"></i>
                            </div>
                            <h3>Cần thêm 1 sản phẩm nữa</h3>
                            <p>Bạn đã có <%= compareList.get(0).getName() %> trong danh sách</p>
                        </div>
                        
                        <div class="product-header" style="max-width: 400px; margin: 0 auto 30px;">
                            <div class="product-image">
                                <i class="fas fa-laptop"></i>
                            </div>
                            <div class="product-name"><%= compareList.get(0).getName() %></div>
                            <div class="product-price">
                                <i class="fas fa-tag"></i>
                                <%= String.format("%,.0f", compareList.get(0).getPrice()) %>₫
                            </div>
                        </div>

                        <div style="display: flex; gap: 15px; justify-content: center;">
                            <a href="PCConfig.jsp" class="btn btn-primary">
                                <i class="fas fa-plus"></i>
                                Thêm Sản Phẩm Thứ 2
                            </a>
                            <form action="clear-compare" method="post" style="display: inline;">
                                <button type="submit" class="btn btn-secondary">
                                    <i class="fas fa-trash"></i>
                                    Xóa Danh Sách
                                </button>
                            </form>
                        </div>
                    </div>

                <% } else { %>
                    <!-- Full Comparison -->
                    <div class="comparison-layout">
                        <div class="spec-label-column">
                            <div class="comparison-table">
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-tag spec-icon"></i>
                                        Tên sản phẩm
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-dollar-sign spec-icon"></i>
                                        Giá bán
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-industry spec-icon"></i>
                                        Thương hiệu
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-info-circle spec-icon"></i>
                                        Mô tả
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-star spec-icon"></i>
                                        Đánh giá
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-label">
                                        <i class="fas fa-truck spec-icon"></i>
                                        Tình trạng
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Product 1 Column -->
                        <div class="product-column">
                            <div class="product-header">
                                <div class="product-image">
                                    <i class="fas fa-laptop"></i>
                                </div>
                                <div class="product-name"><%= compareList.get(0).getName() %></div>
                                <div class="product-price">
                                    <i class="fas fa-tag"></i>
                                    <%= String.format("%,.0f", compareList.get(0).getPrice()) %>₫
                                    <% if (compareList.size() > 1 && compareList.get(0).getPrice() < compareList.get(1).getPrice()) { %>
                                        <span class="price-badge">Rẻ hơn</span>
                                    <% } %>
                                </div>
                            </div>

                            <div class="comparison-table">
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(0).getName() %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value <%= compareList.size() > 1 && compareList.get(0).getPrice() < compareList.get(1).getPrice() ? "winner" : "" %>">
                                        <%= String.format("%,.0f", compareList.get(0).getPrice()) %>₫
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(0).getBrand() != null ? compareList.get(0).getBrand().getName() : "Không xác định" %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(0).getDescription() != null ? compareList.get(0).getDescription() : "Không có mô tả" %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <div style="color: #fbbf24;">
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="far fa-star"></i>
                                            <span style="color: #6b7280; margin-left: 8px;">4.0/5</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <span style="color: var(--success-color);">
                                            <i class="fas fa-check-circle"></i>
                                            Còn hàng
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Product 2 Column -->
                        <div class="product-column">
                            <div class="product-header">
                                <div class="product-image">
                                    <i class="fas fa-laptop"></i>
                                </div>
                                <div class="product-name"><%= compareList.get(1).getName() %></div>
                                <div class="product-price">
                                    <i class="fas fa-tag"></i>
                                    <%= String.format("%,.0f", compareList.get(1).getPrice()) %>₫
                                    <% if (compareList.get(1).getPrice() < compareList.get(0).getPrice()) { %>
                                        <span class="price-badge">Rẻ hơn</span>
                                    <% } %>
                                </div>
                            </div>

                            <div class="comparison-table">
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(1).getName() %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value <%= compareList.get(1).getPrice() < compareList.get(0).getPrice() ? "winner" : "" %>">
                                        <%= String.format("%,.0f", compareList.get(1).getPrice()) %>₫
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(1).getBrand() != null ? compareList.get(1).getBrand().getName() : "Không xác định" %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <%= compareList.get(1).getDescription() != null ? compareList.get(1).getDescription() : "Không có mô tả" %>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <div style="color: #fbbf24;">
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <span style="color: #6b7280; margin-left: 8px;">4.5/5</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="comparison-row">
                                    <div class="spec-value">
                                        <span style="color: var(--success-color);">
                                            <i class="fas fa-check-circle"></i>
                                            Còn hàng
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

            <!-- Actions -->
            <div class="actions">
                <% if (compareList.size() > 0) { %>
                    <form action="clear-compare" method="post" style="display: inline;">
                        <button type="submit" class="btn btn-danger tooltip" data-tooltip="Xóa toàn bộ danh sách so sánh">
                            <i class="fas fa-trash-alt"></i>
                            Xóa Danh Sách
                        </button>
                    </form>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        // Enhanced animations and interactions
        document.addEventListener('DOMContentLoaded', function() {
            // Animate comparison rows
            const rows = document.querySelectorAll('.spec-value, .spec-label');
            rows.forEach((row, index) => {
                row.style.opacity = '0';
                row.style.transform = 'translateX(-20px)';
                setTimeout(() => {
                    row.style.transition = 'all 0.5s ease';
                    row.style.opacity = '1';
                    row.style.transform = 'translateX(0)';
                }, index * 50);
            });

            // Add ripple effect to buttons
            const buttons = document.querySelectorAll('.btn');
            buttons.forEach(button => {
                button.addEventListener('click', function(e) {
                    const ripple = document.createElement('span');
                    const rect = button.getBoundingClientRect();
                    const size = Math.max(rect.width, rect.height);
                    const x = e.clientX - rect.left - size / 2;
                    const y = e.clientY - rect.top - size / 2;
                    
                    ripple.style.cssText = `
                        position: absolute;
                        border-radius: 50%;
                        transform: scale(0);
                        animation: ripple 0.6s linear;
                        background-color: rgba(255, 255, 255, 0.5);
                        width: ${size}px;
                        height: ${size}px;
                        left: ${x}px;
                        top: ${y}px;
                    `;
                    
                    button.appendChild(ripple);
                    setTimeout(() => ripple.remove(), 600);
                });
            });

            // Enhanced hover effects for spec values
            const specValues = document.querySelectorAll('.spec-value');
            specValues.forEach(value => {
                value.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateX(5px)';
                    this.style.boxShadow = '0 4px 12px rgba(0,0,0,0.1)';
                });
                
                value.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateX(0)';
                    this.style.boxShadow = 'none';
                });
            });
        });

        // Print functionality
        function printComparison() {
            const printContent = document.querySelector('.main-card').outerHTML;
            const printWindow = window.open('', '_blank');
            printWindow.document.write(`
                <!DOCTYPE html>
                <html>
                <head>
                    <title>So Sánh Sản Phẩm - In</title>
                    <style>
                        body { font-family: Arial, sans-serif; margin: 20px; }
                        .main-card { box-shadow: none; border: 1px solid #ccc; }
                        .btn { display: none; }
                        .actions { display: none; }
                        @media print {
                            .btn, .actions { display: none !important; }
                        }
                    </style>
                </head>
                <body>${printContent}</body>
                </html>
            `);
            printWindow.document.close();
            printWindow.print();
        }

        // Add ripple animation keyframe
        const style = document.createElement('style');
        style.textContent = `
            @keyframes ripple {
                to {
                    transform: scale(4);
                    opacity: 0;
                }
            }
        `;