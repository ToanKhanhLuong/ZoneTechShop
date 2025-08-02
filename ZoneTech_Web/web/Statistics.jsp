<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thống kê tuần</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            * { margin: 0; padding: 0; box-sizing: border-box; }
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
            .stats-cards {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }
            .stat-card {
                background: var(--bg-primary);
                border-radius: 12px;
                padding: 24px;
                box-shadow: var(--shadow-md);
                border: 1px solid var(--border-light);
                transition: transform 0.2s ease;
            }
            .stat-card:hover {
                transform: translateY(-2px);
                box-shadow: var(--shadow-lg);
            }
            .stat-card .stat-icon {
                width: 48px;
                height: 48px;
                border-radius: 12px;
                display: flex;
align-items: center;
                justify-content: center;
                font-size: 24px;
                margin-bottom: 16px;
            }
            .stat-card.import .stat-icon {
                background: linear-gradient(135deg, #3b82f6, #1d4ed8);
                color: white;
            }
            .stat-card.sales .stat-icon {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
            }
            .stat-card .stat-value {
                font-size: 2rem;
                font-weight: 700;
                color: var(--text-primary);
                margin-bottom: 8px;
            }
            .stat-card .stat-label {
                color: var(--text-secondary);
                font-weight: 500;
            }
            .chart-container {
                background: var(--bg-primary);
                border-radius: 12px;
                padding: 24px;
                box-shadow: var(--shadow-md);
                border: 1px solid var(--border-light);
                margin-bottom: 24px;
            }
            .chart-title {
                font-size: 1.25rem;
                font-weight: 600;
                color: var(--text-primary);
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 12px;
            }
            .chart-title i {
                color: var(--primary-color);
            }
            .chart-wrapper {
                position: relative;
                height: 400px;
            }
            @media (max-width: 768px) {
                .sidebar {
                    transform: translateX(-100%);
                }
                .main-content {
                    margin-left: 0;
                }
                .stats-cards {
                    grid-template-columns: 1fr;
                }
                .chart-wrapper {
                    height: 300px;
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
                <a href="warehouse-management"><i class="fas fa-warehouse"></i> Quản lý kho</a>
<a href="ManagerImportBillServlet"><i class="fas fa-file-invoice"></i> Nhập bill</a>
                <a href="statistics" class="active"><i class="fas fa-chart-line"></i> Thống kê</a>
                <a href="inventory"><i class="fas fa-warehouse"></i> Hàng tồn Kho</a>
                <a href="productList"><i class="fas fa-home"></i> Về trang chủ</a>
            </nav>
        </div>
        
        <div class="main-content" id="main-content">
            <h2>Thống kê tuần</h2>
            
            <!-- Thống kê tổng quan -->
            <div class="stats-cards">
                <div class="stat-card import">
                    <div class="stat-icon">
                        <i class="fas fa-boxes"></i>
                    </div>
                    <div class="stat-value">${weeklySummary.total_import}</div>
                    <div class="stat-label">Tổng sản phẩm nhập tuần này</div>
                </div>
                <div class="stat-card sales">
                    <div class="stat-icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="stat-value">${weeklySummary.total_sales}</div>
                    <div class="stat-label">Tổng sản phẩm bán tuần này</div>
                </div>
            </div>
            
            <!-- Biểu đồ so sánh nhập và bán -->
            <div class="chart-container">
                <div class="chart-title">
                    <i class="fas fa-chart-bar"></i>
                    So sánh nhập hàng và bán hàng trong tuần
                </div>
                <div class="chart-wrapper">
                    <canvas id="weeklyChart"></canvas>
                </div>
            </div>
        </div>
        
        <script>
            // Dữ liệu từ server
            const weeklyImportData = ${weeklyImportDataJson};
            const weeklySalesData = ${weeklySalesDataJson};
            
            // Chuẩn bị dữ liệu cho biểu đồ
            const days = Object.keys(weeklyImportData);
            const importValues = Object.values(weeklyImportData);
            const salesValues = Object.values(weeklySalesData);
            
            // Tạo biểu đồ
            const ctx = document.getElementById('weeklyChart').getContext('2d');
            const weeklyChart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: days,
                    datasets: [
                        {
                            label: 'Nhập hàng',
                            data: importValues,
                            backgroundColor: 'rgba(59, 130, 246, 0.8)',
                            borderColor: 'rgba(59, 130, 246, 1)',
                            borderWidth: 2,
                            borderRadius: 6,
                            borderSkipped: false,
                        },
                        {
label: 'Bán hàng',
                            data: salesValues,
                            backgroundColor: 'rgba(16, 185, 129, 0.8)',
                            borderColor: 'rgba(16, 185, 129, 1)',
                            borderWidth: 2,
                            borderRadius: 6,
                            borderSkipped: false,
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'top',
                            labels: {
                                usePointStyle: true,
                                padding: 20,
                                font: {
                                    size: 14,
                                    weight: '500'
                                }
                            }
                        },
                        tooltip: {
                            backgroundColor: 'rgba(0, 0, 0, 0.8)',
                            titleColor: 'white',
                            bodyColor: 'white',
                            borderColor: 'rgba(255, 255, 255, 0.1)',
                            borderWidth: 1,
                            cornerRadius: 8,
                            displayColors: true,
                            callbacks: {
                                label: function(context) {
                                    return context.dataset.label + ': ' + context.parsed.y + ' sản phẩm';
                                }
                            }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0, 0, 0, 0.1)',
                                drawBorder: false
                            },
                            ticks: {
                                font: {
                                    size: 12
                                },
                                color: '#64748b'
                            }
                        },
                        x: {
                            grid: {
                                display: false
                            },
                            ticks: {
                                font: {
                                    size: 12
                                },
                                color: '#64748b'
                            }
                        }
                    },
                    interaction: {
                        intersect: false,
                        mode: 'index'
                    }
                }
            });
        </script>
    </body>
</html>