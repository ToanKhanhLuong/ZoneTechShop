<%-- 
    Document   : OrderFeedback
    Created on : Jul 23, 2025, 10:44:09 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Đánh giá đơn hàng!</title>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        
        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
        <link href="https://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css" rel="stylesheet">
        
        <!-- Order Feedback Custom Styles -->
        <link rel="stylesheet" href="css/order-feedback.css"/>
    </head>
    
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <%-- Hiển thị form đánh giá nếu có danh sách sản phẩm --%>
        <c:if test="${not empty products && not empty order_id}">
            <div class="feedback-container">
                <div class="container">
                    <div class="feedback-wrapper">
                        <h2 class="feedback-title">Đánh giá sản phẩm trong đơn hàng #${order_id}</h2>
                        
                        <form action="OrderFeedbackServlet" method="post" enctype="multipart/form-data">
                            <input type="hidden" name="order_id" value="${order_id}"/>
                            
                            <c:forEach var="product" items="${products}">
                                <c:choose>
                                    <c:when test="${not empty editProductId && editProductId == product.product_id}">
                                        <c:set var="fb" value="${feedbackOld}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="fb" value="${feedbacksByProductId[product.product_id]}"/>
                                    </c:otherwise>
                                </c:choose>
                                <div class="product-card">
                                    <div class="product-card-body">
                                        <div class="row align-items-center">
                                            <!-- Product Image -->
                                            <div class="col-lg-2 col-md-3 col-sm-12 mb-3 mb-md-0">
                                                <div class="product-image-wrapper">
                                                    <img src="${product.mainImage != null ? product.mainImage.image_url : 'img/default-product.jpg'}" 
                                                         alt="${product.name}" 
                                                         class="product-image">
                                                </div>
                                            </div>
                                            
                                            <!-- Product Name -->
                                            <div class="col-lg-4 col-md-9 col-sm-12 mb-3 mb-lg-0">
                                                <h5 class="product-name">${product.name}</h5>
                                            </div>
                                            
                                            <!-- Rating Section -->
                                            <div class="col-lg-3 col-md-6 col-sm-12 mb-3 mb-lg-0">
                                                <div class="rating-section">
                                                    <label class="rating-label">Đánh giá của bạn</label>
                                                    <select name="rating_${product.product_id}" class="rating-select" required>
                                                        <option value="">Chọn số sao</option>
                                                        <option value="1" ${fb != null && fb.rating == 1 ? 'selected' : ''}>1 ⭐ - Rất tệ</option>
                                                        <option value="2" ${fb != null && fb.rating == 2 ? 'selected' : ''}>2 ⭐ - Tệ</option>
                                                        <option value="3" ${fb != null && fb.rating == 3 ? 'selected' : ''}>3 ⭐ - Bình thường</option>
                                                        <option value="4" ${fb != null && fb.rating == 4 ? 'selected' : ''}>4 ⭐ - Tốt</option>
                                                        <option value="5" ${fb != null && fb.rating == 5 ? 'selected' : ''}>5 ⭐ - Xuất sắc</option>
                                                    </select>
                                                </div>
                                            </div>
                                            
                                            <!-- Comment Section -->
                                            <div class="col-lg-3 col-md-6 col-sm-12">
                                                <div class="comment-section">
                                                    <label class="comment-label">Nhận xét chi tiết</label>
                                                    <textarea name="comment_${product.product_id}" 
                                                              class="comment-textarea" 
                                                              rows="3" 
                                                              placeholder="Chia sẻ trải nghiệm của bạn về sản phẩm này...">${fb != null ? fb.comment : ''}</textarea>
                                                    <label class="mt-2">Ảnh sản phẩm:</label>
                                                    <input type="file" name="image_${product.product_id}" accept="image/*" class="form-control" onchange="previewImage(event, '${product.product_id}')">
                                                    <c:if test="${fb != null && not empty fb.imageUrl}">
                                                        <img src="${pageContext.request.contextPath}/${fb.imageUrl}" alt="Ảnh feedback" style="max-width:100px; margin-top:8px;"/>
                                                    </c:if>
                                                    <img id="preview_${product.product_id}" src="#" alt="Preview" style="display:none; max-width:100px; margin-top:8px;"/>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                            
                            <div class="submit-section">
                                <button type="submit" class="submit-btn">
                                    <i class="fa fa-paper-plane" style="margin-right: 8px;"></i>
                                    Gửi đánh giá
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </c:if>
        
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
        
        <script>
            // Add smooth scrolling and form validation
            $(document).ready(function() {
                // Form validation
                $('form').on('submit', function(e) {
                    var isValid = true;
                    var emptyRatings = [];
                    
                    $('select[name^="rating_"]').each(function() {
                        if ($(this).val() === '') {
                            isValid = false;
                            $(this).addClass('is-invalid');
                            var productName = $(this).closest('.product-card').find('.product-name').text();
                            emptyRatings.push(productName);
                        } else {
                            $(this).removeClass('is-invalid');
                        }
                    });
                    
                    if (!isValid) {
                        e.preventDefault();
                        alert('Vui lòng đánh giá tất cả sản phẩm trước khi gửi!');
                        // Scroll to first invalid field
                        $('select.is-invalid').first().focus();
                    }
                });
                
                // Remove invalid class when user selects rating
                $('select[name^="rating_"]').on('change', function() {
                    $(this).removeClass('is-invalid');
                });
                
                // Auto-resize textareas
                $('textarea').on('input', function() {
                    this.style.height = 'auto';
                    this.style.height = (this.scrollHeight) + 'px';
                });
            });
        </script>
        <script>
            function previewImage(event, productId) {
                const input = event.target;
                const preview = document.getElementById('preview_' + productId);
                if (input.files && input.files[0]) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        preview.src = e.target.result;
                        preview.style.display = 'block';
                    };
                    reader.readAsDataURL(input.files[0]);
                } else {
                    preview.src = '#';
                    preview.style.display = 'none';
                }
            }
        </script>
    </body>
</html>