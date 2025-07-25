<%-- 
    Document   : DetailProduct
    Created on : Jun 3, 2025, 11:01:06 PM
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detail Product</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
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
            /* New Star Rating CSS */
            .rating {
                display: flex;
                flex-direction: row-reverse;
                justify-content: center;
                align-items: center;
                gap: 5px;
            }
            .rating input {
                display: none;
            }
            .rating label {
                font-size: 2rem;
                color: #ccc;
                cursor: pointer;
                transition: color 0.2s ease-in-out, transform 0.2s ease-in-out;
                text-shadow: 0 1px 2px rgba(0,0,0,0.1);
            }
            .rating label:hover,
            .rating label:hover ~ label {
                color: #ff9800;
                transform: scale(1.1);
            }
            .rating input:checked ~ label {
                color: #ff9800;
                transform: scale(1.1);
            }
            .rating input:checked ~ label:hover,
            .rating input:checked ~ label:hover ~ label {
                color: #ffb300;
            }
            .rating label:active {
                transform: scale(0.95);
            }
            @media (max-width: 576px) {
                .rating label {
                    font-size: 1.5rem;
                }
            }
            .upload-preview:hover {
                border-color: #0d6efd !important;
                background: #f1f5ff !important;
            }
            .upload-preview:hover .fa-camera {
                color: #0d6efd !important;
            }
            #preview {
                transition: all 0.3s ease;
            }
            /* Feedback List Style */
            .feedback-filter-bar {
                display: flex;
                flex-wrap: wrap;
                gap: 8px;
                margin-bottom: 18px;
                align-items: center;
            }
            .feedback-filter-bar .filter-btn {
                background: #f5f6fa;
                border: 1px solid #e0e0e0;
                border-radius: 18px;
                padding: 6px 18px;
                font-size: 1rem;
                color: #333;
                cursor: pointer;
                transition: background 0.2s, color 0.2s;
            }
            .feedback-filter-bar .filter-btn.active,
            .feedback-filter-bar .filter-btn:hover {
                background: #1976d2;
                color: #fff;
                border-color: #1976d2;
            }
            .feedback-card {
                display: flex;
                gap: 20px;
                border-radius: 16px;
                background: #fff;
                box-shadow: 0 4px 24px rgba(25, 118, 210, 0.07), 0 1.5px 6px rgba(0,0,0,0.03);
                border: 1px solid #e3e6f0;
                padding: 24px 20px 18px 20px;
                align-items: flex-start;
                margin-bottom: 22px;
                transition: box-shadow 0.2s;
            }
            .feedback-card:hover {
                box-shadow: 0 8px 32px rgba(25, 118, 210, 0.13), 0 2px 8px rgba(0,0,0,0.06);
                border-color: #b6c6e3;
            }
            .feedback-avatar {
                width: 56px;
                height: 56px;
                border-radius: 50%;
                background: linear-gradient(135deg, #e3e6f0 0%, #f8f9fc 100%);
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: 800;
                font-size: 1.5rem;
                color: #1976d2;
                flex-shrink: 0;
                box-shadow: 0 2px 8px rgba(25, 118, 210, 0.08);
                border: 2px solid #dbeafe;
                text-transform: uppercase;
            }
            .feedback-content {
                flex: 1;
            }
            .feedback-username {
                font-weight: 800;
                font-size: 1.18rem;
                color: #1976d2;
                margin-bottom: 2px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            .feedback-rating {
                color: #ffb300;
                font-size: 1.18rem;
                font-weight: 700;
                margin-right: 10px;
                letter-spacing: 1px;
            }
            .feedback-label {
                display: inline-block;
                background: linear-gradient(90deg, #e8f5e9 0%, #e3fcec 100%);
                color: #43a047;
                font-size: 1rem;
                border-radius: 14px;
                padding: 3px 14px;
                margin-right: 10px;
                margin-bottom: 2px;
                font-weight: 600;
                box-shadow: 0 1px 4px rgba(67, 160, 71, 0.07);
            }
            .feedback-time {
                color: #7b809a;
                font-size: 1rem;
                margin-bottom: 6px;
                font-style: italic;
            }
            .feedback-comment {
                font-size: 1.13rem;
                color: #222;
                margin-bottom: 8px;
                font-weight: 500;
                line-height: 1.5;
                word-break: break-word;
            }
            .feedback-image {
                margin-top: 8px;
                max-width: 140px;
                border-radius: 10px;
                border: 1.5px solid #e3e6f0;
                box-shadow: 0 2px 8px rgba(25, 118, 210, 0.08);
                transition: transform 0.2s;
                cursor: pointer;
            }
            .feedback-image:hover {
                transform: scale(1.08);
                box-shadow: 0 6px 18px rgba(25, 118, 210, 0.13);
            }
            /* --- Sửa feedback Product Offcanvas --- */
            #editFeedbackOffcanvas .offcanvas-header {
                border-bottom: 1px solid #e3e6f0;
                background: linear-gradient(90deg, #f8f9fc 0%, #e3e6f0 100%);
                border-top-left-radius: 16px;
                border-top-right-radius: 16px;
                padding-top: 20px;
                padding-bottom: 16px;
            }
            #editFeedbackOffcanvas .offcanvas-title {
                font-size: 1.35rem;
                font-weight: 800;
                color: #1976d2;
                letter-spacing: 0.5px;
            }
            #editFeedbackOffcanvas .offcanvas-body {
                padding: 32px 24px 24px 24px;
                background: #f8f9fc;
                border-bottom-left-radius: 16px;
                border-bottom-right-radius: 16px;
                min-height: 100vh;
            }
            #editFeedbackOffcanvas form {
                background: #fff;
                border-radius: 14px;
                box-shadow: 0 4px 24px rgba(25, 118, 210, 0.07), 0 1.5px 6px rgba(0,0,0,0.03);
                padding: 28px 20px 20px 20px;
            }
            #editFeedbackOffcanvas label.form-label {
                font-weight: 700;
                color: #1976d2;
                margin-bottom: 6px;
                font-size: 1.08rem;
            }
            #editFeedbackOffcanvas .rating label {
                font-size: 2rem;
                color: #ffb300;
                cursor: pointer;
                transition: color 0.2s;
            }
            #editFeedbackOffcanvas .rating input[type=radio]:checked + label {
                color: #d10024;
            }
            #editFeedbackOffcanvas textarea.form-control,
            #editFeedbackOffcanvas input.form-control {
                border-radius: 8px;
                border: 1.5px solid #e3e6f0;
                font-size: 1.08rem;
                padding: 10px 14px;
                margin-bottom: 10px;
                background: #f8f9fc;
                transition: border-color 0.2s;
            }
            #editFeedbackOffcanvas textarea.form-control:focus,
            #editFeedbackOffcanvas input.form-control:focus {
                border-color: #1976d2;
                background: #fff;
                box-shadow: 0 0 0 2px #e3e6f0;
            }
            #editFeedbackOffcanvas button.btn-primary {
                background: linear-gradient(90deg, #1976d2 0%, #43a047 100%);
                border: none;
                font-weight: 700;
                font-size: 1.08rem;
                padding: 10px 28px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(25, 118, 210, 0.08);
                transition: background 0.2s, box-shadow 0.2s;
            }
            #editFeedbackOffcanvas button.btn-primary:hover {
                background: linear-gradient(90deg, #43a047 0%, #1976d2 100%);
                box-shadow: 0 4px 16px rgba(25, 118, 210, 0.13);
            }
            #editFeedbackOffcanvas button.btn-secondary {
                background: #e3e6f0;
                color: #1976d2;
                font-weight: 600;
                border-radius: 8px;
                padding: 10px 22px;
                border: none;
                margin-right: 8px;
                transition: background 0.2s;
            }
            #editFeedbackOffcanvas button.btn-secondary:hover {
                background: #dbeafe;
                color: #1976d2;
            }
            #editFeedbackOffcanvas #editPreview {
                display: block;
                width: 120px;
                margin-top: 10px;
                border-radius: 8px;
                border: 1.5px solid #e3e6f0;
                box-shadow: 0 2px 8px rgba(25, 118, 210, 0.08);
            }
        </style>
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!-- Back to Home -->
        <div class="d-flex flex-row align-items-center text-danger" style="margin-left: 50px; margin-top: 30px">
            <i class="fa fa-long-arrow-left mr-2" for="back"></i>
            <h6 class="mb-0"><a href="HomePage.jsp" class="text-danger" id="back">Back to Home</a></h6>
        </div>
        <!-- Detail Card -->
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
                                    <div class="text-warning mb-1 me-2" style="font-size:1.3rem;">
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fa fa-star"></i>
                                        <i class="fas fa-star-half-alt"></i>
                                        <span class="ms-1">
                                            4.5
                                        </span>
                                    </div>
                                    <span class="text-muted"><i class="fas fa-shopping-basket fa-sm mx-1"></i>154 orders</span>
                                    <span class="text-success ms-2">In stock</span>
                                </div>

                                <div class="mb-3">
                                    <span class="h5 current-price">${product.price}</span>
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
                                <hr />

                                <div class="row mb-4">
                                    <div class="col-md-4 col-6 mb-3">
                                        <label class="mb-2 d-block">Quantity</label>
                                        <div class="input-group mb-3" style="width: 170px;">
                                            <button class="btn btn-white border border-secondary px-3" type="button" id="button-addon1" data-mdb-ripple-color="dark">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                            <input type="text" class="form-control text-center border border-secondary" placeholder="1" aria-label="Example text with button addon" aria-describedby="button-addon1" />
                                            <button class="btn btn-white border border-secondary px-3" type="button" id="button-addon2" data-mdb-ripple-color="dark">
                                                <i class="fas fa-plus"></i>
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

        <!-- content -->

        <section class="bg-light border-top py-4">
            <div class="container">
                <div class="row gx-4">
                    <div class="col-lg-8 mb-4">
                        <div class="border rounded-2 px-3 py-2 bg-white">
                            <!-- Pills navs -->
                            <ul class="nav nav-pills nav-justified mb-3" id="ex1" role="tablist">
                                <li class="nav-item d-flex" role="presentation">
                                    <a class="nav-link d-flex align-items-center justify-content-center w-100 active" id="ex1-tab-1" data-mdb-toggle="pill" href="#ex1-pills-1" role="tab" aria-controls="ex1-pills-1" aria-selected="true">Specification</a>
                                </li>
                                <li class="nav-item d-flex" role="presentation">
                                    <a class="nav-link d-flex align-items-center justify-content-center w-100" id="ex1-tab-2" data-mdb-toggle="pill" href="#ex1-pills-2" role="tab" aria-controls="ex1-pills-2" aria-selected="false">Warranty info</a>
                                </li>
                                <li class="nav-item d-flex" role="presentation">
                                    <a class="nav-link d-flex align-items-center justify-content-center w-100" id="ex1-tab-3" data-mdb-toggle="pill" href="#ex1-pills-3" role="tab" aria-controls="ex1-pills-3" aria-selected="false">Shipping info</a>
                                </li>
                                <li class="nav-item d-flex" role="presentation">
                                    <a class="nav-link d-flex align-items-center justify-content-center w-100" id="ex1-tab-4" data-mdb-toggle="pill" href="#ex1-pills-4" role="tab" aria-controls="ex1-pills-4" aria-selected="false">Seller profile</a>
                                </li>
                            </ul>
                            <!-- Pills navs -->

                            <!-- Pills content -->
                            <div class="tab-content" id="ex1-content">
                                <div class="tab-pane fade show active" id="ex1-pills-1" role="tabpanel" aria-labelledby="ex1-tab-1">
                                    <div class="mb-2">
                                        <strong>Mô tả:</strong> <c:out value='${product.description}'/>
                                    </div>
                                    <div class="mb-2">
                                        <strong>Ngày sản xuất:</strong> <fmt:formatDate value='${product.manufacture_date}' pattern="yyyy-MM-dd"/>
                                    </div>
                                    <div class="mb-2">
                                        <strong>Xuất xứ:</strong> <c:out value='${product.origin}'/>
                                    </div>
                                </div>
                                <div class="tab-pane fade mb-2" id="ex1-pills-2" role="tabpanel" aria-labelledby="ex1-tab-2">
                                    <div class="mb-2">
                                        <strong>Thời gian bảo hành:</strong> <c:out value='${product.warranty_period}'/>
                                    </div>
                                </div>
                                <div class="tab-pane fade mb-2" id="ex1-pills-3" role="tabpanel" aria-labelledby="ex1-tab-3">
                                    <p>Shipping information will be displayed here</p>
                                </div>
                                <div class="tab-pane fade mb-2" id="ex1-pills-4" role="tabpanel" aria-labelledby="ex1-tab-4">
                                    <p>Seller profile information will be displayed here</p>
                                </div>
                            </div>
                            <!-- Pills content -->
                        </div>
                        <!-- Card Chuyên mục nổi bật chuyển xuống đây -->
                        <div class="featured-category-card mt-4">
                            <h4 class="mb-3" style="font-weight:700; color:#D10024;">Chuyên mục nổi bật</h4>
                            <ul class="featured-news-list">
                                <li><a href="#">Top 5 laptop gaming đáng mua nhất 2025</a></li>
                                <li><a href="#">Hướng dẫn chọn chuột gaming phù hợp cho mọi game thủ</a></li>
                                <li><a href="#">Bí quyết bảo quản laptop bền lâu</a></li>
                                <li><a href="#">So sánh SSD và HDD: Nên chọn loại nào?</a></li>
                                <li><a href="#">Top 10 phụ kiện không thể thiếu cho dân văn phòng</a></li>
                            </ul>
                        </div>
                        <!-- Tính tổng rating và tổng số lượt đánh giá -->
                        <c:set var="totalRating" value="0" />
                        <c:set var="totalCount" value="0" />
                        <c:forEach var="fb" items="${feedbackList2}">
                            <c:set var="totalRating" value="${totalRating + fb.rating}" />
                            <c:set var="totalCount" value="${totalCount + 1}" />
                        </c:forEach>
                        <!-- Tổng quan đánh giá -->
                        <div class="review-rating-card mb-4">
                            <h4 class="mb-3">Nhận xét và Đánh giá</h4>
                            <div class="row g-3 align-items-center">
                                <div class="col-md-3 text-center">
                                    <div class="rating-score-main" style="font-size:2.5rem; color:#ff9800; font-weight:700;">
                                        <fmt:formatNumber value="${totalCount > 0 ? (totalRating/totalCount) : 0}" pattern="#.#"/>/5
                                    </div>
                                    <div class="mb-2" style="font-size:2.5rem; color:#D10024;"><i class="fa fa-star"></i></div>
                                    <div class="star-list mb-2" style="color:#ccc; font-size:1.3rem;">
                                        <c:forEach var="i" begin="1" end="5">
                                            <i class="fa fa-star"></i>
                                        </c:forEach>
                                    </div>
                                    <div style="color:#888; font-size:1.1rem; margin:8px 0 0 0;">${totalCount} lượt đánh giá</div>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.acc && sessionScope.acc.role_id == 1}">
                                            <button id="toggleFeedbackFormBtn" class="btn btn-danger mt-3" type="button" style="font-weight:600; font-size:1.1rem; padding:8px 24px; border-radius:8px;">Viết đánh giá</button>
                                        </c:when>
                                        <c:when test="${not empty sessionScope.acc && sessionScope.acc.role_id != 1}">
                                            <div class="mt-3">
                                                <span class="text-danger">Chỉ khách hàng mới được đánh giá sản phẩm này!</span>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="mt-3">
                                                <span class="text-danger">Bạn cần <a href="Login.jsp" class="btn btn-link p-0 m-0 align-baseline">đăng nhập</a> để viết đánh giá!</span>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="col-md-9">
                                    <c:set var="stars" value="5,4,3,2,1" />
                                    <c:forTokens var="i" items="${stars}" delims=",">
                                        <c:set var="starCount" value="0" />
                                        <c:forEach var="fb" items="${feedbackList2}">
                                            <c:if test="${fb.rating == i}">
                                                <c:set var="starCount" value="${starCount + 1}" />
                                            </c:if>
                                        </c:forEach>
                                        <c:set var="percent" value="${totalCount > 0 ? (starCount * 100 / totalCount) : 0}" />
                                        <div class="d-flex align-items-center mb-2">
                                            <div style="width:32px; color:#888; font-size:1.1rem;">${i} <i class="fa fa-star"></i></div>
                                            <div class="progress flex-grow-1 mx-2" style="height:10px; background:#eee; border-radius:6px;">
                                                <div class="progress-bar" style="background:#d10024; width:${percent}%; border-radius:6px;"></div>
                                            </div>
                                            <div style="width:70px; color:#888; font-size:1.05rem;">${starCount} đánh giá</div>
                                        </div>
                                    </c:forTokens>
                                </div>
                            </div>
                            <hr />
                            <!-- Form đánh giá feedback (ẩn ban đầu, chỉ hiện khi bấm nút) -->
                            <c:if test="${not empty sessionScope.acc && sessionScope.acc.role_id == 1}">
                                <div id="feedbackFormContainer" style="display:none;">
                                    <div class="container mt-4">
                                        <div class="card shadow-sm">
                                            <div class="card-body">
                                                <h5 class="card-title mb-4">Viết đánh giá của bạn</h5>
                                                <form id="feedbackForm" action="FeedbackProduct?serviceProduct=feedbackProduct" method="post" enctype="multipart/form-data">
                                                    <input type="hidden" name="product_id" value="${product.product_id}" />
                                                    <input type="hidden" name="user_id" value="${sessionScope.acc.user_id}" />
                                                    <div class="mb-3">
                                                        <label class="form-label">Đánh giá của bạn:</label>
                                                        <div class="rating">
                                                            <input type="radio" name="rating" value="5" id="rating5" required><label for="rating5">☆</label>
                                                            <input type="radio" name="rating" value="4" id="rating4"><label for="rating4">☆</label>
                                                            <input type="radio" name="rating" value="3" id="rating3"><label for="rating3">☆</label>
                                                            <input type="radio" name="rating" value="2" id="rating2"><label for="rating2">☆</label>
                                                            <input type="radio" name="rating" value="1" id="rating1"><label for="rating1">☆</label>
                                                        </div>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label for="comment" class="form-label">Nhận xét của bạn:</label>
                                                        <textarea class="form-control" id="comment" name="comment" rows="3" required minlength="10"></textarea>
                                                        <div class="form-text">Nhận xét phải có ít nhất 10 ký tự</div>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label for="image" class="form-label">Hình ảnh (nếu có):</label>
                                                        <div class="d-flex align-items-center gap-2">
                                                            <div class="upload-preview" onclick="document.getElementById('image').click()" style="cursor: pointer; width: 100px; height: 100px; border: 2px dashed #ddd; border-radius: 8px; display: flex; align-items: center; justify-content: center; background: #f8f9fa;">
                                                                <i class="fa fa-camera" style="font-size: 24px; color: #666;"></i>
                                                                <img id="preview" src="" alt="" style="display: none; width: 100%; height: 100%; object-fit: cover; border-radius: 6px;">
                                                            </div>
                                                            <input type="file" class="form-control d-none" id="image" name="image" accept="image/*" onchange="previewImage(this);">
                                                        </div>
                                                    </div>
                                                    <button type="submit" class="btn btn-primary" id="submitBtn">
                                                        <span class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
                                                        Gửi đánh giá
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                            <!-- End Form đánh giá feedback -->
                        </div>
                        <!-- Feedback Section -->
                        <section class="bg-light border-top py-4">
                            <div class="container">
                                <h5 style="font-size:1.3rem; font-weight:700; margin-bottom:18px;">Lọc đánh giá theo</h5>
                                <div class="feedback-filter-bar">
                                    <button class="filter-btn active">Tất cả</button>
                                    <button class="filter-btn">Có hình ảnh</button>
                                    <button class="filter-btn">5 sao</button>
                                    <button class="filter-btn">4 sao</button>
                                    <button class="filter-btn">3 sao</button>
                                    <button class="filter-btn">2 sao</button>
                                    <button class="filter-btn">1 sao</button>
                                </div>
                                <div class="mb-4">
                                    <c:forEach var="feedbackProduct" items="${feedbackList2}">
                                        <c:if test="${not fn:containsIgnoreCase(feedbackProduct.status, 'ẩn')}">
                                           <div class="feedback-card" data-rating="${feedbackProduct.rating}" data-has-image="${not empty feedbackProduct.image_url}">

                                                <div class="feedback-avatar">
                                                    <c:out value="${fn:substring(feedbackProduct.user_name, 0, 1)}"/>
                                                </div>
                                                <div class="feedback-content">
                                                    <div style="display:flex; align-items:center; justify-content:space-between;">
                                                        <div>
                                                            <div class="feedback-username">${feedbackProduct.user_name}</div>
                                                        </div>
                                                        <c:if test="${sessionScope.acc.user_id == feedbackProduct.user_id}">
                                                            <button class="btn btn-sm btn-outline-primary feedback-edit-btn" data-feedback-id="${feedbackProduct.id}" style="font-size:0.95rem;">Sửa</button>
                                                        </c:if>
                                                    </div>
                                                    <div style="display:flex; align-items:center; gap:8px; margin-bottom:2px;">
                                                        <span class="feedback-rating">
                                                            <c:forEach var="i" begin="1" end="${feedbackProduct.rating}">
                                                                <i class="fa fa-star"></i>
                                                            </c:forEach>
                                                        </span>
                                                        <span style="color:#1976d2; font-size:1rem; font-weight:600;">${feedbackProduct.rating >= 4 ? 'Tuyệt vời' : feedbackProduct.rating == 3 ? 'Bình thường' : 'Không hài lòng'}</span>
                                                        <span class="feedback-label"><i class="fa fa-check-circle"></i>ZoneTech</span>
                                                    </div>
                                                    <div class="feedback-time">
                                                        Đánh giá đã đăng vào <fmt:formatDate value="${feedbackProduct.created_at}" pattern="dd/MM/yyyy HH:mm"/>
                                                    </div>
                                                    <div class="feedback-comment">${feedbackProduct.comment}</div>
                                                    <c:if test="${not empty feedbackProduct.image_url}">
                                                        <img class="feedback-image" src="${feedbackProduct.image_url}" alt="Feedback image" />
                                                    </c:if>
                                                </div>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                    <c:if test="${empty feedbackList2}">
                                        <div class="text-center text-muted py-4">
                                            <i class="bi bi-chat-square-text fs-1"></i>
                                            <p class="mt-2">Chưa có đánh giá nào cho sản phẩm này</p>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </section>
                    </div>
                    <div class="col-lg-4">
                        <div class="px-0 border rounded-2 shadow-0">
                            <div class="card">
                                <div class="card-body">
                                    <h5 class="card-title">Sản phẩm tương tự</h5>
                                    <c:forEach var="relatedProduct" items="${relatedProducts}">
                                        <div class="d-flex mb-3 align-items-center">
                                            <a href="DetailProductControl?product_id=${relatedProduct.product_id}" class="me-3 flex-shrink-0">
                                                <img src="${relatedProduct.mainImage.image_url}" style="width: 96px; height: 96px; object-fit: cover; border-radius: 4px;" class="img-md img-thumbnail" />
                                            </a>
                                            <div class="info flex-grow-1">
                                                <a href="DetailProductControl?product_id=${relatedProduct.product_id}" class="nav-link mb-1" style="font-size: 1.1rem; font-weight: 600; color: #333; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">
                                                    <c:out value='${relatedProduct.name}'/>
                                                </a>
                                                <strong class="text-dark" style="font-size: 1.2rem; color: #D10024;">
                                                    <fmt:formatNumber value="${relatedProduct.price}" type="number" pattern="#,###"/> VNĐ
                                                </strong>
                                            </div>
                                        </div>
                                    </c:forEach>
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

        <script>
                                                                function previewImage(input) {
                                                                    const preview = document.getElementById('preview');
                                                                    const icon = input.previousElementSibling.querySelector('.fa-camera');
                                                                    if (input.files && input.files[0]) {
                                                                        const reader = new FileReader();
                                                                        reader.onload = function (e) {
                                                                            preview.src = e.target.result;
                                                                            preview.style.display = 'block';
                                                                            icon.style.display = 'none';
                                                                        }
                                                                        reader.readAsDataURL(input.files[0]);
                                                                    } else {
                                                                        preview.src = '';
                                                                        preview.style.display = 'none';
                                                                        icon.style.display = 'block';
                                                                    }
                                                                }
                                                                $(document).ready(function () {
                                                                    $('#toggleFeedbackFormBtn').click(function () {
                                                                        var form = $('#feedbackFormContainer');
                                                                        if (form.is(':visible')) {
                                                                            form.hide();
                                                                        } else {
                                                                            form.show();
                                                                        }
                                                                    });
                                                                    $('#feedbackForm').submit(function (e) {
                                                                        e.preventDefault();
                                                                        var rating = $('input[name="rating"]:checked').val();
                                                                        var comment = $('#comment').val();
                                                                        if (!rating) {
                                                                            alert('Vui lòng chọn đánh giá');
                                                                            return;
                                                                        }
                                                                        if (!comment || comment.length < 10) {
                                                                            alert('Vui lòng nhập nhận xét (ít nhất 10 ký tự)');
                                                                            return;
                                                                        }
                                                                        var $submitBtn = $('#submitBtn');
                                                                        var $spinner = $submitBtn.find('.spinner-border');
                                                                        $submitBtn.prop('disabled', true);
                                                                        $spinner.removeClass('d-none');
                                                                        var formData = new FormData(this);
                                                                        $.ajax({
                                                                            url: $(this).attr('action'),
                                                                            type: 'POST',
                                                                            data: formData,
                                                                            processData: false,
                                                                            contentType: false,
                                                                            success: function (response) {
                                                                                $('#feedbackFormContainer').hide();
                                                                                alert('Cảm ơn bạn đã đánh giá sản phẩm!');
                                                                                location.reload();
                                                                            },
                                                                            error: function () {
                                                                                alert('Có lỗi xảy ra khi gửi đánh giá. Vui lòng thử lại sau.');
                                                                            },
                                                                            complete: function () {
                                                                                $submitBtn.prop('disabled', false);
                                                                                $spinner.addClass('d-none');
                                                                            }
                                                                        });
                                                                    });
                                                                });
        </script>
        <!-- Offcanvas sửa feedback (ẩn, hiện dạng slide-in bên phải) -->
        <div class="offcanvas offcanvas-end" tabindex="-1" id="editFeedbackOffcanvas" aria-labelledby="editFeedbackOffcanvasLabel">
            <div class="offcanvas-header">
                <h5 class="offcanvas-title" id="editFeedbackOffcanvasLabel">Sửa đánh giá của bạn</h5>
                <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
            </div>
            <div class="offcanvas-body">
                <form id="editFeedbackForm" enctype="multipart/form-data">
                    <input type="hidden" name="id" id="editFeedbackId">
                    <div class="mb-3">
                        <label class="form-label">Đánh giá của bạn:</label>
                        <div class="rating">
                            <input type="radio" name="rating" value="5" id="editRating5" required><label for="editRating5">☆</label>
                            <input type="radio" name="rating" value="4" id="editRating4"><label for="editRating4">☆</label>
                            <input type="radio" name="rating" value="3" id="editRating3"><label for="editRating3">☆</label>
                            <input type="radio" name="rating" value="2" id="editRating2"><label for="editRating2">☆</label>
                            <input type="radio" name="rating" value="1" id="editRating1"><label for="editRating1">☆</label>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="editComment" class="form-label">Nhận xét của bạn:</label>
                        <textarea class="form-control" id="editComment" name="comment" rows="3" required minlength="10"></textarea>
                    </div>
                    <div class="mb-3">
                        <label for="editImage" class="form-label">Hình ảnh (nếu có):</label>
                        <input type="file" class="form-control" id="editImage" name="image" accept="image/*">
                        <img id="editPreview" src="" alt="" style="display:none; width:100px; margin-top:8px; border-radius:6px;"/>
                    </div>
                    <button type="button" class="btn btn-secondary me-2" data-bs-dismiss="offcanvas">Hủy</button>
                    <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
                </form>
            </div>
        </div>
        <script>
            //JS lắng nghe click từ Add to Cart
            $(document).ready(function () {
                // Xử lý tăng giảm số lượng
                var $qtyInput = $(".input-group input[type='text']");
                var maxStock = parseInt('${product.stock}');
                $qtyInput.val(1);
                $("#button-addon1").on('click', function () {
                    var val = parseInt($qtyInput.val()) || 1;
                    if (val > 1)
                        $qtyInput.val(val - 1);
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
                    if (val < 1)
                        $qtyInput.val(1);
                    if (val > maxStock)
                        $qtyInput.val(maxStock);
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

    <script>
        // Sửa feedback: Hiện popup offcanvas, điền dữ liệu
        $(document).on('click', '.feedback-edit-btn', function () {
            var card = $(this).closest('.feedback-card');
            var id = $(this).data('feedback-id');
            var rating = card.find('.feedback-rating i').length;
            var comment = card.find('.feedback-comment').text().trim();
            var img = card.find('.feedback-image').attr('src') || '';
            $('#editFeedbackId').val(id);
            $('#editComment').val(comment);
            if (img) {
                $('#editPreview').attr('src', img).show();
            } else {
                $('#editPreview').hide();
            }
            $('#editFeedbackForm input[name=rating][value=' + rating + ']').prop('checked', true);
            var offcanvas = new bootstrap.Offcanvas(document.getElementById('editFeedbackOffcanvas'));
            offcanvas.show();
        });
        // Xem trước ảnh khi chọn file mới
        $('#editImage').on('change', function () {
            if (this.files && this.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#editPreview').attr('src', e.target.result).show();
                }
                reader.readAsDataURL(this.files[0]);
            }
        });
        // Gửi AJAX cập nhật feedback
        $('#editFeedbackForm').submit(function (e) {
            e.preventDefault();
            var formData = new FormData(this);
            formData.append('serviceProduct', 'editFeedback');
            $.ajax({
                url: 'FeedbackProduct',
                type: 'POST',
                data: formData,
                processData: false,
                contentType: false,
                success: function (res) {
                    var offcanvas = bootstrap.Offcanvas.getInstance(document.getElementById('editFeedbackOffcanvas'));
                    offcanvas.hide();
                    alert('Cập nhật thành công!');
                    location.reload();
                },
                error: function () {
                    alert('Có lỗi xảy ra khi cập nhật.');
                }
            });
        });
    </script>
    <!-- DEBUG: In ra feedbackList để kiểm tra -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Feedback filter logic
$(document).ready(function () {
    $('.feedback-filter-bar .filter-btn').click(function () {
        $('.feedback-filter-bar .filter-btn').removeClass('active');
        $(this).addClass('active');
        var filter = $(this).text().trim();
        $('.feedback-card').show();
        if (filter === 'Có hình ảnh') {
            $('.feedback-card').filter(function () {
                return $(this).attr('data-has-image') !== 'true';
            }).hide();
        } else if (['5 sao', '4 sao', '3 sao', '2 sao', '1 sao'].includes(filter)) {
            var star = parseInt(filter);
            $('.feedback-card').filter(function () {
                return parseInt($(this).attr('data-rating')) !== star;
            }).hide();
        } // 'Tất cả' sẽ show hết
    });
});
</script>

</body>
</html>
