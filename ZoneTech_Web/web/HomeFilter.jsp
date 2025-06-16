<%-- 
    Document   : HomeFilter
    Created on : Jun 14, 2025, 10:33:44 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Product Filter - ZoneTech</title>
        
        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick -->
        <link type="text/css" rel="stylesheet" href="css/slick.css"/>
        <link type="text/css" rel="stylesheet" href="css/slick-theme.css"/>

        <!-- nouislider -->
        <link type="text/css" rel="stylesheet" href="css/nouislider.min.css"/>

        <!-- Font Awesome Icon -->
        <link rel="stylesheet" href="css/font-awesome.min.css">

        <!-- Custom stlylesheet -->
        <link type="text/css" rel="stylesheet" href="css/style.css"/>
        <link type="text/css" rel="stylesheet" href="css/homefilter.css"/>
        
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css"/>
        
        <style>
            .sort-section {
                background: #f8f9fa;
                padding: 15px;
                border-radius: 8px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05);
                margin-bottom: 20px;
            }
            
            .sort-section .form-select {
                border: 1px solid #e0e0e0;
                border-radius: 6px;
                padding: 10px 15px;
                font-size: 14px;
                transition: all 0.3s ease;
                background-color: white;
            }
            
            .sort-section .form-select:hover {
                border-color: #D10024;
                box-shadow: 0 0 0 2px rgba(209,0,36,0.1);
            }
            
            .sort-section .form-select:focus {
                border-color: #D10024;
                box-shadow: 0 0 0 3px rgba(209,0,36,0.2);
                outline: none;
            }
            
            .choices__inner {
                background-color: white !important;
                border: 1px solid #e0e0e0 !important;
                border-radius: 6px !important;
                min-height: 45px !important;
                padding: 5px 10px !important;
            }
            
            .choices__list--single {
                padding: 5px 0 !important;
            }
            
            .choices__list--dropdown {
                border: 1px solid #e0e0e0 !important;
                border-radius: 6px !important;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1) !important;
            }
            
            .choices__list--dropdown .choices__item--selectable {
                padding: 10px 15px !important;
            }
            
            .choices__list--dropdown .choices__item--selectable.is-highlighted {
                background-color: #f8f9fa !important;
                color: #D10024 !important;
            }
            
            .choices__list--dropdown .choices__item--selectable.is-selected {
                background-color: #D10024 !important;
                color: white !important;
            }
            
            .sort-section .form-select option {
                padding: 10px;
            }
            
            .sort-section .form-select option:hover {
                background-color: #f8f9fa;
            }
        </style>
        
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- SECTION -->
        <div class="section">
            <!-- container -->
            <div class="container">
                <!-- Page Title -->
                <div class="page-title">
                    <h2>Tìm Kiếm Sản Phẩm</h2>
                    <p>Lọc và tìm kiếm sản phẩm phù hợp với nhu cầu của bạn</p>
                </div>
                
                <!-- row -->
                <div class="row">
                    <!-- Left Sidebar - Filters -->
                    <div class="col-md-3">
                        <form action="home-filter" method="GET">
                            <div class="filter-section">
                                <h4>Danh Mục</h4>
                                <select class="form-select" name="category" id="categoryFilter">
                                    <option value="">Tất cả danh mục</option>
                                    <c:forEach items="${categories}" var="cat">
                                        <option value="${cat.category_id}" ${selectedCategory == cat.category_id ? 'selected' : ''}>
                                            ${cat.name}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Thương Hiệu</h4>
                                <select class="form-select" name="brand" id="brandFilter">
                                    <option value="">Tất cả thương hiệu</option>
                                    <c:forEach items="${brands}" var="brand">
                                        <option value="${brand.brand_id}" ${selectedBrand == brand.brand_id ? 'selected' : ''}>
                                            ${brand.name}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Nhà Cung Cấp</h4>
                                <select class="form-select" name="supplier" id="supplierFilter">
                                    <option value="">Tất cả nhà cung cấp</option>
                                    <c:forEach items="${suppliers}" var="supplier">
                                        <option value="${supplier.supplierID}" ${selectedSupplier == supplier.supplierID ? 'selected' : ''}>
                                            ${supplier.supplierName}
                                        </option>
                                    </c:forEach>
                                </select>

                                <h4>Khoảng Giá</h4>
                                <div class="price-range">
                                    <select class="form-select" name="price" id="priceFilter">
                                        <option value="">Tất cả mức giá</option>
                                        <option value="0-10000000" ${selectedPrice == '0-10000000' ? 'selected' : ''}>Dưới 10 triệu</option>
                                        <option value="10000000-20000000" ${selectedPrice == '10000000-20000000' ? 'selected' : ''}>10 - 20 triệu</option>
                                        <option value="20000000-30000000" ${selectedPrice == '20000000-30000000' ? 'selected' : ''}>20 - 30 triệu</option>
                                        <option value="30000000-999999999" ${selectedPrice == '30000000-999999999' ? 'selected' : ''}>Trên 30 triệu</option>
                                    </select>
                                </div>
                                
                                <button type="submit" class="btn btn-primary mt-3">Áp Dụng Bộ Lọc</button>
                                
                                <div class="reset-filters">
                                    <a href="home-filter">Xóa Tất Cả Bộ Lọc</a>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Right Content - Products -->
                    <div class="col-md-9">
                        <form action="home-filter" method="GET" id="sortForm">
                            <div class="sort-section mb-3">
                                <select class="form-select" name="sort" id="sortFilter" onchange="submitSortForm()">
                                    <option value="">Sắp xếp theo</option>
                                    <option value="price_asc" ${selectedSort == 'price_asc' ? 'selected' : ''}>Giá: Thấp đến cao</option>
                                    <option value="price_desc" ${selectedSort == 'price_desc' ? 'selected' : ''}>Giá: Cao đến thấp</option>
                                    <option value="name_asc" ${selectedSort == 'name_asc' ? 'selected' : ''}>Tên: A-Z</option>
                                    <option value="name_desc" ${selectedSort == 'name_desc' ? 'selected' : ''}>Tên: Z-A</option>
                                </select>
                            </div>
                            <!-- Hidden fields to maintain other filter values -->
                            <input type="hidden" name="category" value="${selectedCategory}">
                            <input type="hidden" name="brand" value="${selectedBrand}">
                            <input type="hidden" name="supplier" value="${selectedSupplier}">
                            <input type="hidden" name="price" value="${selectedPrice}">
                        </form>
                        <c:choose>
                            <c:when test="${not empty listProducts}">
                                <div class="product-grid">
                                    <c:forEach items="${listProducts}" var="product">
                                        <div class="product">
                                            <div class="product-img">
                                                <img src="${product.mainImage.image_url}" alt="${product.name}">
                                                <div class="product-label">
                                                    <%-- Add sale/new labels based on product data if available --%>
                                                </div>
                                            </div>
                                            <div class="product-body">
                                                <p class="product-category">${product.category.name}</p>
                                                <h3 class="product-name"><a href="detail-product?id=${product.product_id}">${product.name}</a></h3>
                                                <h4 class="product-price">${product.price}đ</h4>
                                                <div class="product-rating">
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                    <i class="fa fa-star"></i>
                                                </div>
                                                <div class="product-btns">
                                                    <button class="add-to-wishlist"><i class="fa fa-heart-o"></i><span class="tooltipp">Thêm vào yêu thích</span></button>
                                                    <button class="add-to-compare"><i class="fa fa-exchange"></i><span class="tooltipp">So sánh</span></button>
                                                    <button class="quick-view"><i class="fa fa-eye"></i><span class="tooltipp">Xem nhanh</span></button>
                                                </div>
                                            </div>
                                            <div class="add-to-cart">
                                                <button class="add-to-cart-btn" data-product-id="${product.product_id}">
                                                    <i class="fa fa-shopping-cart"></i> Thêm vào giỏ
                                                </button>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="no-products">
                                    <div class="no-products-icon">🔍</div>
                                    <h3>Không tìm thấy sản phẩm nào</h3>
                                    <p>Rất tiếc, không có sản phẩm nào phù hợp với bộ lọc của bạn.</p>
                                    <p>Vui lòng thử:</p>
                                    <ul style="list-style: none; padding: 0; margin-bottom: 20px;">
                                        <li>• Điều chỉnh lại các bộ lọc</li>
                                        <li>• Xóa bớt điều kiện tìm kiếm</li>
                                        <li>• Thử tìm kiếm với từ khóa khác</li>
                                    </ul>
                                    <a href="home-filter" class="btn-back">Xóa Tất Cả Bộ Lọc</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /SECTION -->

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->

        <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>
        <script>
          document.querySelectorAll('.form-select').forEach(function(select) {
            new Choices(select, {
              searchEnabled: false,
              shouldSort: false,
              position: 'bottom',
              classNames: {
                containerOuter: 'choices sort-choices',
                containerInner: 'choices__inner',
                input: 'choices__input',
                inputCloned: 'choices__input--cloned',
                list: 'choices__list',
                listItems: 'choices__list--multiple',
                listSingle: 'choices__list--single',
                listDropdown: 'choices__list--dropdown',
                item: 'choices__item',
                itemSelectable: 'choices__item--selectable',
                itemDisabled: 'choices__item--disabled',
                itemChoice: 'choices__item--choice',
                placeholder: 'choices__placeholder',
                group: 'choices__group',
                groupHeading: 'choices__heading',
                button: 'choices__button',
                activeState: 'is-active',
                focusState: 'is-focused',
                openState: 'is-open',
                disabledState: 'is-disabled',
                highlightedState: 'is-highlighted',
                selectedState: 'is-selected'
              }
            });
          });

          function submitSortForm() {
              // Add loading effect
              const sortSelect = document.getElementById('sortFilter');
              sortSelect.style.opacity = '0.7';
              sortSelect.style.pointerEvents = 'none';
              
              // Submit form
              document.getElementById('sortForm').submit();
              
              // Reset after 1 second if form submission fails
              setTimeout(() => {
                  sortSelect.style.opacity = '1';
                  sortSelect.style.pointerEvents = 'auto';
              }, 1000);
          }
          
          // Add animation when page loads
          document.addEventListener('DOMContentLoaded', function() {
              const sortSection = document.querySelector('.sort-section');
              sortSection.style.opacity = '0';
              sortSection.style.transform = 'translateY(-10px)';
              
              setTimeout(() => {
                  sortSection.style.transition = 'all 0.3s ease';
                  sortSection.style.opacity = '1';
                  sortSection.style.transform = 'translateY(0)';
              }, 100);
          });
        </script>
    </body>
</html>
