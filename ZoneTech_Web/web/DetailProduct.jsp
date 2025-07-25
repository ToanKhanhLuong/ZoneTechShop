<%-- 
    Document   : DetailProduct
    Created on : Jun 3, 2025, 11:01:06 PM
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detail Product</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
        <link rel="icon" href="img/logoWebsite.jpg" type="img/x-icon">
        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>

        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>

        <!-- SweetAlert2 -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        

    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->


        <!-- Back to Home -->
        <div class="d-flex flex-row align-items-center text-danger" style="margin-left: 50px; margin-top: 30px">
                    <i class="fa fa-long-arrow-left mr-2" for="back"></i>
            <h6 class="mb-0"><a href="productList" class="text-danger" id="back">Back to Home</a></h6>
        </div>


        <!--        Detail Card-->
        <!-- content -->
        <section class="py-5" style="background: #f5f6fa;">
            <div class="container">
                <div class="product-detail-card">
                    <div class="row gx-5">
                        <aside class="col-lg-6">
                            <div class="border rounded-4 mb-3 d-flex justify-content-center">
                                <a data-fslightbox="mygalley" class="rounded-4" target="_blank" data-type="image" href="${product.mainImage.image_url}">
                                    <img style="max-width: 100%; height: auto; margin: auto;" class="rounded-4 fit main-product-img" src="${product.mainImage.image_url}" />
                                </a>
                            </div>
                            <div class="d-flex justify-content-center mb-3">
                                <c:forEach var="image" items="${product.images}">
                                    <a data-fslightbox="mygalley" class="border mx-1 rounded-2" target="_blank" data-type="image" href="${image.image_url}" class="item-thumb">
                                        <img width="60" height="60" class="rounded-2" src="${image.image_url}" />
                                    </a>
                                </c:forEach>
                            </div>
                        </aside>
                        <main class="col-lg-6">
                            <div class="ps-lg-3">
                                <h4 class="title text-dark" style="font-size:2.8rem; font-weight:800; line-height:1.2; margin-bottom:10px;">
                                    <c:out value='${product.name}'/>
                                </h4>
                                <div class="product-meta mb-3" style="font-size:1.15rem; color:#444; font-weight:500;">
                                    Mã SP: <span style="color:#1976d2; font-weight:600;"><c:out value='${product.product_id}'/></span>
                                    <span style="color:#888;">|</span>
                                    Đánh giá:
                                    <span class="star-rating" style="color:#bbb;">
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                    </span>
                                    <span style="color:#1976d2; font-weight:600;">0</span>
                                    <span style="color:#888;">|</span>
                                    Bình luận: <span style="color:#1976d2; font-weight:600;">0</span>
                                    <span style="color:#888;">|</span>
                                </div>
                                <div class="d-flex flex-row my-3">
                                    <span class="text-success ms-2">In stock</span>
                                </div>

                                <div class="mb-3">
                                    <span class="h5 current-price">
                                        <fmt:formatNumber value="${product.price}" type="number" pattern="#,#00"/>
                                        VNĐ
                                    </span>
                                </div>

                                <p>
                                    <c:out value='${product.description}'/>
                                </p>

                                <div class="row">
                                    <dt class="col-3">Category:</dt>
                                    <dd class="col-9"><c:out value='${product.category.name}'/></dd>

                                    <dt class="col-3">Brand</dt>
                                    <dd class="col-9"><c:out value='${product.brand.name}'/></dd>

                                    <dt class="col-3">Stock</dt>
                                    <dd class="col-9"><c:out value='${product.stock}'/></dd>

                                    <dt class="col-3">Origin</dt>
                                    <dd class="col-9"><c:out value='${product.origin}'/></dd>

                                    <dt class="col-3">Warranty</dt>
                                    <dd class="col-9"><c:out value='${product.warranty_period}'/> tháng</dd>

                                </div>

                                <!-- Thông số kỹ thuật sản phẩm (accordion) -->
                                <div class="featured-category-card mt-4">
                                    <div class="accordion" id="specAccordion">
                                        <div class="accordion-item">
                                            <h2 class="accordion-header" id="headingSpec">
                                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseSpec" aria-expanded="false" aria-controls="collapseSpec">
                                                    Thông số kỹ thuật
                                                </button>
                                            </h2>
                                            <div id="collapseSpec" class="accordion-collapse collapse" aria-labelledby="headingSpec" data-bs-parent="#specAccordion">
                                                <div class="accordion-body">
                                                    <div class="table-responsive">
                                                        <table class="table table-bordered align-middle">
                                                            <thead>
                                                                <tr>
                                                                    <th><strong>Tên thông số</strong></th>
                                                                    <th><strong>Cấu hình</strong></th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <c:forEach var="spec" items="${productVariant.specs}">
                                                                    <tr>
                                                                        <td><strong>${spec.displayName}</strong></td>
                                                                        <td><strong>${spec.specValue} ${spec.unit}</strong></td>
                                                                    </tr>
                                                                </c:forEach>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- End Thông số kỹ thuật (accordion) -->

                                <hr />

                                <div class="row mb-4">
                                    <div class="col-md-4 col-6 mb-3 d-flex flex-column align-items-center justify-content-center">
                                        <label class="mb-2 d-block text-center w-100">Quantity</label>
                                        <div class="input-group mb-3 justify-content-center" style="width: 220px; margin: 0 auto;">
                                            <button class="btn btn-white border border-secondary px-3" type="button" id="button-addon1" data-mdb-ripple-color="dark" style="font-size: 1.3rem; font-weight: bold;">
                                                -
                                            </button>
                                            <input type="text" class="form-control text-center border border-secondary" placeholder="1" aria-label="Example text with button addon" aria-describedby="button-addon1" style="max-width: 80px; min-width: 60px; margin: 0 4px; font-size: 1.15rem;" />
                                            <button class="btn btn-white border border-secondary px-3" type="button" id="button-addon2" data-mdb-ripple-color="dark" style="font-size: 1.3rem; font-weight: bold;">
                                                +
                                            </button>
                                        </div>
                                    </div>
                                </div>
                                <button class="btn btn-buy-now">MUA NGAY</button>
                                <div class="add-to-cart">
                                    <button class="add-to-cart-btn" data-product-id="<c:out value='${product.product_id}'/>"><i class="fa fa-shopping-cart"></i>Thêm vào giỏ</button>
                                    <button class="add-to-wishlist" data-variant-id="<c:out value='${product.product_id}'/>"><i class="fa fa-heart-o"></i><span class="tooltipp">Yêu thích</span></button>

                                </div>
                            </div>
                        </main>
                    </div>
                </div>
            </div>
        </section>
        <!--Detail content -->

        <style>
            .detail-section {
                font-family: 'Poppins', 'Montserrat', Arial, sans-serif;
                color: #495057;
            }
            .detail-section .nav-pills .nav-link {
                background: #f4f6f9;
                color: #495057;
                font-weight: 600;
                border-radius: 12px 12px 0 0;
                margin-right: 4px;
                font-size: 1.08rem;
                transition: all 0.2s;
            }
            .detail-section .nav-pills .nav-link.active {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: #fff;
                box-shadow: 0 4px 16px rgba(102,126,234,0.08);
            }
            .detail-section .tab-content {
                background: #fff;
                border-radius: 0 0 12px 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                padding: 24px 20px 16px 20px;
                font-size: 1.08rem;
                min-height: 140px;
            }
            .detail-section .tab-content strong {
                color: #667eea;
                font-weight: 600;
            }
            .featured-category-card, .review-rating-card {
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 2px 12px rgba(102,126,234,0.07);
                padding: 22px 24px;
                margin-bottom: 24px;
            }
            .featured-category-card h4, .review-rating-card h4 {
                font-family: 'Montserrat', 'Poppins', Arial, sans-serif;
                font-size: 1.25rem;
                font-weight: 700;
                color: #D10024;
                margin-bottom: 18px;
            }
            .featured-news-list {
                padding-left: 18px;
            }
            .featured-news-list li {
                margin-bottom: 8px;
                font-size: 1.05rem;
            }
            .featured-news-list a {
                color: #667eea;
                text-decoration: none;
                transition: color 0.2s;
            }
            .featured-news-list a:hover {
                color: #D10024;
                text-decoration: underline;
            }
            .review-rating-card h4 {
                color: #495057;
            }
            .review-rating-card .btn {
                border-radius: 20px;
                font-weight: 600;
                font-size: 1rem;
            }
            .review-rating-card .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
            }
            .review-rating-card .btn-secondary {
                background: #6c757d;
                border: none;
            }
            .review-rating-card .rating-filter-btn.active, .review-rating-card .rating-filter-btn:focus {
                background: #667eea;
                color: #fff;
            }
            .review-rating-card .rating-filter-btn {
                margin-right: 6px;
                background: #f4f6f9;
                color: #495057;
                border: none;
                font-weight: 600;
                border-radius: 16px;
                transition: all 0.2s;
            }
            .review-rating-card .rating-filter-btn:hover {
                background: #e0e7ff;
                color: #667eea;
            }
            .review-rating-card .progress {
                background: #e9ecef;
                border-radius: 8px;
            }
            .review-rating-card .progress-bar {
                border-radius: 8px;
            }
            .review-input-section, .comment-box {
                background: #f8f9fa;
                border-radius: 10px;
                padding: 18px 16px;
                margin-bottom: 12px;
                box-shadow: 0 1px 4px rgba(102,126,234,0.04);
            }
            .review-input-section textarea, .comment-box textarea {
                border-radius: 8px;
                font-size: 1.05rem;
            }
            .review-input-section input, .comment-box input {
                border-radius: 8px;
                font-size: 1.05rem;
            }
            .star-rating-input i {
                transition: color 0.2s;
            }
            .star-rating-input i:hover, .star-rating-input i.selected {
                color: #ff9800 !important;
            }
            .comment-box .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
                border-radius: 20px;
                font-weight: 600;
            }
            .comment-box a {
                color: #1976d2;
                text-decoration: underline;
                font-size: 1.05rem;
            }
            .add-to-cart {
                display: flex;
                gap: 16px;
                margin-top: 12px;
                justify-content: center;
            }
            .add-to-cart-btn, .add-to-wishlist {
                display: flex;
                align-items: center;
                font-size: 1.08rem;
                font-weight: 600;
                padding: 12px 28px;
                border-radius: 8px;
                border: none;
                cursor: pointer;
                transition: background 0.2s, color 0.2s, box-shadow 0.2s;
                box-shadow: 0 2px 8px rgba(209,0,36,0.08);
            }
            .add-to-cart-btn {
                background: linear-gradient(135deg, #D10024 0%, #ff416c 100%);
                color: #fff;
            }
            .add-to-cart-btn:hover {
                background: linear-gradient(135deg, #b8001c 0%, #ff416c 100%);
            }
            .add-to-wishlist {
                background: #fff;
                color: #D10024;
                border: 2px solid #D10024;
            }
            .add-to-wishlist:hover {
                background: #D10024;
                color: #fff;
            }
            .add-to-wishlist .fa-heart-o {
                margin-right: 8px;
            }
        </style>
        <section class="bg-light border-top py-4 detail-section">
            <div class="container">
                <div class="row gx-4">
                    <div class="col-lg-8 mb-4">
                        <div class="border rounded-2 px-3 py-2 bg-white">
                            <!-- Pills content đơn giản hóa, không dùng tab, chỉ chia 2 card -->
                            <div class="row mt-4">
                                <div class="col-md-7">
                                    <div class="card mb-3 shadow-sm">
                                        <div class="card-header bg-primary text-white" style="font-weight:600; font-size:1.15rem;">
                                            Thông tin sản phẩm
                                        </div>
                                        <div class="card-body" style="font-size:1.08rem;">
                                            <div class="mb-2"><strong style="color:#667eea;">Mô tả:</strong> ${product.description}</div>
                                            <div class="mb-2"><strong style="color:#667eea;">Ngày sản xuất:</strong> <fmt:formatDate value='${product.manufacture_date}' pattern="yyyy-MM-dd"/></div>
                                            <div class="mb-2"><strong style="color:#667eea;">Xuất xứ:</strong> ${product.origin}</div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-5">
                                    <div class="card mb-3 shadow-sm">
                                        <div class="card-header bg-secondary text-white" style="font-weight:600; font-size:1.15rem;">
                                            Bảo hành
                                        </div>
                                        <div class="card-body" style="font-size:1.08rem;">
                                            <div class="mb-2"><strong style="color:#667eea;">Thời gian bảo hành:</strong> ${product.warranty_period} tháng</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- End Pills content đơn giản hóa -->
                        </div>
                        <!-- Block hiển thị bài viết đánh giá sản phẩm -->
                        <div class="product-review-article-block mt-4">
                            <h4 class="mb-3">📚 Bài viết đánh giá</h4>
                            <c:forEach var="review" items="${reviews}">
                                <div class="review-card mb-4 p-3 border rounded-3 bg-white shadow-sm">
                                    <h5 class="mb-2" style="color:#1976d2; font-weight:700;">${review.title}</h5>
                                    <p class="text-muted mb-2">Ngày: <fmt:formatDate value="${review.created_at}" pattern="dd-MM-yyyy"/></p>
                                    <c:if test="${not empty review.image_url}">
                                        <div class="text-center">
                                            <img src="${review.image_url}" alt="${review.title}" style="width: 100%; max-width: 500px; margin-bottom: 10px; border-radius:8px; display: inline-block;" />
                                        </div>
                                    </c:if>
                                    <p><strong>${review.summary}</strong></p>
                                    <div>${review.content}</div>
                                </div>
                            </c:forEach>
                        </div>
                        <!-- End block bài viết đánh giá -->
                        <!-- Card Chuyên mục nổi bật chuyển xuống đây -->
                        <div class="featured-category-card mt-4">
                            <h4 class="mb-3">Chuyên mục nổi bật</h4>
                            <ul class="featured-news-list">
                                <li><a href="#">Top 5 laptop gaming đáng mua nhất 2025</a></li>
                                <li><a href="#">Hướng dẫn chọn chuột gaming phù hợp cho mọi game thủ</a></li>
                                <li><a href="#">Bí quyết bảo quản laptop bền lâu</a></li>
                                <li><a href="#">So sánh SSD và HDD: Nên chọn loại nào?</a></li>
                                <li><a href="#">Top 10 phụ kiện không thể thiếu cho dân văn phòng</a></li>
                            </ul>
                        </div>
                        <!-- Card Đánh giá sản phẩm -->
                        <div class="review-rating-card mb-4">
                            <h4 class="mb-3">Nhận xét và Đánh giá</h4>
                            <div class="row g-3 align-items-center">
                                <div class="col-md-3 text-center">
                                    <div class="rating-score-main" style="font-size:2.5rem; color:#ff9800; font-weight:700;">0/5</div>
                                    <div class="mb-2" style="font-size:2.5rem; color:#D10024;"><i class="fa fa-star"></i></div>
                                    <div class="star-list mb-2" style="color:#ccc; font-size:1.3rem;">
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="d-flex mb-2 rating-filter-buttons">
                                        <button class="btn btn-sm rating-filter-btn active">Tất cả</button>
                                        <button class="btn btn-sm rating-filter-btn">5 <i class="fa fa-star text-warning"></i></button>
                                        <button class="btn btn-sm rating-filter-btn">4 <i class="fa fa-star text-warning"></i></button>
                                        <button class="btn btn-sm rating-filter-btn">3 <i class="fa fa-star text-warning"></i></button>
                                        <button class="btn btn-sm rating-filter-btn">2 <i class="fa fa-star text-warning"></i></button>
                                        <button class="btn btn-sm rating-filter-btn">1 <i class="fa fa-star text-warning"></i></button>
                                    </div>
                                    <div class="rating-breakdown">
                                        <div class="d-flex align-items-center mb-1">
                                            <span style="width:22px;">5 <i class="fa fa-star text-warning"></i></span>
                                            <div class="progress flex-grow-1 mx-2" style="height:8px; background:#eee;">
                                                <div class="progress-bar" style="width:0%; background:#ff9800;"></div>
                                            </div>
                                            <span class="text-primary" style="min-width:60px;">0 đánh giá</span>
                                        </div>
                                        <div class="d-flex align-items-center mb-1">
                                            <span style="width:22px;">4 <i class="fa fa-star text-warning"></i></span>
                                            <div class="progress flex-grow-1 mx-2" style="height:8px; background:#eee;">
                                                <div class="progress-bar" style="width:0%; background:#ff9800;"></div>
                                            </div>
                                            <span class="text-primary" style="min-width:60px;">0 đánh giá</span>
                                        </div>
                                        <div class="d-flex align-items-center mb-1">
                                            <span style="width:22px;">3 <i class="fa fa-star text-warning"></i></span>
                                            <div class="progress flex-grow-1 mx-2" style="height:8px; background:#eee;">
                                                <div class="progress-bar" style="width:0%; background:#ff9800;"></div>
                                            </div>
                                            <span class="text-primary" style="min-width:60px;">0 đánh giá</span>
                                        </div>
                                        <div class="d-flex align-items-center mb-1">
                                            <span style="width:22px;">2 <i class="fa fa-star text-warning"></i></span>
                                            <div class="progress flex-grow-1 mx-2" style="height:8px; background:#eee;">
                                                <div class="progress-bar" style="width:0%; background:#ff9800;"></div>
                                            </div>
                                            <span class="text-primary" style="min-width:60px;">0 đánh giá</span>
                                        </div>
                                        <div class="d-flex align-items-center mb-1">
                                            <span style="width:22px;">1 <i class="fa fa-star text-warning"></i></span>
                                            <div class="progress flex-grow-1 mx-2" style="height:8px; background:#eee;">
                                                <div class="progress-bar" style="width:0%; background:#ff9800;"></div>
                                            </div>
                                            <span class="text-primary" style="min-width:60px;">0 đánh giá</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 text-center" id="reviewPromptContainer">
                                    <div class="mb-2">Chia sẻ nhận xét về sản phẩm</div>
                                    <button class="btn btn-primary" id="writeReviewBtn">Viết nhận xét của bạn</button>
                                </div>
                                <div class="col-md-3 text-center" id="reviewCloseContainer" style="display: none;">
                                    <div class="mb-2"></div>
                                    <button class="btn btn-secondary" id="closeReviewBtn">Đóng lại !</button>
                                </div>
                            </div>
                            <hr />

                            <!-- New Review Input Section (initially hidden) -->
                            <div class="review-input-section mt-3" id="reviewInputForm" style="display: none;">
                                <h5 class="mb-3">Chọn đánh giá của bạn</h5>
                                <div class="d-flex justify-content-center mb-3">
                                    <div class="star-rating-input" style="font-size:2.5rem; color:#ccc; cursor:pointer;">
                                        <i class="fa fa-star" data-rating="1"></i>
                                        <i class="fa fa-star" data-rating="2"></i>
                                        <i class="fa fa-star" data-rating="3"></i>
                                        <i class="fa fa-star" data-rating="4"></i>
                                        <i class="fa fa-star" data-rating="5"></i>
                                        <span class="rating-text ms-2" style="font-size:1.2rem; color:#000;">Tạm được</span>
                                    </div>
                                </div>

                                <div class="row g-3 mb-3">
                                    <div class="col-md-12">
                                        <textarea class="form-control" rows="3" placeholder="Nhập đánh giá về sản phẩm (tối thiểu 80 ký tự)"></textarea>
                                    </div>
                                    <div class="col-md-6">
                                        <input type="text" class="form-control" placeholder="Họ tên">
                                    </div>
                                    <div class="col-md-6">
                                        <input type="text" class="form-control" placeholder="Số điện thoại">
                                    </div>
                                    <div class="col-md-12">
                                        <input type="email" class="form-control" placeholder="Email">
                                    </div>
                                </div>

                                <div class="d-flex align-items-center justify-content-between mb-3">
                                    <span style="color:#888; font-size:1.1rem; cursor:pointer;"><i class="fa fa-camera"></i> Đính kèm ảnh</span>
                                    <button class="btn btn-primary">GỬI ĐÁNH GIÁ</button>
                                </div>
                            </div>
                            <!-- End New Review Input Section -->

                            <div class="comment-box mt-3">
                                <textarea class="form-control mb-2" rows="3" placeholder="Mời bạn để lại bình luận..."></textarea>
                                <div class="d-flex align-items-center justify-content-between">
                                    <div>
                                        <span style="color:#888; font-size:1.1rem;"><i class="fa fa-camera"></i> Gửi ảnh</span>
                                        <a href="#" style="margin-left:10px; color:#1976d2; font-size:1.1rem;">Quy định đăng bình luận</a>
                                    </div>
                                    <button class="btn btn-primary">Gửi bình luận</button>
                                </div>
                            </div>
                        </div>
                        <!-- Hiển thị danh sách feedback -->
                        <c:if test="${not empty feedbackList}">
                            <div class="product-feedback-list mt-4">
                                <c:forEach var="fb" items="${feedbackList}">
                                    <div class="card mb-3">
                                        <div class="card-body">
                                            <div class="d-flex align-items-center mb-2">
                                                <img src="img/default-avatar.png" alt="avatar" style="width:40px; height:40px; border-radius:50%; object-fit:cover; margin-right:12px;">
                                                <div>
                                                    <div class="star-list" style="color:#ff9800; font-size:1.2rem;">
                                                        <c:forEach begin="1" end="5" var="i">
                                                            <i class="fa fa-star" style="${i <= fb.rating ? '' : 'color:#ccc;'}"></i>
                                                        </c:forEach>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="mb-2" style="font-size:1.1rem;">${fb.comment}</div>
                                            <c:if test="${not empty fb.imageUrl}">
                                                <img src="${pageContext.request.contextPath}/${fb.imageUrl}" alt="feedback image" style="max-width:120px; border-radius:8px; margin-top:8px;"/>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>
                    <div class="col-lg-4">
                        <div class="px-0 border rounded-2 shadow-0">
                            <div class="card related-products">
                                <div class="card-body">
                                    <h5 class="card-title">Sản phẩm tương tự</h5>
                                    <c:forEach var="relatedProduct" items="${relatedProducts}">
                                        <div class="d-flex mb-3 align-items-center">
                                            <a href="DetailProductControl?product_id=${relatedProduct.product_id}" class="me-3 flex-shrink-0">
                                                <img src="${relatedProduct.mainImage.image_url}" style="width: 96px; height: 96px; object-fit: cover; border-radius: 4px;" class="img-md img-thumbnail" />
                                            </a>
                                            <div class="info flex-grow-1">
                                                <a href="DetailProductControl?product_id=${relatedProduct.product_id}" class="nav-link mb-1" style="font-size: 1.1rem; font-weight: 600; color: #333; line-height: 1.3; word-wrap: break-word; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">
                                                    <c:out value='${relatedProduct.name}'/>
                                                </a>
                                                <strong class="text-dark" style="font-size: 1.2rem; color: #D10024;"><fmt:formatNumber value="${relatedProduct.price}" type="number" pattern="#,#00"/> đ</strong>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </div>
                        <%-- Tin tức mới nhất --%>
                        <div class="px-0 border rounded-2 shadow-0 mt-4">
                            <div class="card">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h5 class="card-title mb-0">Tin tức mới nhất</h5>
                                        <a href="news-list" class="btn btn-fpt-custom">
                                            <span style="color:#0187FD; font-weight:bold; letter-spacing:2px;">Views More</span>
                                            <i class="fa fa-arrow-right" style="margin-left:6px;"></i>
                                        </a>
                                    </div>
                                    <ul class="list-unstyled">
                                        <c:forEach var="newsItem" items="${latestNews}">
                                            <li class="mb-3">
                                                <a href="newsdetail?newsId=${newsItem.newsID}">
                                                    <img src="${newsItem.image}" alt="${newsItem.title}" style="width: 100%; height: auto; border-radius: 8px; margin-bottom: 10px;">
                                                </a>
                                                <h6 class="mb-1"><a href="newsdetail?newsId=${newsItem.newsID}" class="text-dark">${newsItem.title}</a></h6>
                                                <p class="text-muted mb-0" style="font-size: 0.9rem;">Ngày đăng: ${newsItem.createdAt}</p>
                                            </li>
                                        </c:forEach>
                                    </ul>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </section>
        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>

        <!-- jQuery Plugins -->
        <script src="js/jquery.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/slick.min.js"></script>
        <script src="js/nouislider.min.js"></script>
        <script src="js/jquery.zoom.min.js"></script>
        <script src="js/main.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            
            document.addEventListener('DOMContentLoaded', function () {
                const writeReviewBtn = document.getElementById('writeReviewBtn');
                const closeReviewBtn = document.getElementById('closeReviewBtn');
                const reviewInputForm = document.getElementById('reviewInputForm');
                const reviewPromptContainer = document.getElementById('reviewPromptContainer');
                const reviewCloseContainer = document.getElementById('reviewCloseContainer');
                const starRatingInput = document.querySelector('.star-rating-input');
                const ratingText = document.querySelector('.rating-text');

                if (writeReviewBtn) {
                    writeReviewBtn.addEventListener('click', function () {
                        reviewInputForm.style.display = 'block';
                        reviewPromptContainer.style.display = 'none';
                        reviewCloseContainer.style.display = 'block';
                    });
                }

                if (closeReviewBtn) {
                    closeReviewBtn.addEventListener('click', function () {
                        reviewInputForm.style.display = 'none';
                        reviewPromptContainer.style.display = 'block';
                        reviewCloseContainer.style.display = 'none';
                    });
                }

                if (starRatingInput) {
                    starRatingInput.addEventListener('mouseover', function (e) {
                        const star = e.target.closest('.fa-star');
                        if (star) {
                            const rating = parseInt(star.dataset.rating);
                            starRatingInput.querySelectorAll('.fa-star').forEach((s, index) => {
                                if (index < rating) {
                                    s.style.color = '#ff9800';
                                } else {
                                    s.style.color = '#ccc';
                                }
                            });
                            updateRatingText(rating);
                        }
                    });

                    starRatingInput.addEventListener('mouseout', function () {
                        // Reset stars if no selection, or to current selected rating
                        // For now, reset to grey if nothing is clicked
                        starRatingInput.querySelectorAll('.fa-star').forEach(s => {
                            s.style.color = '#ccc';
                        });
                        ratingText.textContent = 'Tạm được'; // Reset text
                    });

                    starRatingInput.addEventListener('click', function (e) {
                        const star = e.target.closest('.fa-star');
                        if (star) {
                            const selectedRating = parseInt(star.dataset.rating);
                            // Store selected rating (e.g., in a hidden input or JS variable)
                            // For demonstration, we'll just keep the color
                            starRatingInput.querySelectorAll('.fa-star').forEach((s, index) => {
                                if (index < selectedRating) {
                                    s.style.color = '#ff9800';
                                } else {
                                    s.style.color = '#ccc';
                                }
                            });
                            updateRatingText(selectedRating);
                        }
                    });

                    function updateRatingText(rating) {
                        switch (rating) {
                            case 1:
                                ratingText.textContent = 'Rất tệ';
                                break;
                            case 2:
                                ratingText.textContent = 'Tệ';
                                break;
                            case 3:
                                ratingText.textContent = 'Tạm được';
                                break;
                            case 4:
                                ratingText.textContent = 'Tốt';
                                break;
                            case 5:
                                ratingText.textContent = 'Tuyệt vời';
                                break;
                            default:
                                ratingText.textContent = 'Tạm được';
                        }
                    }
                }
            });
            
        </script>

        <script>
            //JS lắng nghe click từ Add to Cart
            $(document).ready(function () {
                // Xử lý tăng giảm số lượng
                var $qtyInput = $(".input-group input[type='text']");
                var maxStock = parseInt('${product.stock}');
                $qtyInput.val(1);
                $("#button-addon1").on('click', function () {
                    var val = parseInt($qtyInput.val()) || 1;
                    if (val > 1) $qtyInput.val(val - 1);
                });
                $("#button-addon2").on('click', function () {
                    var val = parseInt($qtyInput.val()) || 1;
                    if (val < maxStock) {
                        $qtyInput.val(val + 1);
                    } else {
                        Swal.fire({
                            title: "Hết hàng!",
                            text: "Số lượng bạn chọn đã đạt tối đa tồn kho.",
                            icon: "warning"
                        });
                    }
                });
                $qtyInput.on('input', function () {
                    var val = parseInt($qtyInput.val()) || 1;
                    if (val < 1) $qtyInput.val(1);
                    if (val > maxStock) $qtyInput.val(maxStock);
                });

                // Sửa sự kiện thêm vào giỏ để lấy đúng số lượng
                $('.add-to-cart-btn').off('click').on('click', function (e) {
                    e.preventDefault();
                    var productId = $(this).data('product-id');
                    var quantity = parseInt($qtyInput.val()) || 1;
                    if (quantity > maxStock) {
                        Swal.fire({
                            title: "Hết hàng!",
                            text: "Không thể thêm quá số lượng tồn kho vào giỏ hàng.",
                            icon: "warning"
                        });
                        return;
                    }
                    if (maxStock === 0) {
                        Swal.fire({
                            title: "Hết hàng!",
                            text: "Sản phẩm này đã hết hàng.",
                            icon: "error"
                        });
                        return;
                    }
                    //Gửi AJAX đến serlvet CartControl
                    $.ajax({
                        url: 'CartControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            productId: productId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        //JS xử lý kết quả
                        success: function (response) {
                            console.log("Parsed response: ", response); // kiểm tra
                            if (response.status === "success") {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        },
                        error: function (xhr, status, error) {
                            console.error("Error adding product to cart: ", error);
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.';
                                Swal.fire({
                                    title: "Cần đăng nhập!",
                                    text: errorMessage,
                                    icon: "warning",
                                    confirmButtonText: "Đăng nhập",
                                    showCancelButton: true,
                                    cancelButtonText: "Hủy"
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = "Login.jsp";
                                    }
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: 'Có lỗi xảy ra khi thêm sản phẩm vào giỏ hàng.',
                                    icon: "error"
                                });
                            }
                        }
                    });
                });
            $('.add-to-wishlist').on('click', function (e) {
                    e.preventDefault();
                    var variantId = $(this).data('variant-id');
                    var quantity = 1; // Default quantity
                    
                    // Debug log
                    console.log("Debug - variantId from data attribute:", variantId);
                    
                    // Check if variantId exists
                    if (!variantId) {
                        showNotification('Không tìm thấy thông tin sản phẩm. Vui lòng thử lại.', 'error', 3000);
                        return;
                    }
                
                //Gửi AJAX đến serlvet WishlistControl
                    $.ajax({
                        url: 'WishlistControl',
                        type: 'POST',
                        data: {
                            action: 'add',
                            variant_id: variantId,
                            quantity: quantity
                        },
                        dataType: 'json',
                        //JS xử lý kết quả
                        success: function (response) {
                            console.log("Parsed response: ", response); // kiểm tra
                            if (response.status === "success") {
                                Swal.fire({
                                    title: "Thành công!",
                                    text: response.message,
                                    icon: "success",
                                    timer: 2000,
                                    showConfirmButton: false
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: response.message || 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
                                    icon: "error"
                                });
                            }
                        },

                        error: function (xhr, status, error) {
                            console.error("Error adding product to wishlist: ", error);
                            if (xhr.status === 401 || xhr.status === 403) {
                                var errorMessage = xhr.responseJSON && xhr.responseJSON.message ? xhr.responseJSON.message : 'Vui lòng đăng nhập để thêm sản phẩm vào wishlist.';
                                Swal.fire({
                                    title: "Cần đăng nhập!",
                                    text: errorMessage,
                                    icon: "warning",
                                    confirmButtonText: "Đăng nhập",
                                    showCancelButton: true,
                                    cancelButtonText: "Hủy"
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        window.location.href = "Login.jsp";
                                    }
                                });
                            } else {
                                Swal.fire({
                                    title: "Lỗi!",
                                    text: 'Có lỗi xảy ra khi thêm sản phẩm vào wishlist.',
                                    icon: "error"
                                });
                            }
                        }
                    });
                });
            });
        </script>

    </body>


<style>
    .product-detail-card {
        background: #fff;
        border-radius: 16px;
        box-shadow: 0 4px 24px rgba(0,0,0,0.10);
        padding: 32px 24px;
        margin: 0 auto 32px auto;
        max-width: 1100px;
    }
    .product-detail-card .main-product-img {
        width: 100%;
        max-width: 400px;
        border-radius: 10px;
        object-fit: contain;
        background: #f7f7f7;
    }
    .product-detail-card .title {
        font-size: 2.4rem;
        font-weight: 700;
        margin-bottom: 12px;
    }
    .product-detail-card .h5, .product-detail-card .current-price {
        color: #D10024;
        font-size: 2.1rem;
        font-weight: 700;
    }
    .product-detail-card .old-price {
        text-decoration: line-through;
        color: #888;
        font-size: 1.2rem;
        margin-left: 10px;
    }
    .product-detail-card .d-flex.flex-row.my-3, .product-detail-card .row, .product-detail-card p, .product-detail-card dt, .product-detail-card dd, .product-detail-card label, .product-detail-card input, .product-detail-card .text-muted, .product-detail-card .text-success {
        font-size: 1.18rem;
    }
    .product-detail-card .btn-buy-now {
        background: #D10024;
        border: none;
        font-weight: 700;
        font-size: 1.35rem;
        padding: 18px 0;
        border-radius: 8px;
        width: 100%;
        margin-bottom: 18px;
        box-shadow: 0 2px 8px rgba(209,0,36,0.08);
        letter-spacing: 1px;
    }
    .product-detail-card .btn-buy-now:hover {
        background: #b8001c;
    }
    .product-detail-card .action-row {
        display: flex;
        gap: 18px;
        justify-content: center;
    }
    .product-detail-card .btn-primary, .product-detail-card .btn-light {
        font-size: 1.1rem;
        font-weight: 600;
        padding: 12px 32px;
        border-radius: 6px;
        width: auto;
    }
    .product-detail-card .btn-primary {
        background: #005bea;
        border: none;
    }
    .product-detail-card .btn-primary:hover {
        background: #004bb5;
    }
    .product-detail-card .btn-light {
        border-radius: 6px;
    }
    @media (max-width: 900px) {
        .product-detail-card {
            padding: 16px 4px;
        }
        .product-detail-card .btn-buy-now {
            font-size: 1.1rem;
            padding: 14px 0;
        }
        .product-detail-card .action-row {
            flex-direction: column;
            gap: 10px;
        }
    }
    .featured-category-card {
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 2px 12px rgba(0,0,0,0.07);
        padding: 24px 28px;
        margin: 0 auto 32px auto;
        max-width: 900px;
    }
    .featured-category-card h4 {
        font-size: 1.5rem;
        margin-bottom: 18px;
    }
    .featured-news-list {
        list-style: disc inside;
        padding-left: 10px;
        margin-bottom: 0;
    }
    .featured-news-list li {
        margin-bottom: 10px;
        font-size: 1.13rem;
    }
    .featured-news-list a {
        color: #005bea;
        text-decoration: none;
        transition: color 0.2s;
    }
    .featured-news-list a:hover {
        color: #D10024;
        text-decoration: underline;
    }
    .review-rating-card {
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 2px 12px rgba(0,0,0,0.07);
        padding: 28px 32px 18px 32px;
        margin: 0 auto 32px auto;
        max-width: 900px;
    }
    .review-rating-card h4 {
        font-size: 1.5rem;
        margin-bottom: 18px;
    }
    .review-rating-card .btn.active, .review-rating-card .btn:active {
        background: #D10024;
        color: #fff;
        border-color: #D10024;
    }
    .review-rating-card .progress {
        background: #eee;
        height: 8px;
    }
    .review-rating-card .progress-bar {
        background: #ff9800;
    }
    .review-rating-card textarea.form-control {
        resize: vertical;
        min-height: 60px;
    }
    @media (max-width: 900px) {
        .review-rating-card {
            padding: 16px 6px 10px 6px;
        }
    }
    .rating-filter-buttons {
        border: 1px solid #a0a0a0;
        border-radius: 6px;
        overflow: hidden;
        display: flex;
        width: 100%;
    }

    .rating-filter-btn {
        flex-grow: 1;
        flex-basis: 0;
        border: none;
        border-right: 1px solid #a0a0a0;
        border-radius: 0;
        padding: 12px 10px;
        font-size: 1rem;
        color: #555;
        background: #f8f8f8;
        transition: background 0.2s, color 0.2s, border-color 0.2s;
        text-align: center;
        white-space: nowrap;
        cursor: pointer;
    }

    .rating-filter-btn:last-child {
        border-right: none;
    }

    .rating-filter-btn.active,
    .rating-filter-btn:hover {
        background: #D10024;
        color: #fff;
        border-color: #D10024;
        z-index: 1;
    }

    .rating-filter-btn .fa-star {
        margin-left: 5px;
    }

    @media (max-width: 768px) {
        .rating-filter-buttons {
            flex-wrap: wrap;
        }
        .rating-filter-btn {
            flex-basis: 50%;
            border-right: 1px solid #a0a0a0;
            border-bottom: 1px solid #a0a0a0;
        }
        .rating-filter-btn:nth-child(2n) {
            border-right: none;
        }
        .rating-filter-btn:nth-last-child(-n+2) {
            border-bottom: none;
        }
        .rating-filter-btn:last-child:nth-child(odd) {
            border-right: none;
        }
    }
    
    /* Related Products Section */
    .related-products .nav-link {
        text-decoration: none;
        transition: color 0.2s;
    }
    
    .related-products .nav-link:hover {
        color: #D10024 !important;
    }
    
    .related-products .info {
        min-width: 0; /* Allow flex item to shrink */
    }
    
    .related-products .d-flex {
        align-items: flex-start !important;
    }
    
    .related-products strong {
        white-space: nowrap; /* Prevent price from wrapping */
        overflow: hidden;
        text-overflow: ellipsis;
        display: block;
    }
    
    @media (max-width: 576px) {
        .related-products .d-flex {
            flex-direction: column;
            align-items: center !important;
            text-align: center;
        }
        
        .related-products .me-3 {
            margin-right: 0 !important;
            margin-bottom: 10px;
        }
        
        .related-products .info {
            width: 100%;
        }
        
        .related-products strong {
            white-space: normal; /* Allow price to wrap on mobile */
        }
    }
</style>

</html>